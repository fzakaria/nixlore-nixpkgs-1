From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] netease-cloud-music-gtk: format with nixfmt-rfc-style
Date: Sun, 03 Nov 2024 09:00:27 +0000
Message-ID: <353297.patch.4462ce11b3ea@nixpkgs.nixlore.dev>
In-Reply-To: <353297@nixpkgs.nixlore.dev>
References: <353297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353297/commits/4462ce11b3ea4c61ed9447772fa5c26d3f33744b
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ne/netease-cloud-music-gtk/package.nix    | 64 ++++++++++---------
 1 file changed, 35 insertions(+), 29 deletions(-)

diff --git a/pkgs/by-name/ne/netease-cloud-music-gtk/package.nix b/pkgs/by-name/ne/netease-cloud-music-gtk/package.nix
index f6cc5ab3db2a..5a95c5c39a3f 100644
--- a/pkgs/by-name/ne/netease-cloud-music-gtk/package.nix
+++ b/pkgs/by-name/ne/netease-cloud-music-gtk/package.nix
@@ -1,19 +1,20 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, rustPlatform
-, cargo
-, meson
-, ninja
-, pkg-config
-, desktop-file-utils
-, rustc
-, wrapGAppsHook4
-, openssl
-, dbus
-, libadwaita
-, glib-networking
-, gst_all_1
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  rustPlatform,
+  cargo,
+  meson,
+  ninja,
+  pkg-config,
+  desktop-file-utils,
+  rustc,
+  wrapGAppsHook4,
+  openssl,
+  dbus,
+  libadwaita,
+  glib-networking,
+  gst_all_1,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -49,24 +50,29 @@ stdenv.mkDerivation (finalAttrs: {
     rustc
   ];
 
-  buildInputs = [
-    openssl
-    dbus
-    libadwaita
-    glib-networking
-  ] ++ (with gst_all_1; [
-    gstreamer
-    gst-plugins-base
-    gst-plugins-good
-    gst-plugins-bad
-    gst-plugins-ugly
-  ]);
+  buildInputs =
+    [
+      openssl
+      dbus
+      libadwaita
+      glib-networking
+    ]
+    ++ (with gst_all_1; [
+      gstreamer
+      gst-plugins-base
+      gst-plugins-good
+      gst-plugins-bad
+      gst-plugins-ugly
+    ]);
 
   meta = {
     description = "Rust + GTK based netease cloud music player";
     homepage = "https://github.com/gmg137/netease-cloud-music-gtk";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ diffumist aleksana ];
+    maintainers = with lib.maintainers; [
+      diffumist
+      aleksana
+    ];
     mainProgram = "netease-cloud-music-gtk4";
     platforms = lib.platforms.linux;
   };
