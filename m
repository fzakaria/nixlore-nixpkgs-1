From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] pcl: move to by-name
Date: Fri, 14 Feb 2025 12:15:07 +0000
Message-ID: <382027.patch.25d3e5cb4919@nixpkgs.nixlore.dev>
In-Reply-To: <382027@nixpkgs.nixlore.dev>
References: <382027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382027/commits/25d3e5cb4919baf5d47ef85d5ccbbb10cd5766b0
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pc/pcl/package.nix            | 72 ++++++++++++++++++
 pkgs/development/libraries/pcl/default.nix | 85 ----------------------
 pkgs/top-level/all-packages.nix            |  4 -
 3 files changed, 72 insertions(+), 89 deletions(-)
 create mode 100644 pkgs/by-name/pc/pcl/package.nix
 delete mode 100644 pkgs/development/libraries/pcl/default.nix

diff --git a/pkgs/by-name/pc/pcl/package.nix b/pkgs/by-name/pc/pcl/package.nix
new file mode 100644
index 000000000000..ed3b851cbc0d
--- /dev/null
+++ b/pkgs/by-name/pc/pcl/package.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  qhull,
+  flann,
+  boost,
+  vtk,
+  eigen,
+  pkg-config,
+  libsForQt5,
+  libusb1,
+  libpcap,
+  libtiff,
+  libXt,
+  libpng,
+  config,
+  cudaSupport ? config.cudaSupport,
+  cudaPackages,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "pcl";
+  version = "1.13.0";
+
+  src = fetchFromGitHub {
+    owner = "PointCloudLibrary";
+    repo = "pcl";
+    rev = "${pname}-${version}";
+    sha256 = "sha256-JDiDAmdpwUR3Sff63ehyvetIFXAgGOrI+HEaZ5lURps=";
+  };
+
+  # remove attempt to prevent (x86/x87-specific) extended precision use
+  # when SSE not detected
+  postPatch = lib.optionalString (!stdenv.hostPlatform.isx86) ''
+    sed -i '/-ffloat-store/d' cmake/pcl_find_sse.cmake
+  '';
+
+  nativeBuildInputs = [
+    pkg-config
+    cmake
+    libsForQt5.wrapQtAppsHook
+  ] ++ lib.optionals cudaSupport [ cudaPackages.cuda_nvcc ];
+
+  buildInputs = [
+    eigen
+    libusb1
+    libpcap
+    libsForQt5.qtbase
+    libXt
+  ];
+
+  propagatedBuildInputs = [
+    boost
+    flann
+    libpng
+    libtiff
+    qhull
+    vtk
+  ];
+
+  cmakeFlags = lib.optionals cudaSupport [ "-DWITH_CUDA=true" ];
+
+  meta = {
+    homepage = "https://pointclouds.org/";
+    description = "Open project for 2D/3D image and point cloud processing";
+    license = lib.licenses.bsd3;
+    maintainers = [ ];
+    platforms = with lib.platforms; linux ++ darwin;
+  };
+}
diff --git a/pkgs/development/libraries/pcl/default.nix b/pkgs/development/libraries/pcl/default.nix
deleted file mode 100644
index 7f2b0e9f1c9e..000000000000
--- a/pkgs/development/libraries/pcl/default.nix
+++ /dev/null
@@ -1,85 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  wrapQtAppsHook,
-  cmake,
-  qhull,
-  flann,
-  boost,
-  vtk,
-  eigen,
-  pkg-config,
-  qtbase,
-  libusb1,
-  libpcap,
-  libtiff,
-  libXt,
-  libpng,
-  Cocoa,
-  AGL,
-  OpenGL,
-  config,
-  cudaSupport ? config.cudaSupport,
-  cudaPackages,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "pcl";
-  version = "1.13.0";
-
-  src = fetchFromGitHub {
-    owner = "PointCloudLibrary";
-    repo = "pcl";
-    rev = "${pname}-${version}";
-    sha256 = "sha256-JDiDAmdpwUR3Sff63ehyvetIFXAgGOrI+HEaZ5lURps=";
-  };
-
-  # remove attempt to prevent (x86/x87-specific) extended precision use
-  # when SSE not detected
-  postPatch = lib.optionalString (!stdenv.hostPlatform.isx86) ''
-    sed -i '/-ffloat-store/d' cmake/pcl_find_sse.cmake
-  '';
-
-  nativeBuildInputs = [
-    pkg-config
-    cmake
-    wrapQtAppsHook
-  ] ++ lib.optionals cudaSupport [ cudaPackages.cuda_nvcc ];
-
-  buildInputs =
-    [
-      eigen
-      libusb1
-      libpcap
-      qtbase
-      libXt
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      Cocoa
-      AGL
-    ];
-
-  propagatedBuildInputs = [
-    boost
-    flann
-    libpng
-    libtiff
-    qhull
-    vtk
-  ];
-
-  cmakeFlags =
-    lib.optionals stdenv.hostPlatform.isDarwin [
-      "-DOPENGL_INCLUDE_DIR=${OpenGL}/Library/Frameworks"
-    ]
-    ++ lib.optionals cudaSupport [ "-DWITH_CUDA=true" ];
-
-  meta = {
-    homepage = "https://pointclouds.org/";
-    description = "Open project for 2D/3D image and point cloud processing";
-    license = lib.licenses.bsd3;
-    maintainers = [ ];
-    platforms = with lib.platforms; linux ++ darwin;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fb3618d837a1..fb3d2a8a54f9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10214,10 +10214,6 @@ with pkgs;
     buildPythonPackage buildPythonApplication setuptools pycsdr pydigiham;
   };
 
-  pcl = libsForQt5.callPackage ../development/libraries/pcl {
-    inherit (darwin.apple_sdk_11_0.frameworks) Cocoa AGL OpenGL;
-  };
-
   pcre = callPackage ../development/libraries/pcre { };
   pcre16 = res.pcre.override { variant = "pcre16"; };
   # pcre32 seems unused
