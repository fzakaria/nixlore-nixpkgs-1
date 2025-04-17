From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] superlu_dist: add fortran support for Darwin platform
Date: Thu, 17 Apr 2025 08:45:52 +0000
Message-ID: <399418.patch.139ac1e9da49@nixpkgs.nixlore.dev>
In-Reply-To: <399418@nixpkgs.nixlore.dev>
References: <399418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399418/commits/139ac1e9da4906a45b24d8616ed1268def3db053
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/superlu_dist/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/su/superlu_dist/package.nix b/pkgs/by-name/su/superlu_dist/package.nix
index a2e5677ed2ef..79324369668c 100644
--- a/pkgs/by-name/su/superlu_dist/package.nix
+++ b/pkgs/by-name/su/superlu_dist/package.nix
@@ -13,7 +13,7 @@
   metis,
   parmetis,
   withExamples ? false,
-  fortranSupport ? stdenv.hostPlatform.isLinux,
+  fortranSupport ? true,
   enableOpenMP ? true,
   # Todo: ask for permission of unfree parmetis
   withParmetis ? false,
@@ -69,6 +69,9 @@ stdenv.mkDerivation (finalAttrs: {
     ++ lib.optionals withParmetis [
       metis
       parmetis
+    ]
+    ++ lib.optionals stdenv.cc.isClang [
+      gfortran.cc.lib
     ];
 
   propagatedBuildInputs = [ blas ];
