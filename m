From: "John Garcia" <jgarcia3788@yahoo.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 070/100] apx-gui: format with nixfmt
Date: Thu, 07 Nov 2024 12:24:28 +0000
Message-ID: <354218.patch.33d6717e7844@nixpkgs.nixlore.dev>
In-Reply-To: <354218@nixpkgs.nixlore.dev>
References: <354218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354218/commits/33d6717e7844725807aec5f55eb4aad520ec1271
X-GitHub-Login: yadokani389
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apx-gui/package.nix | 56 +++++++++++++++++------------
 1 file changed, 33 insertions(+), 23 deletions(-)

diff --git a/pkgs/by-name/ap/apx-gui/package.nix b/pkgs/by-name/ap/apx-gui/package.nix
index 7c877dfd687d..36494e074b14 100644
--- a/pkgs/by-name/ap/apx-gui/package.nix
+++ b/pkgs/by-name/ap/apx-gui/package.nix
@@ -1,18 +1,19 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, appstream-glib
-, desktop-file-utils
-, gobject-introspection
-, libadwaita
-, meson
-, ninja
-, pkg-config
-, python3
-, wrapGAppsHook4
-, apx
-, gnome-console
-, vte-gtk4
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  appstream-glib,
+  desktop-file-utils,
+  gobject-introspection,
+  libadwaita,
+  meson,
+  ninja,
+  pkg-config,
+  python3,
+  wrapGAppsHook4,
+  apx,
+  gnome-console,
+  vte-gtk4,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -20,9 +21,9 @@ stdenv.mkDerivation (finalAttrs: {
   version = "1.0.4";
 
   src = fetchFromGitHub {
-    owner  = "Vanilla-OS";
-    repo   = "apx-gui";
-    rev    = "v${finalAttrs.version}";
+    owner = "Vanilla-OS";
+    repo = "apx-gui";
+    rev = "v${finalAttrs.version}";
     hash = "sha256-nZMbVXeWEgfBsVgX2iESRzDgu0tjiqC1dTCaTlW0iWA=";
   };
 
@@ -35,7 +36,11 @@ stdenv.mkDerivation (finalAttrs: {
     meson
     ninja
     pkg-config
-    (python3.withPackages (ps: [ ps.pygobject3 ps.pyyaml ps.requests ]))
+    (python3.withPackages (ps: [
+      ps.pygobject3
+      ps.pyyaml
+      ps.requests
+    ]))
     wrapGAppsHook4
   ];
 
@@ -46,15 +51,20 @@ stdenv.mkDerivation (finalAttrs: {
 
   preFixup = ''
     gappsWrapperArgs+=(
-      --prefix PATH : "${lib.makeBinPath [ apx gnome-console ]}"
+      --prefix PATH : "${
+        lib.makeBinPath [
+          apx
+          gnome-console
+        ]
+      }"
     )
   '';
 
   meta = {
     description = "GUI frontend for Apx in GTK 4 and Libadwaita";
-    homepage    = "https://github.com/Vanilla-OS/apx-gui";
-    license     = lib.licenses.gpl3Only;
-    platforms   = lib.platforms.linux;
+    homepage = "https://github.com/Vanilla-OS/apx-gui";
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ chewblacka ];
     mainProgram = "apx-gui";
   };
