From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] cava: add darwin support
Date: Thu, 24 Oct 2024 02:50:40 +0000
Message-ID: <350822.patch.c52f659b7875@nixpkgs.nixlore.dev>
In-Reply-To: <350822@nixpkgs.nixlore.dev>
References: <350822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350822/commits/c52f659b78751e037c983e482985c72fd4ca0985
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/cava/default.nix | 22 +++++++++++++++-------
 1 file changed, 15 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/audio/cava/default.nix b/pkgs/applications/audio/cava/default.nix
index 71e51f103645..864db4fc62ac 100644
--- a/pkgs/applications/audio/cava/default.nix
+++ b/pkgs/applications/audio/cava/default.nix
@@ -7,14 +7,16 @@
   alsa-lib,
   fftw,
   iniparser,
+  libGL,
   libpulseaudio,
-  pipewire,
+  libtool,
   ncurses,
+  pipewire,
   pkgconf,
+  portaudio,
   SDL2,
-  libGL,
   withSDL2 ? false,
-  withPipewire ? true,
+  withPipewire ? stdenv.hostPlatform.isLinux,
 }:
 
 stdenv.mkDerivation rec {
@@ -30,15 +32,21 @@ stdenv.mkDerivation rec {
 
   buildInputs =
     [
-      alsa-lib
       fftw
+      iniparser
       libpulseaudio
+      libtool
       ncurses
-      iniparser
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      alsa-lib
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      portaudio
     ]
     ++ lib.optionals withSDL2 [
-      SDL2
       libGL
+      SDL2
     ]
     ++ lib.optionals withPipewire [
       pipewire
@@ -62,7 +70,7 @@ stdenv.mkDerivation rec {
       offline
       mirrexagon
     ];
-    platforms = platforms.linux;
+    platforms = platforms.unix;
     mainProgram = "cava";
   };
 }
