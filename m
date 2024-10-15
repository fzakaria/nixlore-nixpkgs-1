From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] fceux: fix missing dependencies
Date: Tue, 15 Oct 2024 01:16:29 +0000
Message-ID: <348653.patch.d9de98d7e9fd@nixpkgs.nixlore.dev>
In-Reply-To: <348653@nixpkgs.nixlore.dev>
References: <348653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348653/commits/d9de98d7e9fd8e189c67cfea415ecdde32fb7322
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

strictDeps to the rescue!
---
 pkgs/by-name/fc/fceux/package.nix | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fc/fceux/package.nix b/pkgs/by-name/fc/fceux/package.nix
index 1897e9380497..b4263fb52f26 100644
--- a/pkgs/by-name/fc/fceux/package.nix
+++ b/pkgs/by-name/fc/fceux/package.nix
@@ -3,7 +3,11 @@
   SDL2,
   cmake,
   fetchFromGitHub,
-  lua,
+  ffmpeg,
+  libX11,
+  libXdmcp,
+  libxcb,
+  lua5_1,
   minizip,
   pkg-config,
   qt5,
@@ -12,7 +16,7 @@
 }:
 
 let
-  inherit (qt5) wrapQtAppsHook;
+  inherit (qt5) qttools wrapQtAppsHook;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "fceux";
@@ -33,11 +37,18 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     SDL2
-    lua
+    ffmpeg
+    libX11
+    libXdmcp
+    libxcb
+    lua5_1
     minizip
+    qttools
     x264
   ];
 
+  strictDeps = true;
+
   meta = {
     homepage = "http://www.fceux.com/";
     description = "Nintendo Entertainment System (NES) Emulator";
