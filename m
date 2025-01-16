From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] osu-lazer-bin: stdenv -> stdenvNoCC
Date: Thu, 16 Jan 2025 19:08:14 +0000
Message-ID: <374362.patch.dd3a7d5b7f4f@nixpkgs.nixlore.dev>
In-Reply-To: <374362@nixpkgs.nixlore.dev>
References: <374362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374362/commits/dd3a7d5b7f4fb487526762cb424b3d18eb8a4de1
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 150649021084ed47be636028761b51a77e4d4a20)
---
 pkgs/by-name/os/osu-lazer-bin/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/os/osu-lazer-bin/package.nix b/pkgs/by-name/os/osu-lazer-bin/package.nix
index 3489cc28126f..bd7ac6385e8d 100644
--- a/pkgs/by-name/os/osu-lazer-bin/package.nix
+++ b/pkgs/by-name/os/osu-lazer-bin/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  stdenv,
+  stdenvNoCC,
   fetchurl,
   fetchzip,
   appimageTools,
@@ -28,7 +28,7 @@ let
         hash = "sha256-2H2SPcUm/H/0D9BqBiTFvaCwd0c14/r+oWhyeZdNpoU=";
       };
     }
-    .${stdenv.system} or (throw "osu-lazer-bin: ${stdenv.system} is unsupported.");
+    .${stdenvNoCC.system} or (throw "osu-lazer-bin: ${stdenvNoCC.system} is unsupported.");
 
   meta = {
     description = "Rhythm is just a *click* away (AppImage version for score submission and multiplayer, and binary distribution for Darwin systems)";
@@ -54,8 +54,8 @@ let
 
   passthru.updateScript = ./update.sh;
 in
-if stdenv.hostPlatform.isDarwin then
-  stdenv.mkDerivation {
+if stdenvNoCC.isDarwin then
+  stdenvNoCC.mkDerivation {
     inherit
       pname
       version
