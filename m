From: "Matteo Pacini" <matteo@codecraft.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] augustus: format with nixfmt-rfc-style
Date: Thu, 18 Jul 2024 23:25:49 +0000
Message-ID: <328285.patch.8255a9eff1dd@nixpkgs.nixlore.dev>
In-Reply-To: <328285@nixpkgs.nixlore.dev>
References: <328285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328285/commits/8255a9eff1dd0967d539f1e27e3030084688f35a
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/augustus/default.nix | 40 +++++++++++++++++++++++----------
 1 file changed, 28 insertions(+), 12 deletions(-)

diff --git a/pkgs/games/augustus/default.nix b/pkgs/games/augustus/default.nix
index bf141b819361..bf360d2dcb94 100644
--- a/pkgs/games/augustus/default.nix
+++ b/pkgs/games/augustus/default.nix
@@ -1,4 +1,15 @@
-{ lib, stdenv, fetchFromGitHub, cmake, SDL2, SDL2_mixer, libpng, darwin, libicns, imagemagick }:
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  SDL2,
+  SDL2_mixer,
+  libpng,
+  darwin,
+  libicns,
+  imagemagick,
+}:
 
 stdenv.mkDerivation rec {
   pname = "augustus";
@@ -13,17 +24,19 @@ stdenv.mkDerivation rec {
 
   patches = [ ./darwin-fixes.patch ];
 
-  nativeBuildInputs = [ 
-    cmake 
-  ] ++ lib.optionals stdenv.isDarwin [
-    darwin.sigtool
-    libicns
-    imagemagick
-  ];
+  nativeBuildInputs =
+    [ cmake ]
+    ++ lib.optionals stdenv.isDarwin [
+      darwin.sigtool
+      libicns
+      imagemagick
+    ];
 
-  buildInputs = [ SDL2 SDL2_mixer libpng ] ++ lib.optionals stdenv.isDarwin [
-    darwin.apple_sdk.frameworks.Cocoa
-  ];
+  buildInputs = [
+    SDL2
+    SDL2_mixer
+    libpng
+  ] ++ lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.Cocoa ];
 
   installPhase = lib.optionalString stdenv.isDarwin ''
     runHook preInstall
@@ -38,6 +51,9 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/Keriew/augustus";
     license = licenses.agpl3Only;
     platforms = platforms.unix;
-    maintainers = with maintainers; [ Thra11 matteopacini ];
+    maintainers = with maintainers; [
+      Thra11
+      matteopacini
+    ];
   };
 }
