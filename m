From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Revert "llvmPackages.openmp: Make OMPD customisable, add missing Python dependency"
Date: Sat, 08 Feb 2025 11:49:36 +0000
Message-ID: <380326.patch.3c39c007c55d@nixpkgs.nixlore.dev>
In-Reply-To: <380326@nixpkgs.nixlore.dev>
References: <380326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380326/commits/3c39c007c55db9070cb33ce2e383016b277a6618
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit ecd9d98879729b38bc3c347b9f2d2708f7027f5b.

Mass rebuild accidentally merged to master.
---
 .../compilers/llvm/common/openmp/default.nix        | 13 +------------
 1 file changed, 1 insertion(+), 12 deletions(-)

diff --git a/pkgs/development/compilers/llvm/common/openmp/default.nix b/pkgs/development/compilers/llvm/common/openmp/default.nix
index 8b1218c1ba67..68c50e06abd3 100644
--- a/pkgs/development/compilers/llvm/common/openmp/default.nix
+++ b/pkgs/development/compilers/llvm/common/openmp/default.nix
@@ -14,15 +14,9 @@
 , clang-unwrapped
 , perl
 , pkg-config
-, python3
 , version
 , devExtraCmakeFlags ? []
-, ompdSupport ? true
-, ompdGdbSupport ? ompdSupport
 }:
-
-assert lib.assertMsg (ompdGdbSupport -> ompdSupport) "OMPD GDB support requires OMPD support!";
-
 let
   pname = "openmp";
   src' =
@@ -59,14 +53,9 @@ stdenv.mkDerivation (rec {
 
   buildInputs = [
     (if stdenv.buildPlatform == stdenv.hostPlatform then llvm else targetLlvm)
-  ] ++ lib.optionals (ompdSupport && ompdGdbSupport) [
-    python3
   ];
 
-  cmakeFlags = [
-    (lib.cmakeBool "LIBOMP_OMPD_SUPPORT" ompdSupport)
-    (lib.cmakeBool "LIBOMP_OMPD_GDB_SUPPORT" ompdGdbSupport)
-  ] ++ lib.optionals (lib.versions.major release_version == "13") [
+  cmakeFlags = lib.optionals (lib.versions.major release_version == "13") [
     "-DLIBOMPTARGET_BUILD_AMDGCN_BCLIB=OFF" # Building the AMDGCN device RTL fails
   ] ++ lib.optionals (lib.versionAtLeast release_version "14") [
     "-DCLANG_TOOL=${clang-unwrapped}/bin/clang"
