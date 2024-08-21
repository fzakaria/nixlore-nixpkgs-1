From: "huantian" <davidtianli@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] tauon: remove unused depedencies and fix runtime dependency
Date: Wed, 21 Aug 2024 19:40:46 +0000
Message-ID: <336391.patch.b24f9173e6b7@nixpkgs.nixlore.dev>
In-Reply-To: <336391@nixpkgs.nixlore.dev>
References: <336391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336391/commits/b24f9173e6b78a9a65704e049e6eefe47fa90fa2
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

game-music-emu needs to be in LD_LIBRARY_PATH for the app to find it.
gst-python and pylyrics are no longer used.
tauon does have optional support for libjxl, but it's via the python
library pyjxl and not directly with the C library.
---
 pkgs/applications/audio/tauon/default.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/audio/tauon/default.nix b/pkgs/applications/audio/tauon/default.nix
index 9a5f5b9e6cce..660348fcf84d 100644
--- a/pkgs/applications/audio/tauon/default.nix
+++ b/pkgs/applications/audio/tauon/default.nix
@@ -6,7 +6,6 @@
   python3Packages,
   ffmpeg,
   flac,
-  libjxl,
   librsvg,
   game-music-emu,
   gobject-introspection,
@@ -92,10 +91,9 @@ stdenv.mkDerivation (finalAttrs: {
     with python3Packages;
     [
       beautifulsoup4
-      gst-python
       dbus-python
       isounidecode
-      libjxl
+      jxlpy
       musicbrainzngs
       mutagen
       natsort
@@ -105,7 +103,6 @@ stdenv.mkDerivation (finalAttrs: {
       pychromecast
       pylast
       pygobject3
-      pylyrics
       pysdl2
       requests
       send2trash
@@ -116,7 +113,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   makeWrapperArgs = [
     "--prefix PATH : ${lib.makeBinPath [ ffmpeg ]}"
-    "--prefix LD_LIBRARY_PATH : ${pulseaudio}/lib"
+    "--prefix LD_LIBRARY_PATH : ${
+      lib.makeLibraryPath [
+        game-music-emu
+        pulseaudio
+      ]
+    }"
     "--prefix PYTHONPATH : $out/share/tauon"
     "--set GI_TYPELIB_PATH $GI_TYPELIB_PATH"
   ];
