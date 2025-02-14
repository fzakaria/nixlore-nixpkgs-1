From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] pcl: cleanup
Date: Fri, 14 Feb 2025 12:15:08 +0000
Message-ID: <382027.patch.0d69c495bf91@nixpkgs.nixlore.dev>
In-Reply-To: <382027@nixpkgs.nixlore.dev>
References: <382027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382027/commits/0d69c495bf911c409c0a148c008a42a47ae584c2
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pc/pcl/package.nix | 52 +++++++++++++++++++++------------
 1 file changed, 34 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/pc/pcl/package.nix b/pkgs/by-name/pc/pcl/package.nix
index ed3b851cbc0d..32c31cae9785 100644
--- a/pkgs/by-name/pc/pcl/package.nix
+++ b/pkgs/by-name/pc/pcl/package.nix
@@ -1,34 +1,43 @@
 {
   lib,
   stdenv,
+  config,
   fetchFromGitHub,
+
+  # nativeBuildInputs
   cmake,
-  qhull,
-  flann,
-  boost,
-  vtk,
-  eigen,
-  pkg-config,
   libsForQt5,
-  libusb1,
-  libpcap,
-  libtiff,
+  pkg-config,
+
+  # buildInputs
+  eigen,
   libXt,
+  libpcap,
+  libusb1,
+
+  # nativeBuildInputs
+  boost,
+  flann,
   libpng,
-  config,
+  libtiff,
+  qhull,
+  vtk,
+
+  gitUpdater,
+
   cudaSupport ? config.cudaSupport,
   cudaPackages,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "pcl";
   version = "1.13.0";
 
   src = fetchFromGitHub {
     owner = "PointCloudLibrary";
     repo = "pcl";
-    rev = "${pname}-${version}";
-    sha256 = "sha256-JDiDAmdpwUR3Sff63ehyvetIFXAgGOrI+HEaZ5lURps=";
+    tag = "pcl-${finalAttrs.version}";
+    hash = "sha256-T/zvev1x4w87j6Zn9dpqwIQfmfg2MsHt2Xto8Z1vhuQ=";
   };
 
   # remove attempt to prevent (x86/x87-specific) extended precision use
@@ -38,17 +47,17 @@ stdenv.mkDerivation rec {
   '';
 
   nativeBuildInputs = [
-    pkg-config
     cmake
     libsForQt5.wrapQtAppsHook
+    pkg-config
   ] ++ lib.optionals cudaSupport [ cudaPackages.cuda_nvcc ];
 
   buildInputs = [
     eigen
-    libusb1
+    libXt
     libpcap
     libsForQt5.qtbase
-    libXt
+    libusb1
   ];
 
   propagatedBuildInputs = [
@@ -60,13 +69,20 @@ stdenv.mkDerivation rec {
     vtk
   ];
 
-  cmakeFlags = lib.optionals cudaSupport [ "-DWITH_CUDA=true" ];
+  cmakeFlags = lib.optionals cudaSupport [
+    (lib.cmakeBool "WITH_CUDA" true)
+  ];
+
+  passthru = {
+    updateScript = gitUpdater { rev-prefix = "pcl-"; };
+  };
 
   meta = {
     homepage = "https://pointclouds.org/";
     description = "Open project for 2D/3D image and point cloud processing";
+    changelog = "https://github.com/PointCloudLibrary/pcl/blob/pcl-${finalAttrs.version}/CHANGES.md";
     license = lib.licenses.bsd3;
     maintainers = [ ];
     platforms = with lib.platforms; linux ++ darwin;
   };
-}
+})
