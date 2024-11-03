From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] frozen-bubble: nixfmt
Date: Sun, 03 Nov 2024 07:53:34 +0000
Message-ID: <353296.patch.c2bdeceef345@nixpkgs.nixlore.dev>
In-Reply-To: <353296@nixpkgs.nixlore.dev>
References: <353296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353296/commits/c2bdeceef3450f05573dcd1599a150fd4171443b
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/frozen-bubble/package.nix | 39 +++++++++++++++++++----
 1 file changed, 33 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/fr/frozen-bubble/package.nix b/pkgs/by-name/fr/frozen-bubble/package.nix
index 72d0be794449..d08b5c1ae1ba 100644
--- a/pkgs/by-name/fr/frozen-bubble/package.nix
+++ b/pkgs/by-name/fr/frozen-bubble/package.nix
@@ -1,5 +1,14 @@
-{ lib, fetchurl, perlPackages, pkg-config, SDL, SDL_mixer, SDL_Pango, glib
-, copyDesktopItems, makeDesktopItem
+{
+  lib,
+  fetchurl,
+  perlPackages,
+  pkg-config,
+  SDL,
+  SDL_mixer,
+  SDL_Pango,
+  glib,
+  copyDesktopItems,
+  makeDesktopItem,
 }:
 perlPackages.buildPerlModule {
   pname = "frozen-bubble";
@@ -7,14 +16,32 @@ perlPackages.buildPerlModule {
 
   src = fetchurl {
     url = "mirror://cpan/authors/id/K/KT/KTHAKORE/Games-FrozenBubble-2.212.tar.gz";
-    sha256 = "721e04ff69c5233060656bfbf4002aa1aeadd96c95351f0c57bb85b6da35a305";
+    hash = "sha256-ch4E/2nFIzBgZWv79AAqoa6t2WyVNR8MV7uFtto1owU=";
   };
+
   patches = [ ./fix-compilation.patch ];
 
-  nativeBuildInputs = [ copyDesktopItems pkg-config ];
+  nativeBuildInputs = [
+    copyDesktopItems
+    pkg-config
+  ];
 
-  buildInputs =  [ glib SDL SDL_mixer SDL_Pango perlPackages.SDL perlPackages.FileSlurp ];
-  propagatedBuildInputs = with perlPackages; [ AlienSDL CompressBzip2 FileShareDir FileWhich IPCSystemSimple LocaleMaketextLexicon ];
+  buildInputs = [
+    glib
+    SDL
+    SDL_mixer
+    SDL_Pango
+    perlPackages.SDL
+    perlPackages.FileSlurp
+  ];
+  propagatedBuildInputs = with perlPackages; [
+    AlienSDL
+    CompressBzip2
+    FileShareDir
+    FileWhich
+    IPCSystemSimple
+    LocaleMaketextLexicon
+  ];
 
   perlPreHook = "export LD=$CC";
 
