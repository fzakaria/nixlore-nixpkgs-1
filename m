From: "huantian" <davidtianli@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] tauon: format with nixfmt
Date: Wed, 21 Aug 2024 19:40:43 +0000
Message-ID: <336391.patch.deb2f07f2290@nixpkgs.nixlore.dev>
In-Reply-To: <336391@nixpkgs.nixlore.dev>
References: <336391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336391/commits/deb2f07f229052312a4445f2f96a4b6731312bfe
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/tauon/default.nix | 98 ++++++++++++-----------
 1 file changed, 51 insertions(+), 47 deletions(-)

diff --git a/pkgs/applications/audio/tauon/default.nix b/pkgs/applications/audio/tauon/default.nix
index da77d6aeb5de..4f407cda357d 100644
--- a/pkgs/applications/audio/tauon/default.nix
+++ b/pkgs/applications/audio/tauon/default.nix
@@ -1,28 +1,29 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, pkg-config
-, python3Packages
-, ffmpeg
-, flac
-, libjxl
-, librsvg
-, game-music-emu
-, gobject-introspection
-, gtk3
-, kissfft
-, libappindicator
-, libnotify
-, libsamplerate
-, libvorbis
-, miniaudio
-, mpg123
-, libopenmpt
-, opusfile
-, wavpack
-, pango
-, pulseaudio
-, withDiscordRPC ? false
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  python3Packages,
+  ffmpeg,
+  flac,
+  libjxl,
+  librsvg,
+  game-music-emu,
+  gobject-introspection,
+  gtk3,
+  kissfft,
+  libappindicator,
+  libnotify,
+  libsamplerate,
+  libvorbis,
+  miniaudio,
+  mpg123,
+  libopenmpt,
+  opusfile,
+  wavpack,
+  pango,
+  pulseaudio,
+  withDiscordRPC ? false,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -90,31 +91,34 @@ stdenv.mkDerivation (finalAttrs: {
     wavpack
   ];
 
-  pythonPath = with python3Packages; [
-    beautifulsoup4
-    gst-python
-    dbus-python
-    isounidecode
-    libjxl
-    musicbrainzngs
-    mutagen
-    natsort
-    pillow
-    plexapi
-    pycairo
-    pychromecast
-    pylast
-    pygobject3
-    pylyrics
-    pysdl2
-    requests
-    send2trash
-    setproctitle
-  ] ++ lib.optional withDiscordRPC pypresence
+  pythonPath =
+    with python3Packages;
+    [
+      beautifulsoup4
+      gst-python
+      dbus-python
+      isounidecode
+      libjxl
+      musicbrainzngs
+      mutagen
+      natsort
+      pillow
+      plexapi
+      pycairo
+      pychromecast
+      pylast
+      pygobject3
+      pylyrics
+      pysdl2
+      requests
+      send2trash
+      setproctitle
+    ]
+    ++ lib.optional withDiscordRPC pypresence
     ++ lib.optional stdenv.isLinux pulsectl;
 
   makeWrapperArgs = [
-    "--prefix PATH : ${lib.makeBinPath [ffmpeg]}"
+    "--prefix PATH : ${lib.makeBinPath [ ffmpeg ]}"
     "--prefix LD_LIBRARY_PATH : ${pulseaudio}/lib"
     "--prefix PYTHONPATH : $out/share/tauon"
     "--set GI_TYPELIB_PATH $GI_TYPELIB_PATH"
