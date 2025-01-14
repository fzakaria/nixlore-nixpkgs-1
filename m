From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zeroad: pin boost183 and allow implicit-function-declaration to fix build
Date: Tue, 14 Jan 2025 23:53:14 +0000
Message-ID: <373889.patch.ac72e7050560@nixpkgs.nixlore.dev>
In-Reply-To: <373889@nixpkgs.nixlore.dev>
References: <373889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373889/commits/ac72e705056005ccd2db3957a5c68ef9aa6b8ad8
X-GitHub-Login: SuperSandro2000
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
