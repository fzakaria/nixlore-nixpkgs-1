From: "Gavin Zhao" <git@gzgz.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/28] rocmPackages_6.rocfft: fix build with new HIP compiler and respect NIX_BUILD_CORES
Date: Sat, 22 Feb 2025 05:56:03 +0000
Message-ID: <384159.patch.c97c634c248b@nixpkgs.nixlore.dev>
In-Reply-To: <384159@nixpkgs.nixlore.dev>
References: <384159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384159/commits/c97c634c248b68917166b111e79cce3da2b752dd
X-GitHub-Login: GZGavinZhao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Gavin Zhao <git@gzgz.dev>
---
 .../rocm-modules/6/rocfft/default.nix         | 20 ++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/rocm-modules/6/rocfft/default.nix b/pkgs/development/rocm-modules/6/rocfft/default.nix
index 3a53ab635fa8..fc529495f851 100644
--- a/pkgs/development/rocm-modules/6/rocfft/default.nix
+++ b/pkgs/development/rocm-modules/6/rocfft/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   rocmUpdateScript,
   cmake,
   clr,
@@ -38,10 +39,21 @@ stdenv.mkDerivation (finalAttrs: {
   # FIXME: rocfft_aot_helper times out build due to no logs!!
   buildInputs = [ sqlite ];
 
+  patches = [
+    (fetchpatch {
+      name = "allow-setting-rocfft_concurrency-using-envvar.patch";
+      url = "https://github.com/GZGavinZhao/rocFFT/commit/627e0d15cf38a32227ce3f0a847054987eef4476.patch";
+      hash = "sha256-NuawjU/DQA5rpefXIMCN4uwmIZI0DitYqbnujScYO+Y=";
+    })
+  ];
+
+  postPatch = ''
+    export ROCFFT_CONCURRENCY=$NIX_BUILD_CORES
+  '';
+
   cmakeFlags =
     [
-      "-DCMAKE_C_COMPILER=hipcc"
-      "-DCMAKE_CXX_COMPILER=hipcc"
+      (lib.cmakeFeature "CMAKE_CXX_COMPILER" "${clr.hipClangPath}/clang++")
       "-DSQLITE_USE_SYSTEM_PACKAGE=ON"
       # Manually define CMAKE_INSTALL_<DIR>
       # See: https://github.com/NixOS/nixpkgs/pull/197838
@@ -53,9 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
       "-DAMDGPU_TARGETS=${lib.concatStringsSep ";" gpuTargets}"
     ];
 
-  preConfigure = ''
-    makeFlagsArray+=("-l$(((NIX_BUILD_CORES * 2) / 3))")
-  '';
+  hardeningDisable = [ "zerocallusedregs" "stackprotector" ];
 
   passthru = {
     test = stdenv.mkDerivation {
