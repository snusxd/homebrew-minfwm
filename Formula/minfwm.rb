class Minfwm < Formula
  desc "Infinite 2D window canvas for macOS"
  homepage "https://github.com/snusxd/minfwm"
  url "https://github.com/snusxd/minfwm/archive/refs/tags/v1.4.tar.gz"
  version "1.4"
  sha256 "97632f39b62e6c1905b4d4e4c210565b2fb0c323956bc2cbba72b3c54367f5b0"
  license :cannot_represent # Upstream has not published a license.

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on "cmake" => :build
  depends_on macos: :sonoma

  def install
    system "cmake", "-S", ".", "-B", "build", *std_cmake_args,
           "-DBUILD_TESTING=OFF", "-DCMAKE_OSX_DEPLOYMENT_TARGET=14.0"
    system "cmake", "--build", "build", "--target", "minfwm", "minfwmd", "--parallel"

    bin.install "build/minfwm", "build/minfwmd"
  end

  test do
    assert_match "minfwm", shell_output("#{bin}/minfwm version")
    assert_predicate bin/"minfwmd", :executable?
  end
end
