From: "John Garcia" <jgarcia3788@yahoo.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] apx-gui: format with nixfmt
Date: Fri, 08 Nov 2024 08:50:07 +0000
Message-ID: <354427.patch.3ce4ab2b90c6@nixpkgs.nixlore.dev>
In-Reply-To: <354427@nixpkgs.nixlore.dev>
References: <354427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354427/commits/3ce4ab2b90c623db95ed2a1635f159bd7e019c99
X-GitHub-Login: chewblacka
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
