From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] abook: 0.6.1 -> 0.6.2
Date: Sat, 28 Jun 2025 18:37:17 +0000
Message-ID: <420813.patch.10a27266f340@nixpkgs.nixlore.dev>
In-Reply-To: <420813@nixpkgs.nixlore.dev>
References: <420813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420813/commits/10a27266f3405bdc7cc3d300c184b0b3324a001e
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ab/abook/package.nix | 36 +++++++++++++++++++------------
 1 file changed, 22 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/ab/abook/package.nix b/pkgs/by-name/ab/abook/package.nix
index 0fb3850790c7..f0cf91fb19e7 100644
--- a/pkgs/by-name/ab/abook/package.nix
+++ b/pkgs/by-name/ab/abook/package.nix
@@ -1,35 +1,43 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchgit,
   fetchpatch,
+  autoreconfHook,
   pkg-config,
   ncurses,
   readline,
-  autoreconfHook,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "abook";
-  version = "0.6.1";
+  version = "0.6.2";
 
-  src = fetchurl {
-    url = "http://abook.sourceforge.net/devel/abook-${version}.tar.gz";
-    sha256 = "1yf0ifyjhq2r003pnpn92mn0924bn9yxjifxxj2ldcsgd7w0vagh";
+  src = fetchgit {
+    url = "https://git.code.sf.net/p/abook/git";
+    rev = "ver_${lib.replaceStrings [ "." ] [ "_" ] finalAttrs.version}";
+    hash = "sha256-aV57Ob6KN6/eNPrxxmNOy/qfhG687uVy5WY0cd4daCU=";
   };
 
   patches = [
     (fetchpatch {
-      url = "https://projects.archlinux.org/svntogit/packages.git/plain/trunk/gcc5.patch?h=packages/abook";
-      name = "gcc5.patch";
-      sha256 = "13n3qd6yy45i5n8ppjn9hj6y63ymjrq96280683xk7f7rjavw5nn";
+      url = "https://aur.archlinux.org/cgit/aur.git/plain/abook-gcc15.patch?h=abook";
+      hash = "sha256-+73+USELoby8JvuVOWZe6E+xtdhajnLnDkzD/77QoTo=";
     })
   ];
 
+  # error: implicit declaration of function 'isalnum' [-Wimplicit-function-declaration]
+  # if (isalnum (*str)) *(p++) = *str;
+  postPatch = ''
+    substituteInPlace database.c \
+      --replace-fail '#include "xmalloc.h"' $'#include "xmalloc.h"\n#include <ctype.h>'
+  '';
+
   nativeBuildInputs = [
-    pkg-config
     autoreconfHook
+    pkg-config
   ];
+
   buildInputs = [
     ncurses
     readline
@@ -38,9 +46,9 @@ stdenv.mkDerivation rec {
   meta = {
     homepage = "http://abook.sourceforge.net/";
     description = "Text-based addressbook program designed to use with mutt mail client";
-    license = lib.licenses.gpl2;
+    license = lib.licenses.gpl3Only;
     maintainers = [ lib.maintainers.edwtjo ];
-    platforms = with lib.platforms; unix;
+    platforms = lib.platforms.unix;
     mainProgram = "abook";
   };
-}
+})
