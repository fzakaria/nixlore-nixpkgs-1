From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] superlu_dist: disable example by default
Date: Sun, 16 Mar 2025 08:43:34 +0000
Message-ID: <390328.patch.092714393372@nixpkgs.nixlore.dev>
In-Reply-To: <390328@nixpkgs.nixlore.dev>
References: <390328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390328/commits/0927143933723eceb33364065cbb638b99ac4153
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/superlu_dist/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/su/superlu_dist/package.nix b/pkgs/by-name/su/superlu_dist/package.nix
index 3b6c0124de16..19c269135e1c 100644
--- a/pkgs/by-name/su/superlu_dist/package.nix
+++ b/pkgs/by-name/su/superlu_dist/package.nix
@@ -10,7 +10,7 @@
   mpiCheckPhaseHook,
   metis,
   parmetis,
-
+  withExamples ? false,
   # Todo: ask for permission of unfree parmetis
   withParmetis ? false,
 }:
@@ -60,6 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   cmakeFlags =
     [
+      (lib.cmakeBool "enable_examples" withExamples)
       (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
       (lib.cmakeBool "enable_fortran" true)
       (lib.cmakeBool "enable_complex16" true)
