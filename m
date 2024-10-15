From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] fceux: nixfmt-rfc-style
Date: Tue, 15 Oct 2024 01:16:27 +0000
Message-ID: <348653.patch.3edaf1f09b53@nixpkgs.nixlore.dev>
In-Reply-To: <348653@nixpkgs.nixlore.dev>
References: <348653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348653/commits/3edaf1f09b53d59572061b156bcd0a574933cbdd
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/fceux/default.nix | 28 +++++++++++--------
 1 file changed, 16 insertions(+), 12 deletions(-)

diff --git a/pkgs/applications/emulators/fceux/default.nix b/pkgs/applications/emulators/fceux/default.nix
index 10ed884b79a6..1897e9380497 100644
--- a/pkgs/applications/emulators/fceux/default.nix
+++ b/pkgs/applications/emulators/fceux/default.nix
@@ -1,13 +1,14 @@
-{ lib
-, SDL2
-, cmake
-, fetchFromGitHub
-, lua
-, minizip
-, pkg-config
-, qt5
-, stdenv
-, x264
+{
+  lib,
+  SDL2,
+  cmake,
+  fetchFromGitHub,
+  lua,
+  minizip,
+  pkg-config,
+  qt5,
+  stdenv,
+  x264,
 }:
 
 let
@@ -40,10 +41,13 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     homepage = "http://www.fceux.com/";
     description = "Nintendo Entertainment System (NES) Emulator";
-    mainProgram = "fceux";
     changelog = "https://github.com/TASEmulators/blob/fceux/${finalAttrs.src.rev}/changelog.txt";
     license = with lib.licenses; [ gpl2Plus ];
-    maintainers = with lib.maintainers; [ AndersonTorres sbruder ];
+    mainProgram = "fceux";
+    maintainers = with lib.maintainers; [
+      AndersonTorres
+      sbruder
+    ];
     platforms = lib.platforms.linux;
   };
 })
