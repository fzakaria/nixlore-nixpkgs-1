From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 059/100] superlu_dist: add fortran support for Darwin platform
Date: Sat, 19 Apr 2025 17:01:35 +0000
Message-ID: <400125.patch.1589b4a345a6@nixpkgs.nixlore.dev>
In-Reply-To: <400125@nixpkgs.nixlore.dev>
References: <400125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400125/commits/1589b4a345a617b8ab7b552d5741d30f6e65ede7
X-GitHub-Login: khabdrick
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
