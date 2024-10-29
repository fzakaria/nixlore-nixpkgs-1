From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] starsector: format with nixfmt-rfc-style
Date: Tue, 29 Oct 2024 22:09:34 +0000
Message-ID: <352214.patch.7e040fc8ab17@nixpkgs.nixlore.dev>
In-Reply-To: <352214@nixpkgs.nixlore.dev>
References: <352214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352214/commits/7e040fc8ab17c0f5dbf1f736e5aeedf3514ec025
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 pkgs/by-name/st/starsector/package.nix | 46 +++++++++++++++++---------
 1 file changed, 31 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/st/starsector/package.nix b/pkgs/by-name/st/starsector/package.nix
index 05be69b41ffc..ba356ea81c41 100644
--- a/pkgs/by-name/st/starsector/package.nix
+++ b/pkgs/by-name/st/starsector/package.nix
@@ -1,14 +1,15 @@
-{ lib
-, fetchzip
-, libGL
-, makeWrapper
-, openal
-, openjdk8
-, stdenv
-, xorg
-, copyDesktopItems
-, makeDesktopItem
-, writeScript
+{
+  lib,
+  fetchzip,
+  libGL,
+  makeWrapper,
+  openal,
+  openjdk8,
+  stdenv,
+  xorg,
+  copyDesktopItems,
+  makeDesktopItem,
+  writeScript,
 }:
 
 let
@@ -24,8 +25,15 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-KT4n0kBocaljD6dTbpr6xcwy6rBBZTFjov9m+jizDW4=";
   };
 
-  nativeBuildInputs = [ copyDesktopItems makeWrapper ];
-  buildInputs = [ xorg.libXxf86vm openal libGL ];
+  nativeBuildInputs = [
+    copyDesktopItems
+    makeWrapper
+  ];
+  buildInputs = [
+    xorg.libXxf86vm
+    openal
+    libGL
+  ];
 
   dontBuild = true;
 
@@ -55,7 +63,12 @@ stdenv.mkDerivation rec {
       $out/share/icons/hicolor/64x64/apps/starsector.png
 
     wrapProgram $out/share/starsector/starsector.sh \
-      --prefix PATH : ${lib.makeBinPath [ openjdk xorg.xrandr ]} \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          openjdk
+          xorg.xrandr
+        ]
+      } \
       --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath buildInputs} \
       --run 'mkdir -p ''${XDG_DATA_HOME:-~/.local/share}/starsector' \
       --chdir "$out/share/starsector"
@@ -92,6 +105,9 @@ stdenv.mkDerivation rec {
     homepage = "https://fractalsoftworks.com";
     sourceProvenance = with sourceTypes; [ binaryBytecode ];
     license = licenses.unfree;
-    maintainers = with maintainers; [ bbigras rafaelrc ];
+    maintainers = with maintainers; [
+      bbigras
+      rafaelrc
+    ];
   };
 }
