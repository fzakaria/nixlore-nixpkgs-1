From: "marius david" <marius@mariusdavid.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zed-open-capture: init at unstable-2023-24-19
Date: Sat, 07 Dec 2024 16:02:49 +0000
Message-ID: <362858.patch.6f78b9574e29@nixpkgs.nixlore.dev>
In-Reply-To: <362858@nixpkgs.nixlore.dev>
References: <362858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362858/commits/6f78b9574e29d3e3f766370903fcea01491f79b0
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zed-open-capture/package.nix | 47 ++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/ze/zed-open-capture/package.nix

diff --git a/pkgs/by-name/ze/zed-open-capture/package.nix b/pkgs/by-name/ze/zed-open-capture/package.nix
new file mode 100644
index 000000000000..648424d47443
--- /dev/null
+++ b/pkgs/by-name/ze/zed-open-capture/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  stdenv,
+  libusb1,
+  hidapi,
+  opencv,
+  cmake,
+  pkg-config,
+  fetchFromGitHub,
+  withExamples ? false,
+}:
+
+stdenv.mkDerivation {
+  pname = "zed-open-capture";
+  version = "0.5.0-unstable-2023-24-19";
+
+  src = fetchFromGitHub {
+    owner = "stereolabs";
+    repo = "zed-open-capture";
+    rev = "5cf66ff777175776451b9b59ecc6231d730fa202";
+    sha256 = "sha256-ZjgJkCRbvLT7jjOcA8REiEpTg0Jh57du2aMwRk/OKLI=";
+  };
+
+  buildInputs = [
+    libusb1
+    hidapi
+    opencv
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  # all but one example require opencv with UI support, so disable it.
+  # The input OpenCV can be overriden with (opencv.override { enableGtk3 = true; })
+  cmakeFlags = lib.optionals (!withExamples) [
+    "-DBUILD_EXAMPLES=OFF"
+  ];
+
+  meta = with lib; {
+    description = "Platform-agnostic camera and sensor capture API for the ZED 2, ZED 2i, and ZED Mini stereo cameras";
+    homepage = "https://github.com/stereolabs/zed-open-capture";
+    license = licenses.mit;
+    maintainers = with maintainers; [ marius851000 ];
+  };
+}
