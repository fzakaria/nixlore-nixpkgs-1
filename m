From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] rtabmap: move to by-name
Date: Fri, 14 Feb 2025 12:15:12 +0000
Message-ID: <382027.patch.c7e6aa5a9db1@nixpkgs.nixlore.dev>
In-Reply-To: <382027@nixpkgs.nixlore.dev>
References: <382027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382027/commits/c7e6aa5a9db1f4ef78cd699cfb1f7b695c56ef97
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/rtabmap/default.nix | 82 ---------------------
 pkgs/by-name/rt/rtabmap/package.nix         | 81 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 +-
 3 files changed, 82 insertions(+), 83 deletions(-)
 delete mode 100644 pkgs/applications/video/rtabmap/default.nix
 create mode 100644 pkgs/by-name/rt/rtabmap/package.nix

diff --git a/pkgs/applications/video/rtabmap/default.nix b/pkgs/applications/video/rtabmap/default.nix
deleted file mode 100644
index fc22d8988eae..000000000000
--- a/pkgs/applications/video/rtabmap/default.nix
+++ /dev/null
@@ -1,82 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  pkg-config,
-  cmake,
-  opencv,
-  pcl,
-  libusb1,
-  eigen,
-  wrapQtAppsHook,
-  qtbase,
-  g2o,
-  ceres-solver,
-  zed-open-capture,
-  hidapi,
-  octomap,
-  freenect,
-  libdc1394,
-  libGL,
-  libGLU,
-  vtkWithQt5,
-  wrapGAppsHook3,
-  liblapack,
-  xorg,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "rtabmap";
-  version = "0.21.4.1";
-
-  src = fetchFromGitHub {
-    owner = "introlab";
-    repo = "rtabmap";
-    tag = version;
-    hash = "sha256-y/p1uFSxVQNXO383DLGCg4eWW7iu1esqpWlyPMF3huk=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    wrapQtAppsHook
-    wrapGAppsHook3
-  ];
-  buildInputs = [
-    ## Required
-    opencv
-    opencv.cxxdev
-    pcl
-    liblapack
-    xorg.libSM
-    xorg.libICE
-    xorg.libXt
-    ## Optional
-    libusb1
-    eigen
-    g2o
-    ceres-solver
-    # libpointmatcher - ABI mismatch
-    octomap
-    freenect
-    libdc1394
-    # librealsense - missing includedir
-    qtbase
-    libGL
-    libGLU
-    vtkWithQt5
-    zed-open-capture
-    hidapi
-  ];
-
-  # Disable warnings that are irrelevant to us as packagers
-  cmakeFlags = [ "-Wno-dev" ];
-
-  meta = with lib; {
-    description = "Real-Time Appearance-Based 3D Mapping";
-    homepage = "https://introlab.github.io/rtabmap/";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ marius851000 ];
-    platforms = with platforms; linux;
-  };
-}
diff --git a/pkgs/by-name/rt/rtabmap/package.nix b/pkgs/by-name/rt/rtabmap/package.nix
new file mode 100644
index 000000000000..fed1babcb608
--- /dev/null
+++ b/pkgs/by-name/rt/rtabmap/package.nix
@@ -0,0 +1,81 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  cmake,
+  opencv,
+  pcl,
+  libusb1,
+  eigen,
+  g2o,
+  ceres-solver,
+  zed-open-capture,
+  hidapi,
+  octomap,
+  freenect,
+  libdc1394,
+  libsForQt5,
+  libGL,
+  libGLU,
+  vtkWithQt5,
+  wrapGAppsHook3,
+  liblapack,
+  xorg,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "rtabmap";
+  version = "0.21.4.1";
+
+  src = fetchFromGitHub {
+    owner = "introlab";
+    repo = "rtabmap";
+    tag = version;
+    hash = "sha256-y/p1uFSxVQNXO383DLGCg4eWW7iu1esqpWlyPMF3huk=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    libsForQt5.wrapQtAppsHook
+    wrapGAppsHook3
+  ];
+  buildInputs = [
+    ## Required
+    opencv
+    opencv.cxxdev
+    pcl
+    liblapack
+    xorg.libSM
+    xorg.libICE
+    xorg.libXt
+    ## Optional
+    libusb1
+    eigen
+    g2o
+    ceres-solver
+    # libpointmatcher - ABI mismatch
+    octomap
+    freenect
+    libdc1394
+    # librealsense - missing includedir
+    libsForQt5.qtbase
+    libGL
+    libGLU
+    vtkWithQt5
+    zed-open-capture
+    hidapi
+  ];
+
+  # Disable warnings that are irrelevant to us as packagers
+  cmakeFlags = [ "-Wno-dev" ];
+
+  meta = with lib; {
+    description = "Real-Time Appearance-Based 3D Mapping";
+    homepage = "https://introlab.github.io/rtabmap/";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ marius851000 ];
+    platforms = with platforms; linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fb3d2a8a54f9..f20d87d0fe1c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4780,7 +4780,7 @@ with pkgs;
 
   rocket = libsForQt5.callPackage ../tools/graphics/rocket { };
 
-  rtabmap = libsForQt5.callPackage ../applications/video/rtabmap/default.nix {
+  rtabmap = callPackage ../by-name/rt/rtabmap/package.nix {
     pcl = pcl.override { vtk = vtkWithQt5; };
   };
 
