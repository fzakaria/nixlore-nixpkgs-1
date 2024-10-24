From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] cava: format
Date: Thu, 24 Oct 2024 02:50:39 +0000
Message-ID: <350822.patch.6e03f1b2c298@nixpkgs.nixlore.dev>
In-Reply-To: <350822@nixpkgs.nixlore.dev>
References: <350822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350822/commits/6e03f1b2c29848198f2ec62117085fb7f1bac995
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/cava/default.nix | 65 +++++++++++++-----------
 1 file changed, 36 insertions(+), 29 deletions(-)

diff --git a/pkgs/applications/audio/cava/default.nix b/pkgs/applications/audio/cava/default.nix
index ed15a6df8808..71e51f103645 100644
--- a/pkgs/applications/audio/cava/default.nix
+++ b/pkgs/applications/audio/cava/default.nix
@@ -1,19 +1,20 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, autoreconfHook
-, autoconf-archive
-, alsa-lib
-, fftw
-, iniparser
-, libpulseaudio
-, pipewire
-, ncurses
-, pkgconf
-, SDL2
-, libGL
-, withSDL2 ? false
-, withPipewire ? true
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  autoconf-archive,
+  alsa-lib,
+  fftw,
+  iniparser,
+  libpulseaudio,
+  pipewire,
+  ncurses,
+  pkgconf,
+  SDL2,
+  libGL,
+  withSDL2 ? false,
+  withPipewire ? true,
 }:
 
 stdenv.mkDerivation rec {
@@ -27,18 +28,21 @@ stdenv.mkDerivation rec {
     hash = "sha256-y6RslsU/zmr0Ai/rnr73N3OtjuBcWa3JCwh9P5GkNss=";
   };
 
-  buildInputs = [
-    alsa-lib
-    fftw
-    libpulseaudio
-    ncurses
-    iniparser
-  ] ++ lib.optionals withSDL2 [
-    SDL2
-    libGL
-  ] ++ lib.optionals withPipewire [
-    pipewire
-  ];
+  buildInputs =
+    [
+      alsa-lib
+      fftw
+      libpulseaudio
+      ncurses
+      iniparser
+    ]
+    ++ lib.optionals withSDL2 [
+      SDL2
+      libGL
+    ]
+    ++ lib.optionals withPipewire [
+      pipewire
+    ];
 
   nativeBuildInputs = [
     autoreconfHook
@@ -54,7 +58,10 @@ stdenv.mkDerivation rec {
     description = "Console-based Audio Visualizer for Alsa";
     homepage = "https://github.com/karlstav/cava";
     license = licenses.mit;
-    maintainers = with maintainers; [ offline mirrexagon ];
+    maintainers = with maintainers; [
+      offline
+      mirrexagon
+    ];
     platforms = platforms.linux;
     mainProgram = "cava";
   };
