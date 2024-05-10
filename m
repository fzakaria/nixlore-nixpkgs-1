From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] dosbox-staging: use .desktop from source, add missing deps
Date: Fri, 10 May 2024 19:46:44 +0000
Message-ID: <310664.patch.1a0c12d45e43@nixpkgs.nixlore.dev>
In-Reply-To: <310664@nixpkgs.nixlore.dev>
References: <310664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310664/commits/1a0c12d45e430c48b9c7038da373e265650ece6e
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

add zlib-ng dependency
---
 pkgs/by-name/do/dosbox-staging/package.nix | 22 +++++-----------------
 1 file changed, 5 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/do/dosbox-staging/package.nix b/pkgs/by-name/do/dosbox-staging/package.nix
index 2214dca493ea..1241385322b8 100644
--- a/pkgs/by-name/do/dosbox-staging/package.nix
+++ b/pkgs/by-name/do/dosbox-staging/package.nix
@@ -6,7 +6,6 @@
   SDL2_image,
   SDL2_net,
   alsa-lib,
-  copyDesktopItems,
   darwin,
   fluidsynth,
   glib,
@@ -18,10 +17,10 @@
   libmt32emu,
   libogg,
   libpng,
+  zlib-ng,
   libpulseaudio,
   libslirp,
   libsndfile,
-  makeDesktopItem,
   makeWrapper,
   meson,
   ninja,
@@ -43,7 +42,6 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   nativeBuildInputs = [
-    copyDesktopItems
     gtest
     makeWrapper
     meson
@@ -62,6 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
       libmt32emu
       libogg
       libpng
+      zlib-ng
       libpulseaudio
       libslirp
       libsndfile
@@ -81,20 +80,9 @@ stdenv.mkDerivation (finalAttrs: {
       ]
     );
 
-  desktopItems = [
-    (makeDesktopItem {
-      name = "dosbox-staging";
-      exec = "dosbox-staging";
-      icon = "dosbox-staging";
-      comment = "x86 dos emulator enhanced";
-      desktopName = "DosBox-Staging";
-      genericName = "DOS emulator";
-      categories = [
-        "Emulator"
-        "Game"
-      ];
-    })
-  ];
+  postInstall = ''
+    install -Dm644 $src/contrib/linux/dosbox-staging.desktop $out/share/applications/
+  '';
 
   postFixup = ''
     # Rename binary, add a wrapper, and copy manual to avoid conflict with
