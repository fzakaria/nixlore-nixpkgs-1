From: "Nadia Holmquist Pedersen" <nadia@nhp.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] space-cadet-pinball: format with nixfmt-rfc-style
Date: Fri, 08 Nov 2024 18:17:11 +0000
Message-ID: <354555.patch.3246cfb7bf3f@nixpkgs.nixlore.dev>
In-Reply-To: <354555@nixpkgs.nixlore.dev>
References: <354555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354555/commits/3246cfb7bf3f9b6c48f40855ae8e79a90eae8a56
X-GitHub-Login: nadiaholmquist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/space-cadet-pinball/default.nix | 40 +++++++++++++++-------
 1 file changed, 28 insertions(+), 12 deletions(-)

diff --git a/pkgs/games/space-cadet-pinball/default.nix b/pkgs/games/space-cadet-pinball/default.nix
index 0f3009e4abe5..05102ed75ab2 100644
--- a/pkgs/games/space-cadet-pinball/default.nix
+++ b/pkgs/games/space-cadet-pinball/default.nix
@@ -1,16 +1,26 @@
-{ lib, stdenv, fetchFromGitHub, fetchzip
-, cmake, SDL2, SDL2_mixer, Cocoa
-, unrar-wrapper, makeWrapper
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchzip,
+  cmake,
+  SDL2,
+  SDL2_mixer,
+  Cocoa,
+  unrar-wrapper,
+  makeWrapper,
 }:
 
 let
-  assets = (fetchzip {
-    url = "https://archive.org/download/SpaceCadet_Plus95/Space_Cadet.rar";
-    sha256 = "sha256-fC+zsR8BY6vXpUkVd6i1jF0IZZxVKVvNi6VWCKT+pA4=";
-    stripRoot = false;
-  }).overrideAttrs (old: {
-    nativeBuildInputs = old.nativeBuildInputs ++ [ unrar-wrapper ];
-  });
+  assets =
+    (fetchzip {
+      url = "https://archive.org/download/SpaceCadet_Plus95/Space_Cadet.rar";
+      sha256 = "sha256-fC+zsR8BY6vXpUkVd6i1jF0IZZxVKVvNi6VWCKT+pA4=";
+      stripRoot = false;
+    }).overrideAttrs
+      (old: {
+        nativeBuildInputs = old.nativeBuildInputs ++ [ unrar-wrapper ];
+      });
 in
 stdenv.mkDerivation rec {
   pname = "SpaceCadetPinball";
@@ -23,7 +33,10 @@ stdenv.mkDerivation rec {
     hash = "sha256-W2P7Txv3RtmKhQ5c0+b4ghf+OMsN+ydUZt+6tB+LClM=";
   };
 
-  nativeBuildInputs = [ cmake makeWrapper ];
+  nativeBuildInputs = [
+    cmake
+    makeWrapper
+  ];
   buildInputs = [
     SDL2
     SDL2_mixer
@@ -52,7 +65,10 @@ stdenv.mkDerivation rec {
     description = "Reverse engineering of 3D Pinball for Windows – Space Cadet, a game bundled with Windows";
     homepage = "https://github.com/k4zmu2a/SpaceCadetPinball";
     # The assets are unfree while the code is labeled as MIT
-    license = with licenses; [ unfree mit ];
+    license = with licenses; [
+      unfree
+      mit
+    ];
     maintainers = [ maintainers.hqurve ];
     platforms = platforms.all;
     mainProgram = "SpaceCadetPinball";
