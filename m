From: "Nicolas Patry" <patry.nicolas@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Fixing nsight_systems/nsight_compute with Cuda 12.8 support.
Date: Sun, 23 Feb 2025 17:24:10 +0000
Message-ID: <384560.patch.f1ddd3b6fcb2@nixpkgs.nixlore.dev>
In-Reply-To: <384560@nixpkgs.nixlore.dev>
References: <384560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384560/commits/f1ddd3b6fcb24ebe6e37a8d0f0e9269d871dc4e3
X-GitHub-Login: Narsil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cuda-modules/cuda/overrides.nix           | 51 +++++++++++++++++--
 .../cuda-modules/cudatoolkit/releases.nix     |  6 +++
 .../cuda-modules/cudnn/releases.nix           | 35 +++++++++++++
 .../generic-builders/manifest.nix             |  3 ++
 pkgs/top-level/all-packages.nix               |  2 +-
 5 files changed, 93 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/cuda-modules/cuda/overrides.nix b/pkgs/development/cuda-modules/cuda/overrides.nix
index 9a50c224063b..d6fac113a453 100644
--- a/pkgs/development/cuda-modules/cuda/overrides.nix
+++ b/pkgs/development/cuda-modules/cuda/overrides.nix
@@ -301,17 +301,36 @@ filterAndCreateOverrides {
       lib,
       qt5 ? null,
       qt6 ? null,
+      rdma-core,
     }:
     prevAttrs:
     let
       inherit (lib.strings) versionOlder versionAtLeast;
       inherit (prevAttrs) version;
       qt = if versionOlder version "2022.2.0" then qt5 else qt6;
+      qtwayland =
+        if lib.versions.major qt.qtbase.version == "5" then
+          lib.getBin qt.qtwayland
+        else
+          lib.getLib qt.qtwayland;
       inherit (qt) wrapQtAppsHook qtwebview;
     in
     {
       nativeBuildInputs = prevAttrs.nativeBuildInputs ++ [ wrapQtAppsHook ];
-      buildInputs = prevAttrs.buildInputs ++ [ qtwebview ];
+      buildInputs = prevAttrs.buildInputs ++ [
+        qtwebview
+        rdma-core
+        qtwayland
+        (qt.qtwebengine or qt.full)
+      ];
+      dontWrapQtApps = true;
+      postInstall = ''
+        moveToOutput 'ncu' "''${!outputBin}/bin"
+        moveToOutput 'ncu-ui' "''${!outputBin}/bin"
+        moveToOutput 'host/*' "''${!outputBin}/bin"
+        moveToOutput 'target/*' "''${!outputBin}/bin"
+        wrapQtApp "$bin/bin/host/linux-desktop-glibc_2_11_3-x64/ncu-ui.bin"
+      '';
       brokenConditions = prevAttrs.brokenConditions // {
         "Qt 5 missing (<2022.2.0)" = !(versionOlder version "2022.2.0" -> qt5 != null);
         "Qt 6 missing (>=2022.2.0)" = !(versionAtLeast version "2022.2.0" -> qt6 != null);
@@ -333,6 +352,7 @@ filterAndCreateOverrides {
       ucx,
       wayland,
       xorg,
+      boost178,
     }:
     prevAttrs:
     let
@@ -354,11 +374,10 @@ filterAndCreateOverrides {
         "nsight-systems/*/*/lib{ssl,ssh,crypto}*"
         "nsight-systems/*/*/libboost*"
         "nsight-systems/*/*/libexec"
-        "nsight-systems/*/*/libQt*"
         "nsight-systems/*/*/libstdc*"
         "nsight-systems/*/*/libgbm"
-        "nsight-systems/*/*/Plugins"
         "nsight-systems/*/*/python/bin/python"
+        "nsight-systems/*/*/Mesa"
       ];
       postPatch =
         prevAttrs.postPatch or ""
@@ -366,11 +385,19 @@ filterAndCreateOverrides {
           for path in $rmPatterns; do
             rm -r "$path"
           done
+          patchShebangs nsight-systems
         '';
       nativeBuildInputs = prevAttrs.nativeBuildInputs ++ [ qt.wrapQtAppsHook ];
+      dontWrapQtApps = true;
       buildInputs = prevAttrs.buildInputs ++ [
         (qt.qtdeclarative or qt.full)
         (qt.qtsvg or qt.full)
+        (qt.qtimageformats or qt.full)
+        (qt.qtpositioning or qt.full)
+        (qt.qtscxml or qt.full)
+        (qt.qttools or qt.full)
+        (qt.qtwebengine or qt.full)
+        (qt.qtwayland or qt.full)
         cuda_cudart.stubs
         gst_all_1.gst-plugins-base
         gst_all_1.gstreamer
@@ -378,6 +405,8 @@ filterAndCreateOverrides {
         numactl
         pulseaudio
         qt.qtbase
+        boost178
+        pulseaudio
         qtWaylandPlugins
         rdma-core
         ucx
@@ -387,6 +416,22 @@ filterAndCreateOverrides {
         xorg.libXrandr
         xorg.libXtst
       ];
+      postInstall =
+        # 1. Move dependencies of nsys, nsys-ui binaries to bin output
+        # 2. Fix paths in wrapper scripts
+        let
+          versionString = with lib.versions; "${majorMinor version}.${patch version}";
+        in
+        ''
+          moveToOutput 'nsight-systems/${versionString}/host-linux-*' "''${!outputBin}"
+          moveToOutput 'nsight-systems/${versionString}/target-linux-*' "''${!outputBin}"
+          moveToOutput 'nsight-systems/${versionString}/bin' "''${!outputBin}"
+
+          substituteInPlace $bin/bin/nsys $bin/bin/nsys-ui \
+            --replace-fail 'nsight-systems-#VERSION_RSPLIT#' nsight-systems/${versionString}
+
+          wrapQtApp "$bin/nsight-systems/${versionString}/host-linux-x64/nsys-ui.bin"
+        '';
 
       brokenConditions = prevAttrs.brokenConditions // {
         # Older releases require boost 1.70, which is deprecated in Nixpkgs
diff --git a/pkgs/development/cuda-modules/cudatoolkit/releases.nix b/pkgs/development/cuda-modules/cudatoolkit/releases.nix
index 9f3b818fdba7..075e74e58316 100644
--- a/pkgs/development/cuda-modules/cudatoolkit/releases.nix
+++ b/pkgs/development/cuda-modules/cudatoolkit/releases.nix
@@ -111,4 +111,10 @@
     url = "https://developer.download.nvidia.com/compute/cuda/12.8.0/local_installers/cuda_12.8.0_570.86.10_linux.run";
     sha256 = "sha256-YQhn3NbZTE42xJJPHQG52yjsCBZOivbHZPIbhCAGlfg=";
   };
+
+  "12.8" = {
+    version = "12.8.0";
+    url = "https://developer.download.nvidia.com/compute/cuda/12.8.0/local_installers/cuda_12.8.0_570.86.10_linux.run";
+    sha256 = "sha256-fBP6zjr2TW4WSNbjEB0xyBEedHFDrLAHfZc8FpCCBCI=";
+  };
 }
diff --git a/pkgs/development/cuda-modules/cudnn/releases.nix b/pkgs/development/cuda-modules/cudnn/releases.nix
index 13b330f9490b..f8cb5fc505cb 100644
--- a/pkgs/development/cuda-modules/cudnn/releases.nix
+++ b/pkgs/development/cuda-modules/cudnn/releases.nix
@@ -18,6 +18,13 @@
         url = "https://developer.download.nvidia.com/compute/cudnn/redist/cudnn/linux-aarch64/cudnn-linux-aarch64-9.3.0.75_cuda12-archive.tar.xz";
         hash = "sha256-Gq5L/O1j+TC0Z3+eko4ZeHjezi7dUcqPp6uDY9Dm7WA=";
       }
+      {
+        version = "9.7.1.26";
+        minCudaVersion = "12.0";
+        maxCudaVersion = "12.8";
+        url = "https://developer.download.nvidia.com/compute/cudnn/redist/cudnn/linux-aarch64/cudnn-linux-aarch64-9.7.1.26_cuda12-archive.tar.xz";
+        hash = "sha256-jDPWAXKOiJYpblPwg5FUSh7F0Dgg59LLnd+pX9y7r1w=";
+      }
     ];
     # powerpc
     linux-ppc64le = [ ];
@@ -93,6 +100,20 @@
         url = "https://developer.download.nvidia.com/compute/cudnn/redist/cudnn/linux-sbsa/cudnn-linux-sbsa-9.3.0.75_cuda11-archive.tar.xz";
         hash = "sha256-BLVvv3vuFcJOM5wrqU0Xqoi54zTQzRnnWFPcVFJ5S/c=";
       }
+      {
+        version = "9.7.1.26";
+        minCudaVersion = "12.0";
+        maxCudaVersion = "12.8";
+        url = "https://developer.download.nvidia.com/compute/cudnn/redist/cudnn/linux-sbsa/cudnn-linux-sbsa-9.7.1.26_cuda12-archive.tar.xz";
+        hash = "sha256-koJFUKlesnWwbJCZhBDhLOBRQOBQjwkFZExlTJ7Xp2Q=";
+      }
+      {
+        version = "9.7.1.26";
+        minCudaVersion = "11.8";
+        maxCudaVersion = "11.8";
+        url = "https://developer.download.nvidia.com/compute/cudnn/redist/cudnn/linux-sbsa/cudnn-linux-sbsa-9.7.1.26_cuda11-archive.tar.xz";
+        hash = "sha256-JcpY/ylUAaj37bzrJlerSDxO5KgPmpL40Mvl8VquHN4=";
+      }
     ];
     # x86_64
     linux-x86_64 = [
@@ -201,6 +222,20 @@
         url = "https://developer.download.nvidia.com/compute/cudnn/redist/cudnn/linux-x86_64/cudnn-linux-x86_64-9.3.0.75_cuda11-archive.tar.xz";
         hash = "sha256-Bp2ghM02jzn7gw1MTpMYAwZPtl52b0z33y2ko0aiup8";
       }
+      {
+        version = "9.7.1.26";
+        minCudaVersion = "12.0";
+        maxCudaVersion = "12.8";
+        url = "https://developer.download.nvidia.com/compute/cudnn/redist/cudnn/linux-x86_64/cudnn-linux-x86_64-9.7.1.26_cuda12-archive.tar.xz";
+        hash = "sha256-EJpeXGvN9Dlub2Pz+GLtLc8W7pPuA03HBKGxG98AwLE=";
+      }
+      {
+        version = "9.7.1.26";
+        minCudaVersion = "11.8";
+        maxCudaVersion = "11.8";
+        url = "https://developer.download.nvidia.com/compute/cudnn/redist/cudnn/linux-x86_64/cudnn-linux-x86_64-9.7.1.26_cuda11-archive.tar.xz";
+        hash = "sha256-c6rfLRtyGjS9e5CQjQKQYlfyrdvSRs+NtY4h1o2FXqI=";
+      }
 
     ];
   };
diff --git a/pkgs/development/cuda-modules/generic-builders/manifest.nix b/pkgs/development/cuda-modules/generic-builders/manifest.nix
index 2d5925514e71..e49d1fe0c40b 100644
--- a/pkgs/development/cuda-modules/generic-builders/manifest.nix
+++ b/pkgs/development/cuda-modules/generic-builders/manifest.nix
@@ -287,6 +287,9 @@ backendStdenv.mkDerivation (finalAttrs: {
   autoPatchelfIgnoreMissingDeps = [
     "libcuda.so"
     "libcuda.so.*"
+    "libnvidia-ml.so*"
+    # "libQtPropertyBrowser.so"
+    "libtiff.so.5"
   ];
 
   # _multioutPropagateDev() currently expects a space-separated string rather than an array
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1aaa97108e75..fe498b7152f2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2970,7 +2970,7 @@ with pkgs;
   cudaPackages_12_5 = callPackage ./cuda-packages.nix { cudaVersion = "12.5"; };
   cudaPackages_12_6 = callPackage ./cuda-packages.nix { cudaVersion = "12.6"; };
   cudaPackages_12_8 = callPackage ./cuda-packages.nix { cudaVersion = "12.8"; };
-  cudaPackages_12 = cudaPackages_12_4; # Latest supported by cudnn
+  cudaPackages_12 = cudaPackages_12_8; # Latest supported by cudnn
 
   cudaPackages = recurseIntoAttrs cudaPackages_12;
 
