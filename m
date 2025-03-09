From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bviplus: modernize
Date: Sun, 09 Mar 2025 18:05:34 +0000
Message-ID: <388491.patch.f8af8e962fc8@nixpkgs.nixlore.dev>
In-Reply-To: <388491@nixpkgs.nixlore.dev>
References: <388491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388491/commits/f8af8e962fc8639a8872ba621d3c69aec62a9170
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bv/bviplus/package.nix | 24 ++++++++++--------------
 1 file changed, 10 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/bv/bviplus/package.nix b/pkgs/by-name/bv/bviplus/package.nix
index e6c299d3846b..bc4abeeb671d 100644
--- a/pkgs/by-name/bv/bviplus/package.nix
+++ b/pkgs/by-name/bv/bviplus/package.nix
@@ -6,13 +6,13 @@
   ncurses,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "bviplus";
   version = "1.0";
 
   src = fetchurl {
-    url = "mirror://sourceforge/project/bviplus/bviplus/${version}/bviplus-${version}.tgz";
-    sha256 = "08q2fdyiirabbsp5qpn3v8jxp4gd85l776w6gqvrbjwqa29a8arg";
+    url = "mirror://sourceforge/project/bviplus/bviplus/${finalAttrs.version}/bviplus-${finalAttrs.version}.tgz";
+    hash = "sha256-LyukklCYy5U3foabc2hB7ZHbJdrDXlyuXkvlGH1zAiM=";
   };
 
   patches = [
@@ -21,28 +21,24 @@ stdenv.mkDerivation rec {
     (fetchpatch {
       name = "ncurses-6.3.patch";
       url = "https://sourceforge.net/p/bviplus/bugs/7/attachment/bviplus-ncurses-6.2.patch";
-      sha256 = "1g3s2fdly3qliy67f3dlb12a03a21zkjbya6gap4mqxhyyjbp46x";
+      hash = "sha256-3ZC7pPew40quekb5JecPQg2gRFi0DXeMjxQPT5sTerw=";
       # svn patch, rely on prefix added by fetchpatch:
       extraPrefix = "";
     })
   ];
 
-  buildInputs = [
-    ncurses
-  ];
+  buildInputs = [ ncurses ];
 
   makeFlags = [ "PREFIX=$(out)" ];
 
-  buildFlags = [ "CFLAGS=-fgnu89-inline" ];
-
-  env.NIX_CFLAGS_COMPILE = "-Wno-implicit-int";
+  env.NIX_CFLAGS_COMPILE = "-Wno-implicit-int -fgnu89-inline";
 
-  meta = with lib; {
+  meta = {
     description = "Ncurses based hex editor with a vim-like interface";
     homepage = "https://bviplus.sourceforge.net";
-    license = licenses.gpl3;
-    platforms = platforms.linux;
+    license = lib.licenses.gpl3;
+    platforms = lib.platforms.linux;
     maintainers = [ ];
     mainProgram = "bviplus";
   };
-}
+})
