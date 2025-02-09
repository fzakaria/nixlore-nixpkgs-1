From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Reapply "llvmPackages.openmp: Build static libraries when appropriate"
Date: Sun, 09 Feb 2025 07:40:53 +0000
Message-ID: <380552.patch.dd2a3b50d76f@nixpkgs.nixlore.dev>
In-Reply-To: <380552@nixpkgs.nixlore.dev>
References: <380552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380552/commits/dd2a3b50d76f35957c00d2f8dcc0e8321df7e4cf
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit c006d5f0637d9a98d990e80e80b1fd932bb6025e.

Mass rebuild accidentally merged to master, now being resubmitted to
staging.
---
 pkgs/development/compilers/llvm/common/openmp/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/llvm/common/openmp/default.nix b/pkgs/development/compilers/llvm/common/openmp/default.nix
index 57ccee5155ff..d1fc8f74b9d3 100644
--- a/pkgs/development/compilers/llvm/common/openmp/default.nix
+++ b/pkgs/development/compilers/llvm/common/openmp/default.nix
@@ -65,6 +65,7 @@ stdenv.mkDerivation (rec {
   ];
 
   cmakeFlags = [
+    (lib.cmakeBool "LIBOMP_ENABLE_SHARED" (!stdenv.hostPlatform.isStatic && stdenv.hostPlatform.hasSharedLibraries))
     (lib.cmakeBool "LIBOMP_OMPD_SUPPORT" ompdSupport)
     (lib.cmakeBool "LIBOMP_OMPD_GDB_SUPPORT" ompdGdbSupport)
   ] ++ lib.optionals (lib.versions.major release_version == "13") [
