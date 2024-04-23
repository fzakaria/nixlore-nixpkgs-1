From: "Connor Baker" <connor.baker@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/71] opencv4: CUDA fixups
Date: Tue, 23 Apr 2024 03:54:35 +0000
Message-ID: <306172.patch.bca49ec1956b@nixpkgs.nixlore.dev>
In-Reply-To: <306172@nixpkgs.nixlore.dev>
References: <306172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306172/commits/bca49ec1956b3622a95a8bf5f40aacd07ed3aba9
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/opencv/4.x.nix | 24 +++++++++++------------
 pkgs/top-level/all-packages.nix           |  7 +++++++
 2 files changed, 19 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/libraries/opencv/4.x.nix b/pkgs/development/libraries/opencv/4.x.nix
index 649ac45c3f45..136a492ec178 100644
--- a/pkgs/development/libraries/opencv/4.x.nix
+++ b/pkgs/development/libraries/opencv/4.x.nix
@@ -246,7 +246,7 @@ let
   #https://github.com/OpenMathLib/OpenBLAS/wiki/Faq/4bded95e8dc8aadc70ce65267d1093ca7bdefc4c#multi-threaded
   openblas_ = blas.provider.override { singleThreaded = true; };
 
-  inherit (cudaPackages.cudaFlags) cudaCapabilities;
+  inherit (cudaPackages.flags) cudaCapabilities;
 
 in
 
@@ -370,21 +370,21 @@ effectiveStdenv.mkDerivation {
   ] ++ lib.optionals enableDocs [
     doxygen
     graphviz-nox
-  ] ++ lib.optionals enableCuda [
-    cudaPackages.cuda_cudart
+  ] ++ lib.optionals enableCuda ([
     cudaPackages.cuda_cccl # <thrust/*>
-    cudaPackages.libnpp # npp.h
+    cudaPackages.cuda_cudart # <cuda_runtime_api.h> -lcudart
+    cudaPackages.libnpp # npp.h -lnpp
     nvidia-optical-flow-sdk
   ] ++ lib.optionals enableCublas [
-    # May start using the default $out instead once
-    # https://github.com/NixOS/nixpkgs/issues/271792
-    # has been addressed
-    cudaPackages.libcublas # cublas_v2.h
+    cudaPackages.libcublas # <cublas_v2.h> -lcublas
   ] ++ lib.optionals enableCudnn [
-    cudaPackages.cudnn # cudnn.h
+    # NOTE: As of version 4.9, OpenCV does not support CUDNN 9.x.
+    # See: https://github.com/opencv/opencv/pull/25412
+    # Revisit when updating to OpenCV 4.10.
+    cudaPackages.cudnn_8 # <cudnn.h> -lcudnn
   ] ++ lib.optionals enableCufft [
-    cudaPackages.libcufft # cufft.h
-  ];
+    cudaPackages.libcufft # <cufft.h> -lcufft
+  ]);
 
   propagatedBuildInputs = lib.optionals enablePython [ pythonPackages.numpy ];
 
@@ -455,7 +455,7 @@ effectiveStdenv.mkDerivation {
     "-DCUDA_ARCH_BIN=${lib.concatStringsSep ";" cudaCapabilities}"
     "-DCUDA_ARCH_PTX=${lib.last cudaCapabilities}"
 
-    "-DNVIDIA_OPTICAL_FLOW_2_0_HEADERS_PATH=${nvidia-optical-flow-sdk}"
+    "-DNVIDIA_OPTICAL_FLOW_2_0_HEADERS_PATH=${lib.getOutput "include" nvidia-optical-flow-sdk}"
   ] ++ lib.optionals effectiveStdenv.isDarwin [
     "-DWITH_OPENCL=OFF"
     "-DWITH_LAPACK=OFF"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1810f55b6fce..c30e61f69d10 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22877,6 +22877,13 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks)
       AVFoundation Cocoa VideoDecodeAcceleration CoreMedia MediaToolbox Accelerate;
     pythonPackages = python3Packages;
+    # NOTE: CUDA 12.3 is the latest supported by OpenCV 4.9.
+    # For Jetson we use CUDA 12.2, as the 12.3 release does not provide cuda_cccl for Jetson.
+    cudaPackages =
+      if cudaPackages.flags.isJetsonBuild then
+        cudaPackages_12_2
+      else
+        cudaPackages_12_3;
   };
 
   opencv4WithoutCuda = opencv4.override {
