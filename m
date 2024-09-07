From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] lavalauncher: nixfmt-rfc-style
Date: Sat, 07 Sep 2024 02:44:28 +0000
Message-ID: <340239.patch.92d355610cf8@nixpkgs.nixlore.dev>
In-Reply-To: <340239@nixpkgs.nixlore.dev>
References: <340239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340239/commits/92d355610cf8121962a70a57cf7aa5eec90866d9
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- get rid of `with lib`
---
 pkgs/by-name/la/lavalauncher/package.nix | 45 ++++++++++++++----------
 1 file changed, 27 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/la/lavalauncher/package.nix b/pkgs/by-name/la/lavalauncher/package.nix
index 77ad5e5901a9..4c9ea7336ac9 100644
--- a/pkgs/by-name/la/lavalauncher/package.nix
+++ b/pkgs/by-name/la/lavalauncher/package.nix
@@ -1,16 +1,17 @@
-{ lib
-, stdenv
-, fetchgit
-, meson
-, ninja
-, pkg-config
-, scdoc
-, wayland-scanner
-, cairo
-, librsvg
-, libxkbcommon
-, wayland
-, wayland-protocols
+{
+  lib,
+  cairo,
+  fetchgit,
+  librsvg,
+  libxkbcommon,
+  meson,
+  ninja,
+  pkg-config,
+  scdoc,
+  stdenv,
+  wayland,
+  wayland-protocols,
+  wayland-scanner,
 }:
 
 stdenv.mkDerivation rec {
@@ -24,7 +25,15 @@ stdenv.mkDerivation rec {
   };
 
   depsBuildBuild = [ pkg-config ];
-  nativeBuildInputs = [ meson ninja pkg-config scdoc wayland-scanner ];
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    scdoc
+    wayland-scanner
+  ];
+
   buildInputs = [
     cairo
     librsvg
@@ -33,7 +42,7 @@ stdenv.mkDerivation rec {
     wayland-protocols
   ];
 
-  meta = with lib; {
+  meta = {
     homepage = "https://git.sr.ht/~leon_plickat/lavalauncher";
     description = "Simple launcher panel for Wayland desktops";
     longDescription = ''
@@ -52,9 +61,9 @@ stdenv.mkDerivation rec {
       The Wayland compositor must implement the Layer-Shell and XDG-Output for
       LavaLauncher to work.
     '';
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ AndersonTorres ];
-    platforms = with platforms; unix;
+    license = lib.licenses.gpl3Plus;
     mainProgram = "lavalauncher";
+    maintainers = with lib.maintainers; [ AndersonTorres ];
+    inherit (wayland.meta) platforms;
   };
 }
