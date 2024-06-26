From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] spot: refactor
Date: Wed, 26 Jun 2024 00:50:41 +0000
Message-ID: <322529.patch.1ca3d78e13b9@nixpkgs.nixlore.dev>
In-Reply-To: <322529@nixpkgs.nixlore.dev>
References: <322529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322529/commits/1ca3d78e13b9c88790c7eae9516c0f3c0f9ff000
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/issues/208242
---
 pkgs/by-name/sp/spot/package.nix | 55 ++++++++++++++++----------------
 1 file changed, 28 insertions(+), 27 deletions(-)

diff --git a/pkgs/by-name/sp/spot/package.nix b/pkgs/by-name/sp/spot/package.nix
index 77cabcc19634..2dcf3c090ef4 100644
--- a/pkgs/by-name/sp/spot/package.nix
+++ b/pkgs/by-name/sp/spot/package.nix
@@ -2,25 +2,25 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  nix-update-script,
-  meson,
-  ninja,
-  gettext,
-  desktop-file-utils,
-  cargo,
   rustPlatform,
+  cargo,
   rustc,
-  pkg-config,
+  alsa-lib,
+  blueprint-compiler,
+  desktop-file-utils,
+  gettext,
   glib,
+  gst_all_1,
+  gtk4,
   libadwaita,
+  libpulseaudio,
   libhandy,
-  gtk4,
+  meson,
+  ninja,
+  nix-update-script,
   openssl,
-  alsa-lib,
-  libpulseaudio,
+  pkg-config,
   wrapGAppsHook4,
-  blueprint-compiler,
-  gst_all_1,
 }:
 
 stdenv.mkDerivation rec {
@@ -41,30 +41,30 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [
+    cargo
+    rustc
+    blueprint-compiler
+    desktop-file-utils
     gettext
+    gtk4 # for gtk-update-icon-cache
+    glib # for glib-compile-schemas
     meson
     ninja
     pkg-config
-    gtk4 # for gtk-update-icon-cache
-    glib # for glib-compile-schemas
-    desktop-file-utils
-    cargo
     rustPlatform.cargoSetupHook
-    rustc
     wrapGAppsHook4
-    blueprint-compiler
   ];
 
   buildInputs = [
+    alsa-lib
     glib
+    gst_all_1.gst-plugins-base
+    gst_all_1.gstreamer
     gtk4
     libadwaita
     libhandy
-    openssl
-    alsa-lib
     libpulseaudio
-    gst_all_1.gst-plugins-base
-    gst_all_1.gstreamer
+    openssl
   ];
 
   # https://github.com/xou816/spot/issues/313
@@ -74,12 +74,13 @@ stdenv.mkDerivation rec {
     updateScript = nix-update-script { };
   };
 
-  meta = with lib; {
+  meta = {
     description = "Native Spotify client for the GNOME desktop";
-    mainProgram = "spot";
     homepage = "https://github.com/xou816/spot";
-    license = licenses.mit;
-    maintainers = with maintainers; [ getchoo ];
-    platforms = platforms.linux;
+    changelog = "https://github.com/xou816/spot/releases/tag/${src.rev}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ getchoo ];
+    mainProgram = "spot";
+    platforms = lib.platforms.linux;
   };
 }
