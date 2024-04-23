From: "Connor Baker" <connor.baker@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/71] katago: CUDA fixups
Date: Tue, 23 Apr 2024 03:54:38 +0000
Message-ID: <306172.patch.fd76175d1b07@nixpkgs.nixlore.dev>
In-Reply-To: <306172@nixpkgs.nixlore.dev>
References: <306172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306172/commits/fd76175d1b07a140c43616e3bd0877384d80a56f
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/katago/default.nix   | 53 ++++++++++++++++++---------------
 pkgs/top-level/all-packages.nix |  2 --
 2 files changed, 29 insertions(+), 26 deletions(-)

diff --git a/pkgs/games/katago/default.nix b/pkgs/games/katago/default.nix
index 4675a34c99e8..382c2bfc9daf 100644
--- a/pkgs/games/katago/default.nix
+++ b/pkgs/games/katago/default.nix
@@ -1,5 +1,5 @@
-{ stdenv, boost, cmake, config, cudaPackages, eigen, fetchFromGitHub, gperftools
-, lib, libzip, makeWrapper, ocl-icd, opencl-headers, openssl
+{ autoAddDriverRunpath, stdenv, boost, cmake, config, cudaPackages, eigen, fetchFromGitHub, gperftools
+, lib, libzip, makeWrapper, mesa, ocl-icd, opencl-headers, openssl
 , writeShellScriptBin, enableAVX2 ? stdenv.hostPlatform.avx2Support
 , backend ? if config.cudaSupport then "cuda" else "opencl"
 , enableBigBoards ? false, enableContrib ? false, enableTcmalloc ? true
@@ -23,18 +23,32 @@ in stdenv.mkDerivation rec {
     sha256 = "sha256-hZc8LlOxnVqJqyqOSIWKv3550QOaGr79xgqsAQ8B8SM=";
   };
 
-  nativeBuildInputs = [ cmake makeWrapper ];
+  nativeBuildInputs = [
+    autoAddDriverRunpath
+    cmake
+    makeWrapper
+  ] ++ lib.optionals (backend == "cuda" || backend == "tensorrt") [
+    cudaPackages.cuda_nvcc
+  ];
+
+  buildInputs = [
+    libzip
+    boost
+  ] ++ lib.optionals (backend == "eigen") [ eigen ] 
+  ++ lib.optionals (backend == "cuda" || backend == "tensorrt") [
+    cudaPackages.cuda_cudart
+    mesa.drivers
+  ] ++ lib.optionals (backend == "cuda") [
+    cudaPackages.cuda_cccl # <nv/target>
+
+    # NOTE: Only CUDNN 8.x is supported as of release 1.14.1.
+    cudaPackages.cudnn_8
 
-  buildInputs = [ libzip boost ] ++ lib.optionals (backend == "eigen") [ eigen ]
-    ++ lib.optionals (backend == "cuda") [
-      cudaPackages.cudnn
-      cudaPackages.cudatoolkit
-    ] ++ lib.optionals (backend == "tensorrt") [
-      cudaPackages.cudatoolkit
-      cudaPackages.tensorrt
-    ] ++ lib.optionals (backend == "opencl") [ opencl-headers ocl-icd ]
-    ++ lib.optionals enableContrib [ openssl ]
-    ++ lib.optionals enableTcmalloc [ gperftools ];
+    cudaPackages.libcublas
+  ] ++ lib.optionals (backend == "tensorrt") [ cudaPackages.tensorrt ] 
+  ++ lib.optionals (backend == "opencl") [ opencl-headers ocl-icd ]
+  ++ lib.optionals enableContrib [ openssl ]
+  ++ lib.optionals enableTcmalloc [ gperftools ];
 
   cmakeFlags = [
     (lib.cmakeFeature "USE_BACKEND" (lib.toUpper backend))
@@ -50,21 +64,12 @@ in stdenv.mkDerivation rec {
 
   preConfigure = ''
     cd cpp/
-  '' + lib.optionalString (backend == "cuda") ''
-    export CUDNN_INCLUDE_DIR="${cudaPackages.cudnn.dev}"
-    export CUDNN_LIBRARY="${cudaPackages.cudnn.lib}"
-  '' + lib.optionalString (backend == "cuda" || backend == "tensorrt") ''
-    export CUDA_PATH="${cudaPackages.cudatoolkit}"
-    export EXTRA_LDFLAGS="-L/run/opengl-driver/lib"
   '';
 
   installPhase = ''
     runHook preInstall
-    mkdir -p $out/bin; cp katago $out/bin;
-  '' + lib.optionalString (backend == "cuda" || backend == "tensorrt") ''
-    wrapProgram $out/bin/katago \
-      --prefix LD_LIBRARY_PATH : "/run/opengl-driver/lib"
-  '' + ''
+    mkdir -p $out/bin
+    cp katago $out/bin
     runHook postInstall
   '';
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c30e61f69d10..ad0be097f246 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -35633,7 +35633,6 @@ with pkgs;
 
   katagoWithCuda = katago.override {
     backend = "cuda";
-    cudaPackages = cudaPackages_12;
   };
 
   katagoCPU = katago.override {
@@ -35642,7 +35641,6 @@ with pkgs;
 
   katagoTensorRT = katago.override {
     backend = "tensorrt";
-    cudaPackages = cudaPackages_12;
   };
 
   klavaro = callPackage ../games/klavaro { };
