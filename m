From: "Connor Baker" <connor.baker@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/71] faiss: update cuda handling
Date: Tue, 23 Apr 2024 03:54:31 +0000
Message-ID: <306172.patch.42176a0c5e30@nixpkgs.nixlore.dev>
In-Reply-To: <306172@nixpkgs.nixlore.dev>
References: <306172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306172/commits/42176a0c5e30e5d96f5c69575e0b787aef804fbe
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/science/math/faiss/default.nix  | 59 +++++++++++--------
 1 file changed, 33 insertions(+), 26 deletions(-)

diff --git a/pkgs/development/libraries/science/math/faiss/default.nix b/pkgs/development/libraries/science/math/faiss/default.nix
index 78e2f5e89c02..c7fd071502c7 100644
--- a/pkgs/development/libraries/science/math/faiss/default.nix
+++ b/pkgs/development/libraries/science/math/faiss/default.nix
@@ -12,35 +12,32 @@
   blas,
   swig,
   autoAddDriverRunpath,
-  optLevel ?
-    let
-      optLevels =
-        lib.optionals stdenv.hostPlatform.avx2Support [ "avx2" ]
-        ++ lib.optionals stdenv.hostPlatform.sse4_1Support [ "sse4" ]
-        ++ [ "generic" ];
-    in
-    # Choose the maximum available optimization level
-    builtins.head optLevels,
+  optLevel ? null,
   faiss, # To run demos in the tests
   runCommand,
 }@inputs:
 
 let
-  inherit (cudaPackages) backendStdenv flags;
-
-  stdenv = if cudaSupport then backendStdenv else inputs.stdenv;
-
-  cudaComponents = with cudaPackages; [
-    cuda_cudart # cuda_runtime.h
-    libcublas
-    libcurand
-    cuda_cccl
-
-    # cuda_profiler_api.h
-    (cudaPackages.cuda_profiler_api or cudaPackages.cuda_nvprof)
-  ];
+  inherit (cudaPackages) flags;
+
+  stdenv = builtins.throw "Use effectiveStdenv instead of stdenv in this derivation.";
+  effectiveStdenv = if cudaSupport then cudaPackages.backendStdenv else inputs.stdenv;
+
+  optLevel = builtins.throw "Use effectiveOptLevel instead of optLevel in this derivation.";
+  effectiveOptLevel =
+    if inputs.optLevel or null != null then
+      inputs.optLevel
+    else
+      let
+        optLevels =
+          lib.optionals effectiveStdenv.hostPlatform.avx2Support [ "avx2" ]
+          ++ lib.optionals effectiveStdenv.hostPlatform.sse4_1Support [ "sse4" ]
+          ++ [ "generic" ];
+      in
+      # Choose the maximum available optimization level
+      builtins.head optLevels;
 in
-stdenv.mkDerivation (finalAttrs: {
+effectiveStdenv.mkDerivation (finalAttrs: {
   pname = "faiss";
   version = "1.8.0";
 
@@ -84,14 +81,24 @@ stdenv.mkDerivation (finalAttrs: {
       swig
     ]
     ++ lib.optionals pythonSupport [ pythonPackages.numpy ]
-    ++ lib.optionals stdenv.cc.isClang [ llvmPackages.openmp ]
-    ++ lib.optionals cudaSupport cudaComponents;
+    ++ lib.optionals effectiveStdenv.cc.isClang [ llvmPackages.openmp ]
+    ++ lib.optionals cudaSupport [
+      cudaPackages.cuda_cudart
+      cudaPackages.libcublas
+      cudaPackages.libcurand # <curand_kernel.h>
+    ]
+    ++ lib.optionals (cudaSupport && cudaPackages ? cuda_profiler_api) [
+      cudaPackages.cuda_profiler_api # cuda_profiler_api.h
+    ]
+    ++ lib.optionals (cudaSupport && !(cudaPackages ? cuda_profiler_api)) [
+      cudaPackages.cuda_nvprof # cuda_profiler_api.h
+    ];
 
   cmakeFlags =
     [
       (lib.cmakeBool "FAISS_ENABLE_GPU" cudaSupport)
       (lib.cmakeBool "FAISS_ENABLE_PYTHON" pythonSupport)
-      (lib.cmakeFeature "FAISS_OPT_LEVEL" optLevel)
+      (lib.cmakeFeature "FAISS_OPT_LEVEL" effectiveOptLevel)
     ]
     ++ lib.optionals cudaSupport [
       (lib.cmakeFeature "CMAKE_CUDA_ARCHITECTURES" flags.cmakeCudaArchitecturesString)
