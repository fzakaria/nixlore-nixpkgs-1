From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] doomretro: rework
Date: Thu, 15 Aug 2024 02:20:45 +0000
Message-ID: <334752.patch.8a03e0357a49@nixpkgs.nixlore.dev>
In-Reply-To: <334752@nixpkgs.nixlore.dev>
References: <334752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334752/commits/8a03e0357a49d077664401d59e77e723041e1bcb
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- nixfmt-rfc-style
- delete meta.changelog
---
 pkgs/by-name/do/doomretro/package.nix | 28 +++++++++++++--------------
 1 file changed, 14 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/do/doomretro/package.nix b/pkgs/by-name/do/doomretro/package.nix
index f7295496f2cd..d4c0dcfc07fe 100644
--- a/pkgs/by-name/do/doomretro/package.nix
+++ b/pkgs/by-name/do/doomretro/package.nix
@@ -1,12 +1,13 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, cmake
-, pkg-config
-, SDL2
-, SDL2_image
-, SDL2_mixer
-, darwin
+{
+  lib,
+  SDL2,
+  SDL2_image,
+  SDL2_mixer,
+  cmake,
+  darwin,
+  fetchFromGitHub,
+  pkg-config,
+  stdenv,
 }:
 
 let
@@ -32,14 +33,13 @@ stdenv.mkDerivation (finalAttrs: {
     SDL2
     SDL2_image
     SDL2_mixer
-  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    Cocoa
-  ];
+  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ Cocoa ];
+
+  strictDeps = true;
 
   meta = {
     homepage = "https://www.doomretro.com/";
     description = "Classic, refined DOOM source port";
-    mainProgram = "doomretro";
     longDescription = ''
       DOOM Retro is the classic, refined DOOM source port for Windows PC. It
       represents how I like my DOOM to be today, in all its dark and gritty,
@@ -70,8 +70,8 @@ stdenv.mkDerivation (finalAttrs: {
       to no support is provided, DOOM Retro's source code may also be compiled
       and run under Linux and macOS.
     '';
-    changelog = "https://github.com/bradharding/doomretro/releases/tag/${finalAttrs.src.rev}";
     license = lib.licenses.gpl3Plus;
+    mainProgram = "doomretro";
     maintainers = with lib.maintainers; [ AndersonTorres ];
     platforms = lib.platforms.unix;
   };
