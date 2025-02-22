From: "Gavin Zhao" <git@gzgz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/28] rocmPackages_6.hipblas: fix build with new HIP compiler
Date: Sat, 22 Feb 2025 05:56:06 +0000
Message-ID: <384159.patch.08bf5f88ea26@nixpkgs.nixlore.dev>
In-Reply-To: <384159@nixpkgs.nixlore.dev>
References: <384159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384159/commits/08bf5f88ea261d1bc210ad9b02b5d9352b593646
X-GitHub-Login: GZGavinZhao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Gavin Zhao <git@gzgz.dev>
---
 .../rocm-modules/6/hipblas/default.nix           | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/rocm-modules/6/hipblas/default.nix b/pkgs/development/rocm-modules/6/hipblas/default.nix
index 7c1b75be78d1..cff1f6844d69 100644
--- a/pkgs/development/rocm-modules/6/hipblas/default.nix
+++ b/pkgs/development/rocm-modules/6/hipblas/default.nix
@@ -5,6 +5,7 @@
   fetchpatch,
   rocmUpdateScript,
   cmake,
+  ninja,
   rocm-cmake,
   clr,
   gfortran,
@@ -19,6 +20,7 @@
   buildTests ? false,
   buildBenchmarks ? false,
   buildSamples ? false,
+  gpuTargets ? clr.localGpuTargets or clr.gpuTargets,
 }:
 
 # Can also use cuBLAS
@@ -69,13 +71,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     cmake
-    #ninja
+    ninja
     rocm-cmake
     clr
     gfortran
-    (writeShellScriptBin "amdclang++" ''
-      exec clang++ "$@"
-    '')
   ];
 
   propagatedBuildInputs = [ hipblas-common ];
@@ -95,10 +94,11 @@ stdenv.mkDerivation (finalAttrs: {
       lapack-reference
     ];
 
+  hardeningDisable = [ "zerocallusedregs" "stackprotector" ];
+
   cmakeFlags =
     [
-      "-DCMAKE_BUILD_TYPE=Release"
-      "-DCMAKE_CXX_COMPILER=${lib.getBin clr}/bin/hipcc"
+      "-DCMAKE_CXX_COMPILER=${clr.hipClangPath}/clang++"
       # Upstream is migrating to amdclang++, it is likely this will be correct in next version bump
       #"-DCMAKE_CXX_COMPILER=${lib.getBin clr}/bin/amdclang++"
       # Manually define CMAKE_INSTALL_<DIR>
@@ -106,7 +106,9 @@ stdenv.mkDerivation (finalAttrs: {
       "-DCMAKE_INSTALL_BINDIR=bin"
       "-DCMAKE_INSTALL_LIBDIR=lib"
       "-DCMAKE_INSTALL_INCLUDEDIR=include"
-      "-DAMDGPU_TARGETS=${rocblas.amdgpu_targets}" # FIXME:
+    ]
+    ++ lib.optionals (gpuTargets != [ ]) [
+      "-DAMDGPU_TARGETS=${lib.concatStringsSep ";" gpuTargets}"
     ]
     ++ lib.optionals buildTests [
       "-DBUILD_CLIENTS_TESTS=ON"
