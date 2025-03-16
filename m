From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] superlu_dist: add flag BUILD_STATIC_LIBS
Date: Sun, 16 Mar 2025 08:43:35 +0000
Message-ID: <390328.patch.7692802e3d66@nixpkgs.nixlore.dev>
In-Reply-To: <390328@nixpkgs.nixlore.dev>
References: <390328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390328/commits/7692802e3d66d872850107f6a118865759b7a18e
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BUILD_SHARED_LIBS and BUILD_STATIC_LIBS are independent and should
be set separately.
---
 pkgs/by-name/su/superlu_dist/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/su/superlu_dist/package.nix b/pkgs/by-name/su/superlu_dist/package.nix
index 19c269135e1c..a0539c42c15c 100644
--- a/pkgs/by-name/su/superlu_dist/package.nix
+++ b/pkgs/by-name/su/superlu_dist/package.nix
@@ -62,6 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
     [
       (lib.cmakeBool "enable_examples" withExamples)
       (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
+      (lib.cmakeBool "BUILD_STATIC_LIBS" stdenv.hostPlatform.isStatic)
       (lib.cmakeBool "enable_fortran" true)
       (lib.cmakeBool "enable_complex16" true)
       (lib.cmakeBool "TPL_ENABLE_INTERNAL_BLASLIB" false)
