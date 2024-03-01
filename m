From: "binarycat" <binarycat@envs.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gforth: 0.7.9_20230518 -> 0.7.9_20240229
Date: Fri, 01 Mar 2024 22:31:43 +0000
Message-ID: <292671.patch.016963be7068@nixpkgs.nixlore.dev>
In-Reply-To: <292671@nixpkgs.nixlore.dev>
References: <292671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292671/commits/016963be70681757ad39cb05f5560735cb19f024
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also updated to use finalAttrs pattern, updated metadata, and added myself as a maintainer.
---
 pkgs/development/compilers/gforth/default.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/compilers/gforth/default.nix b/pkgs/development/compilers/gforth/default.nix
index b76482ba5963..691ef3889657 100644
--- a/pkgs/development/compilers/gforth/default.nix
+++ b/pkgs/development/compilers/gforth/default.nix
@@ -6,15 +6,15 @@ let
   swig = callPackage ./swig.nix { };
   bootForth = callPackage ./boot-forth.nix { };
   lispDir = "${placeholder "out"}/share/emacs/site-lisp";
-in stdenv.mkDerivation rec {
+in stdenv.mkDerivation (finalAttrs: {
 
   pname = "gforth";
-  version = "0.7.9_20230518";
+  version = "0.7.9_20240229";
 
   src = fetchFromGitHub {
     owner = "forthy42";
     repo = "gforth";
-    rev = version;
+    rev = finalAttrs.version;
     hash = "sha256-rXtmmENBt9RMdLPq8GDyndh4+CYnCmz6NYpe3kH5OwU=";
   };
 
@@ -39,9 +39,10 @@ in stdenv.mkDerivation rec {
 
   meta = {
     description = "The Forth implementation of the GNU project";
-    homepage = "https://github.com/forthy42/gforth";
+    homepage = "https://gforth.org/";
     license = lib.licenses.gpl3;
     broken = stdenv.isDarwin && stdenv.isAarch64; # segfault when running ./gforthmi
     platforms = lib.platforms.all;
+    maintainers = [ lib.maintainers.binarycat ];
   };
-}
+})
