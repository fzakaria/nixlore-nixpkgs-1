From: "Gavin Zhao" <git@gzgz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/28] rocmPackages_6.rocblas: make hipBLASLt configurable
Date: Sat, 22 Feb 2025 05:55:50 +0000
Message-ID: <384159.patch.a771a33928f1@nixpkgs.nixlore.dev>
In-Reply-To: <384159@nixpkgs.nixlore.dev>
References: <384159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384159/commits/a771a33928f12ffa0d088f925386d94180fd32c0
X-GitHub-Login: GZGavinZhao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Gavin Zhao <git@gzgz.dev>
---
 pkgs/development/rocm-modules/6/rocblas/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/rocm-modules/6/rocblas/default.nix b/pkgs/development/rocm-modules/6/rocblas/default.nix
index abe3928f9158..f4aa83eadcbb 100644
--- a/pkgs/development/rocm-modules/6/rocblas/default.nix
+++ b/pkgs/development/rocm-modules/6/rocblas/default.nix
@@ -32,6 +32,9 @@
   # depends on some previous commits.
   tensileSepArch ? true,
   tensileLazyLib ? true,
+  # TODO: ideally this can be turned off depending on `gpuTargets` as hipBLASLt
+  # only supports a small number of targets.
+  withHipBlasLt ? true,
   # `gfx940`, `gfx941` are not present in this list because they are early
   # engineering samples, and all final MI300 hardware are `gfx942`:
   # https://github.com/NixOS/nixpkgs/pull/298388#issuecomment-2032791130
@@ -94,6 +97,8 @@ stdenv.mkDerivation (finalAttrs: {
     [
       python3
       hipblas-common
+    ]
+    ++ lib.optionals withHipBlasLt [
       hipblaslt
     ]
     ++ lib.optionals buildTensile [
@@ -143,6 +148,7 @@ stdenv.mkDerivation (finalAttrs: {
       (lib.cmakeBool "BUILD_WITH_TENSILE" buildTensile)
       (lib.cmakeBool "ROCM_SYMLINK_LIBS" false)
       (lib.cmakeFeature "ROCBLAS_TENSILE_LIBRARY_DIR" "lib/rocblas")
+      (lib.cmakeBool "BUILD_WITH_HIPBLASLT" withHipBlasLt)
       (lib.cmakeBool "BUILD_CLIENTS_TESTS" buildTests)
       (lib.cmakeBool "BUILD_CLIENTS_BENCHMARKS" buildBenchmarks)
       (lib.cmakeBool "BUILD_CLIENTS_SAMPLES" buildBenchmarks)
