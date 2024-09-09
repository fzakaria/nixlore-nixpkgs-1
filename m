From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] xine-lib: nixfmt-rfc-style
Date: Mon, 09 Sep 2024 16:37:22 +0000
Message-ID: <340813.patch.8cd10b74ee99@nixpkgs.nixlore.dev>
In-Reply-To: <340813@nixpkgs.nixlore.dev>
References: <340813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340813/commits/8cd10b74ee99008036c0cf54ea9cc39a7e12faba
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xi/xine-lib/package.nix | 81 +++++++++++++++-------------
 1 file changed, 45 insertions(+), 36 deletions(-)

diff --git a/pkgs/by-name/xi/xine-lib/package.nix b/pkgs/by-name/xi/xine-lib/package.nix
index 64a2b003892d..f0e26e4fe020 100644
--- a/pkgs/by-name/xi/xine-lib/package.nix
+++ b/pkgs/by-name/xi/xine-lib/package.nix
@@ -1,32 +1,33 @@
-{ lib
-, stdenv
-, fetchhg
-, aalib
-, alsa-lib
-, autoreconfHook
-, ffmpeg
-, flac
-, libGL
-, libGLU
-, libX11
-, libXext
-, libXinerama
-, libXv
-, libcaca
-, libcdio
-, libmng
-, libmpcdec
-, libpulseaudio
-, libtheora
-, libv4l
-, libvorbis
-, libxcb
-, ncurses
-, perl
-, pkg-config
-, speex
-, vcdimager
-, zlib
+{
+  lib,
+  aalib,
+  alsa-lib,
+  autoreconfHook,
+  fetchhg,
+  ffmpeg,
+  flac,
+  libGL,
+  libGLU,
+  libX11,
+  libXext,
+  libXinerama,
+  libXv,
+  libcaca,
+  libcdio,
+  libmng,
+  libmpcdec,
+  libpulseaudio,
+  libtheora,
+  libv4l,
+  libvorbis,
+  libxcb,
+  ncurses,
+  perl,
+  pkg-config,
+  speex,
+  stdenv,
+  vcdimager,
+  zlib,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -39,7 +40,11 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-O5lIYmNC2TpoY4QbPMsDWxNOoxdw61967Q4QG9d/+Bg=";
   };
 
-  outputs = [ "out" "dev" "man" ];
+  outputs = [
+    "out"
+    "dev"
+    "man"
+  ];
 
   nativeBuildInputs = [
     autoreconfHook
@@ -55,8 +60,12 @@ stdenv.mkDerivation (finalAttrs: {
     libGL
     libGLU
     libX11
+    libX11
+    libXext
     libXext
     libXinerama
+    libXinerama
+    libXv
     libXv
     libcaca
     libcdio
@@ -67,16 +76,12 @@ stdenv.mkDerivation (finalAttrs: {
     libv4l
     libvorbis
     libxcb
+    libxcb
     ncurses
     perl
     speex
     vcdimager
     zlib
-    libX11
-    libXext
-    libXinerama
-    libXv
-    libxcb
   ];
 
   env.NIX_LDFLAGS = "-lxcb-shm";
@@ -88,7 +93,11 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     homepage = "https://xine.sourceforge.net/";
     description = "High-performance, portable and reusable multimedia playback engine";
-    license = with lib.licenses; [ gpl2Plus lgpl2Plus ];
+    license = with lib.licenses; [
+      gpl2Plus
+      lgpl2Plus
+    ];
+    # No useful mainProgram
     maintainers = with lib.maintainers; [ AndersonTorres ];
     platforms = lib.platforms.linux;
   };
