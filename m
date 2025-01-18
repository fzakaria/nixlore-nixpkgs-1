From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 035/100] zeroad: pin boost183 and allow implicit-function-declaration to fix build
Date: Sat, 18 Jan 2025 19:16:14 +0000
Message-ID: <374868.patch.752c7de66e25@nixpkgs.nixlore.dev>
In-Reply-To: <374868@nixpkgs.nixlore.dev>
References: <374868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374868/commits/752c7de66e253cde55d9bc68c739f1da87b716d5
X-GitHub-Login: jrhahn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/0ad/game.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/0ad/game.nix b/pkgs/games/0ad/game.nix
index 7f41d04321a8..57927aaad218 100644
--- a/pkgs/games/0ad/game.nix
+++ b/pkgs/games/0ad/game.nix
@@ -10,7 +10,7 @@
   libidn,
   pkg-config,
   spidermonkey_78,
-  boost,
+  boost183,
   icu,
   libxml2,
   libpng,
@@ -43,7 +43,7 @@
 let
   # the game requires a special version 78.6.0 of spidermonkey, otherwise
   # we get compilation errors. We override the src attribute of spidermonkey_78
-  # in order to reuse that declartion, while giving it a different source input.
+  # in order to reuse that declaration, while giving it a different source input.
   spidermonkey_78_6 = spidermonkey_78.overrideAttrs (old: rec {
     version = "78.6.0";
     src = fetchurl {
@@ -72,7 +72,9 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     spidermonkey_78_6
-    boost
+    # boost 1.86 fails with the following error:
+    # error: 'boost::filesystem::wpath' {aka 'class boost::filesystem::path'} has no member named 'leaf'
+    boost183
     icu
     libxml2
     libpng
@@ -106,6 +108,8 @@ stdenv.mkDerivation rec {
     "-I${SDL2}/include/SDL2"
     "-I${fmt.dev}/include"
     "-I${nvidia-texture-tools.dev}/include"
+    # TODO: drop with next update
+    "-Wno-error=implicit-function-declaration"
   ];
 
   NIX_CFLAGS_LINK = toString [
