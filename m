From: "Gavin Zhao" <git@gzgz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/28] rocmPackages_6.composable_kernel: fix build with new HIP compiler
Date: Sat, 22 Feb 2025 05:56:07 +0000
Message-ID: <384159.patch.919f1b481f8f@nixpkgs.nixlore.dev>
In-Reply-To: <384159@nixpkgs.nixlore.dev>
References: <384159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384159/commits/919f1b481f8fd2b23958e37f788841225fd2d6cb
X-GitHub-Login: GZGavinZhao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Gavin Zhao <git@gzgz.dev>
---
 .../rocm-modules/6/composable_kernel/default.nix     | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/rocm-modules/6/composable_kernel/default.nix b/pkgs/development/rocm-modules/6/composable_kernel/default.nix
index 2280846e8896..c3576eb2fe71 100644
--- a/pkgs/development/rocm-modules/6/composable_kernel/default.nix
+++ b/pkgs/development/rocm-modules/6/composable_kernel/default.nix
@@ -5,7 +5,6 @@
   rocmUpdateScript,
   cmake,
   rocm-cmake,
-  rocm-merged-llvm,
   clr,
   rocm-device-libs,
   rocminfo,
@@ -89,8 +88,12 @@ stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
   enableParallelBuilding = true;
   requiredSystemFeatures = [ "big-parallel" ];
-  env.ROCM_PATH = clr;
-  env.HIP_CLANG_PATH = "${rocm-merged-llvm}/bin";
+  hardeningDisable = [ "zerocallusedregs" "stackprotector" ];
+
+  env = {
+    CXXFLAGS = "-w";
+    HIPFLAGS = "-w";
+  };
 
   cmakeFlags =
     [
@@ -107,7 +110,8 @@ stdenv.mkDerivation (finalAttrs: {
       "-DCMAKE_INSTALL_INCLUDEDIR=include"
       "-DBUILD_DEV=OFF"
       "-DROCM_PATH=${clr}"
-      "-DCMAKE_HIP_COMPILER_ROCM_ROOT=${clr}"
+      (lib.cmakeFeature "CMAKE_CXX_COMPILER" "${clr.hipClangPath}/clang++")
+      (lib.cmakeFeature "CMAKE_HIP_COMPILER" "${clr.hipClangPath}/clang++")
 
       # FP8 can build for 908/90a but very slow build
       # and produces unusably slow kernels that are huge
