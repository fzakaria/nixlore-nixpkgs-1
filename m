From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Revert "llvmPackages.openmp: Build static libraries when appropriate"
Date: Sat, 08 Feb 2025 11:49:35 +0000
Message-ID: <380326.patch.44a5dac25d15@nixpkgs.nixlore.dev>
In-Reply-To: <380326@nixpkgs.nixlore.dev>
References: <380326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380326/commits/44a5dac25d15b47ccd36c79424207133d5026f27
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 21a8b8d45ef459b0984e95d135ab38aa3619e352.

Mass rebuild accidentally merged to master.
---
 pkgs/development/compilers/llvm/common/openmp/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/compilers/llvm/common/openmp/default.nix b/pkgs/development/compilers/llvm/common/openmp/default.nix
index d6e176192b95..8b1218c1ba67 100644
--- a/pkgs/development/compilers/llvm/common/openmp/default.nix
+++ b/pkgs/development/compilers/llvm/common/openmp/default.nix
@@ -64,7 +64,6 @@ stdenv.mkDerivation (rec {
   ];
 
   cmakeFlags = [
-    (lib.cmakeBool "LIBOMP_ENABLE_SHARED" (!stdenv.hostPlatform.isStatic && stdenv.hostPlatform.hasSharedLibraries))
     (lib.cmakeBool "LIBOMP_OMPD_SUPPORT" ompdSupport)
     (lib.cmakeBool "LIBOMP_OMPD_GDB_SUPPORT" ompdGdbSupport)
   ] ++ lib.optionals (lib.versions.major release_version == "13") [
