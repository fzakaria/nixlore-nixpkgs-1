From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] superlu_dist: remove by default on enable_complex16 flag
Date: Sun, 16 Mar 2025 08:43:36 +0000
Message-ID: <390328.patch.71b6f2f450a2@nixpkgs.nixlore.dev>
In-Reply-To: <390328@nixpkgs.nixlore.dev>
References: <390328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390328/commits/71b6f2f450a22c556864ee2345a33c6f37694ee0
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/superlu_dist/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/su/superlu_dist/package.nix b/pkgs/by-name/su/superlu_dist/package.nix
index a0539c42c15c..7507ecec7353 100644
--- a/pkgs/by-name/su/superlu_dist/package.nix
+++ b/pkgs/by-name/su/superlu_dist/package.nix
@@ -64,7 +64,6 @@ stdenv.mkDerivation (finalAttrs: {
       (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
       (lib.cmakeBool "BUILD_STATIC_LIBS" stdenv.hostPlatform.isStatic)
       (lib.cmakeBool "enable_fortran" true)
-      (lib.cmakeBool "enable_complex16" true)
       (lib.cmakeBool "TPL_ENABLE_INTERNAL_BLASLIB" false)
       (lib.cmakeBool "TPL_ENABLE_LAPACKLIB" true)
       (lib.cmakeBool "TPL_ENABLE_PARMETISLIB" withParmetis)
