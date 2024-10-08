From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] niri: cleanup dependencies
Date: Tue, 08 Oct 2024 05:40:36 +0000
Message-ID: <347232.patch.d9aecbc3e0dc@nixpkgs.nixlore.dev>
In-Reply-To: <347232@nixpkgs.nixlore.dev>
References: <347232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347232/commits/d9aecbc3e0dca3d3ce34161473469d24c56f9660
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some of these were not required, not explicitly listed, or shouldn't
always be added to the rpath
---
 pkgs/by-name/ni/niri/package.nix | 40 +++++++++++++++-----------------
 1 file changed, 19 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/ni/niri/package.nix b/pkgs/by-name/ni/niri/package.nix
index d5bcb5ef987b..ea3c2ed972ba 100644
--- a/pkgs/by-name/ni/niri/package.nix
+++ b/pkgs/by-name/ni/niri/package.nix
@@ -1,23 +1,22 @@
 {
   lib,
-  rustPlatform,
+  autoPatchelfHook,
+  clang,
+  dbus,
   fetchFromGitHub,
-  nix-update-script,
-  pkg-config,
   libdisplay-info,
+  libglvnd,
+  libinput,
   libxkbcommon,
+  mesa,
+  nix-update-script,
   pango,
   pipewire,
+  pkg-config,
+  rustPlatform,
   seatd,
-  stdenv,
-  wayland,
   systemd,
-  libinput,
-  mesa,
-  fontconfig,
-  libglvnd,
-  autoPatchelfHook,
-  clang,
+  wayland,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -39,30 +38,29 @@ rustPlatform.buildRustPackage rec {
     };
   };
 
+  strictDeps = true;
+
   nativeBuildInputs = [
-    pkg-config
-    rustPlatform.bindgenHook
     autoPatchelfHook
     clang
+    pkg-config
+    rustPlatform.bindgenHook
   ];
 
   buildInputs = [
-    wayland
-    systemd # For libudev
-    seatd # For libseat
+    dbus
     libdisplay-info
-    libxkbcommon
     libinput
+    libxkbcommon
     mesa # For libgbm
-    fontconfig
-    stdenv.cc.cc.lib
-    pipewire
     pango
+    pipewire
+    seatd
+    systemd # Also includes libudev
   ];
 
   runtimeDependencies = [
     wayland
-    mesa
     libglvnd # For libEGL
   ];
 
