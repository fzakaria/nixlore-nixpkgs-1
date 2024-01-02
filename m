From: "Claudio Bley" <claudio.bley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] mediathekview: Add desktop file
Date: Tue, 02 Jan 2024 21:44:50 +0000
Message-ID: <278357.patch.08734c0b41fc@nixpkgs.nixlore.dev>
In-Reply-To: <278357@nixpkgs.nixlore.dev>
References: <278357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278357/commits/08734c0b41fc55f8cac63a3e4a3bc44c4aa89b5d
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/mediathekview/default.nix            | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/video/mediathekview/default.nix b/pkgs/applications/video/mediathekview/default.nix
index 6db16f1aec06..5cff640c1d59 100644
--- a/pkgs/applications/video/mediathekview/default.nix
+++ b/pkgs/applications/video/mediathekview/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, makeWrapper, libglvnd, libnotify, jre, zip }:
+{ lib, stdenv, fetchurl, makeWrapper, libglvnd, libnotify, jre, copyDesktopItems, makeDesktopItem, zip }:
 
 stdenv.mkDerivation rec {
   version = "14.0.0";
@@ -9,7 +9,7 @@ stdenv.mkDerivation rec {
   };
 
 
-  nativeBuildInputs = [ makeWrapper zip ];
+  nativeBuildInputs = [ copyDesktopItems makeWrapper zip ];
 
   installPhase =
   let
@@ -18,9 +18,10 @@ stdenv.mkDerivation rec {
   ''
     runHook preInstall
 
-    mkdir -p $out/{bin,lib}
+    mkdir -p $out/{bin,lib} $out/share/pixmaps
 
     install -m644 MediathekView.jar $out/lib
+    install -m644 MediathekView.svg $out/share/pixmaps
 
     makeWrapper ${jre}/bin/java $out/bin/mediathek \
       --add-flags "-jar $out/lib/MediathekView.jar" \
@@ -37,6 +38,17 @@ stdenv.mkDerivation rec {
     runHook postInstall
   '';
 
+  desktopItems = makeDesktopItem {
+    name = "MediathekView";
+    exec = "mediathek";
+    icon = "MediathekView";
+    desktopName = "MediathekView";
+    comment = "Offers access to the Mediathek of different tv stations (ARD, ZDF, Arte, etc.)";
+    type = "Application";
+    categories = [ "Video" "AudioVideo" ];
+    startupNotify = true;
+  };
+
   meta = with lib; {
     description = "Offers access to the Mediathek of different tv stations (ARD, ZDF, Arte, etc.)";
     homepage = "https://mediathekview.de/";
