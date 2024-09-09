From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mako: format using nixfmt
Date: Mon, 09 Sep 2024 22:00:48 +0000
Message-ID: <340872.patch.df4c70151ef7@nixpkgs.nixlore.dev>
In-Reply-To: <340872@nixpkgs.nixlore.dev>
References: <340872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340872/commits/df4c70151ef7478a8fde9a3a3c9434e99cc5ec63
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mako/package.nix | 66 ++++++++++++++++++++++----------
 1 file changed, 45 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/ma/mako/package.nix b/pkgs/by-name/ma/mako/package.nix
index a7c410be4dc2..3ff46c8b477b 100644
--- a/pkgs/by-name/ma/mako/package.nix
+++ b/pkgs/by-name/ma/mako/package.nix
@@ -1,20 +1,21 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, meson
-, ninja
-, pkg-config
-, scdoc
-, systemd
-, pango
-, cairo
-, gdk-pixbuf
-, jq
-, bash
-, wayland
-, wayland-scanner
-, wayland-protocols
-, wrapGAppsHook3
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  pkg-config,
+  scdoc,
+  systemd,
+  pango,
+  cairo,
+  gdk-pixbuf,
+  jq,
+  bash,
+  wayland,
+  wayland-scanner,
+  wayland-protocols,
+  wrapGAppsHook3,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -30,8 +31,22 @@ stdenv.mkDerivation (finalAttrs: {
 
   strictDeps = true;
   depsBuildBuild = [ pkg-config ];
-  nativeBuildInputs = [ meson ninja pkg-config scdoc wayland-protocols wrapGAppsHook3 wayland-scanner ];
-  buildInputs = [ systemd pango cairo gdk-pixbuf wayland ];
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    scdoc
+    wayland-protocols
+    wrapGAppsHook3
+    wayland-scanner
+  ];
+  buildInputs = [
+    systemd
+    pango
+    cairo
+    gdk-pixbuf
+    wayland
+  ];
 
   mesonFlags = [
     "-Dzsh-completions=true"
@@ -40,7 +55,13 @@ stdenv.mkDerivation (finalAttrs: {
 
   preFixup = ''
     gappsWrapperArgs+=(
-      --prefix PATH : "${lib.makeBinPath [ systemd /* for busctl */ jq bash ]}"
+      --prefix PATH : "${
+        lib.makeBinPath [
+          systemd # for busctl
+          jq
+          bash
+        ]
+      }"
     )
   '';
 
@@ -55,7 +76,10 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Lightweight Wayland notification daemon";
     homepage = "https://wayland.emersion.fr/mako/";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ dywedir synthetica ];
+    maintainers = with lib.maintainers; [
+      dywedir
+      synthetica
+    ];
     platforms = lib.platforms.linux;
     mainProgram = "mako";
   };
