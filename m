From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] sauerbraten: format with nixfmt
Date: Wed, 11 Sep 2024 17:28:52 +0000
Message-ID: <341224.patch.214ef50a2a73@nixpkgs.nixlore.dev>
In-Reply-To: <341224@nixpkgs.nixlore.dev>
References: <341224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341224/commits/214ef50a2a7310b5b2d382d3f6906ccbe36f40f8
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/sauerbraten/default.nix | 36 +++++++++++++++++++-----------
 1 file changed, 23 insertions(+), 13 deletions(-)

diff --git a/pkgs/games/sauerbraten/default.nix b/pkgs/games/sauerbraten/default.nix
index b32ffadaea16..f23b1a296846 100644
--- a/pkgs/games/sauerbraten/default.nix
+++ b/pkgs/games/sauerbraten/default.nix
@@ -1,13 +1,14 @@
-{ lib
-, stdenv
-, fetchzip
-, SDL2
-, SDL2_image
-, SDL2_mixer
-, zlib
-, makeWrapper
-, copyDesktopItems
-, makeDesktopItem
+{
+  lib,
+  stdenv,
+  fetchzip,
+  SDL2,
+  SDL2_image,
+  SDL2_mixer,
+  zlib,
+  makeWrapper,
+  copyDesktopItems,
+  makeDesktopItem,
 }:
 
 stdenv.mkDerivation rec {
@@ -15,7 +16,9 @@ stdenv.mkDerivation rec {
   version = "2020-12-27";
 
   src = fetchzip {
-    url = "mirror://sourceforge/sauerbraten/sauerbraten_${builtins.replaceStrings [ "-" ] [ "_" ] version}_linux.tar.bz2";
+    url = "mirror://sourceforge/sauerbraten/sauerbraten_${
+      builtins.replaceStrings [ "-" ] [ "_" ] version
+    }_linux.tar.bz2";
     sha256 = "0llknzj23vx6f3y452by9c7wlhzclyq4bqi22qd52m3l916z2mn5";
   };
 
@@ -42,7 +45,11 @@ stdenv.mkDerivation rec {
       icon = "sauerbraten";
       desktopName = "Sauerbraten";
       comment = "FPS that uses an improved version of the Cube engine";
-      categories = [ "Application" "Game" "ActionGame" ];
+      categories = [
+        "Application"
+        "Game"
+        "ActionGame"
+      ];
     })
   ];
 
@@ -67,7 +74,10 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "Free multiplayer & singleplayer first person shooter, the successor of the Cube FPS";
     homepage = "http://sauerbraten.org";
-    maintainers = with maintainers; [ raskin ajs124 ];
+    maintainers = with maintainers; [
+      raskin
+      ajs124
+    ];
     mainProgram = "sauerbraten_client";
     hydraPlatforms =
       # raskin: tested amd64-linux;
