# Documentation: https://docs.brew.sh/Formula-Cookbook
#                https://docs.brew.sh/rubydoc/Formula
# PLEASE REMOVE ALL GENERATED COMMENTS BEFORE SUBMITTING YOUR PULL REQUEST!
class VzloggerAtVvvrrooommTools < Formula
  desc "Read and log smart meter measurements for volkszaehler"
  homepage "https://github.com/volkszaehler/vzlogger"
  license "GPL-3.0-or-later"
  head "https://github.com/vvvrrooomm/vzlogger.git"

  depends_on "cmake" => :build
  depends_on "curl"
  depends_on "gnutls"
  depends_on "json-c"
  depends_on "libgcrypt"
  depends_on "libmicrohttpd"
  depends_on "libsml"
  depends_on "libunistring"
  depends_on "mosquitto"
  depends_on "openssl@3"

  on_macos do
    depends_on "util-linux"
  end

  # Additional dependency
  # resource "" do
  #   url ""
  #   sha256 ""
  # end

  def install
    args = std_cmake_args
    args << "-DSML_HOME=#{Formula["libsml"].opt_prefix}"
    args << "-DLIBUUID=#{Formula['util-linux'].opt_lib}/libuuid.dylib" if OS.mac?

    system "cmake", "-S", ".", "-B", "build", *args
    system "cmake", "--build", "build"
    system "cmake", "--install", "build"
  end

  test do
    system bin/"vzlogger", "--version"
  end
end
