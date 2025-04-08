From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] drawpile: switch to qt6
Date: Tue, 08 Apr 2025 15:56:40 +0000
Message-ID: <397158.patch.7a0958241a84@nixpkgs.nixlore.dev>
In-Reply-To: <397158@nixpkgs.nixlore.dev>
References: <397158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397158/commits/7a0958241a846a3c928aa67bbc5f3171b17175fc
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #396876
---
 .../graphics/drawpile/default.nix             | 28 +++++++++----------
 pkgs/top-level/all-packages.nix               |  2 +-
 2 files changed, 15 insertions(+), 15 deletions(-)

diff --git a/pkgs/applications/graphics/drawpile/default.nix b/pkgs/applications/graphics/drawpile/default.nix
index 82362ee6d90c..14674d048d71 100644
--- a/pkgs/applications/graphics/drawpile/default.nix
+++ b/pkgs/applications/graphics/drawpile/default.nix
@@ -1,7 +1,6 @@
 {
   stdenv,
   lib,
-  mkDerivation,
   fetchFromGitHub,
   cargo,
   extra-cmake-modules,
@@ -9,21 +8,16 @@
   rustPlatform,
 
   # common deps
-  karchive,
-  qtwebsockets,
+  libzip,
+  qt6Packages,
 
   # client deps
-  qtbase,
-  qtkeychain,
-  qtmultimedia,
-  qtsvg,
-  qttools,
+  ffmpeg,
   libsecret,
   libwebp,
 
   # optional client deps
   giflib,
-  kdnssd,
   libvpx,
   miniupnpc,
 
@@ -45,17 +39,17 @@ assert lib.assertMsg (
 ) "You must specify at least one of buildClient, buildServer, or buildExtraTools.";
 
 let
-  clientDeps = [
+  clientDeps = with qt6Packages; [
     qtbase
     qtkeychain
     qtmultimedia
     qtsvg
     qttools
+    ffmpeg
     libsecret
     libwebp
     # optional:
     giflib # gif animation export support
-    kdnssd # local server discovery with Zeroconf
     libvpx # WebM video export
     miniupnpc # automatic port forwarding
   ];
@@ -67,7 +61,7 @@ let
   ] ++ lib.optional withSystemd systemd;
 
 in
-mkDerivation rec {
+stdenv.mkDerivation rec {
   pname = "drawpile";
   version = "2.2.2";
 
@@ -88,12 +82,18 @@ mkDerivation rec {
     extra-cmake-modules
     rustc
     rustPlatform.cargoSetupHook
+    (
+      if buildClient || buildServerGui then
+        qt6Packages.wrapQtAppsHook
+      else
+        qt6Packages.wrapQtAppsNoGuiHook
+    )
   ];
 
   buildInputs =
     [
-      karchive
-      qtwebsockets
+      libzip
+      qt6Packages.qtwebsockets
     ]
     ++ lib.optionals buildClient clientDeps
     ++ lib.optionals buildServer serverDeps;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f113b9da842e..ce794ef78a7a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14131,7 +14131,7 @@ with pkgs;
   };
   drawio-headless = callPackage ../applications/graphics/drawio/headless.nix { };
 
-  drawpile = libsForQt5.callPackage ../applications/graphics/drawpile { };
+  drawpile = callPackage ../applications/graphics/drawpile { };
   drawpile-server-headless = libsForQt5.callPackage ../applications/graphics/drawpile {
     buildClient = false;
     buildServerGui = false;
