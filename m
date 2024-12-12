From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] simplescreenrecorder: 0.4.4-unstable-2024-08-13 -> 0.4.4-unstable-2025-01-25
Date: Thu, 12 Dec 2024 17:50:55 +0000
Message-ID: <364669.patch.b5ee2e52cc1d@nixpkgs.nixlore.dev>
In-Reply-To: <364669@nixpkgs.nixlore.dev>
References: <364669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364669/commits/b5ee2e52cc1d45b04be2aa409e3cc1787fd1fdfc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/simplescreenrecorder/default.nix         | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/video/simplescreenrecorder/default.nix b/pkgs/applications/video/simplescreenrecorder/default.nix
index 170fc7284321..e6e8314a21a9 100644
--- a/pkgs/applications/video/simplescreenrecorder/default.nix
+++ b/pkgs/applications/video/simplescreenrecorder/default.nix
@@ -1,7 +1,6 @@
 {
   lib,
   stdenv,
-  mkDerivation,
   fetchFromGitHub,
   alsa-lib,
   ffmpeg,
@@ -16,22 +15,24 @@
   pkg-config,
   libpulseaudio,
   libv4l,
+  pipewire,
   qtbase,
   qttools,
+  wrapQtAppsHook,
   cmake,
   ninja,
   unstableGitUpdater,
 }:
 
-mkDerivation {
+stdenv.mkDerivation {
   pname = "simplescreenrecorder";
-  version = "0.4.4-unstable-2024-08-13";
+  version = "0.4.4-unstable-2025-01-25";
 
   src = fetchFromGitHub {
     owner = "MaartenBaert";
     repo = "ssr";
-    rev = "4e3ba13dd212fc4213fe0911f371bc7d34033b8d";
-    hash = "sha256-jBZkyrZOrUljWgO8U4SZOTCu3sOm83unQ7vyv+KkAuE=";
+    rev = "c50e83eea53f45eff503af58e6c86d0e928222f3";
+    hash = "sha256-pTgIooEOIYwOrSuXD0L5S7J7IsUIyzRuEX2ZziiIiAM=";
   };
 
   cmakeFlags = [
@@ -52,7 +53,9 @@ mkDerivation {
     pkg-config
     cmake
     ninja
+    wrapQtAppsHook
   ];
+
   buildInputs = [
     alsa-lib
     ffmpeg
@@ -65,6 +68,7 @@ mkDerivation {
     libGL
     libpulseaudio
     libv4l
+    pipewire
     qtbase
     qttools
     qtx11extras
