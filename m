From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] budgie-control-center: Fix GCC 14 build
Date: Mon, 23 Dec 2024 17:26:41 +0000
Message-ID: <367708.patch.e0949be93021@nixpkgs.nixlore.dev>
In-Reply-To: <367708@nixpkgs.nixlore.dev>
References: <367708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367708/commits/e0949be93021d06c1950ab5eb3b32654a88134e5
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also explicitly add gstreamer as a direct dependency.
---
 pkgs/by-name/bu/budgie-control-center/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/bu/budgie-control-center/package.nix b/pkgs/by-name/bu/budgie-control-center/package.nix
index ca114fb1f6ff..622d46eafa83 100644
--- a/pkgs/by-name/bu/budgie-control-center/package.nix
+++ b/pkgs/by-name/bu/budgie-control-center/package.nix
@@ -21,6 +21,7 @@
   glib-networking,
   glibc,
   gnome,
+  gst_all_1,
   gnome-bluetooth_1_0,
   gnome-color-manager,
   gnome-desktop,
@@ -117,6 +118,7 @@ stdenv.mkDerivation (finalAttrs: {
     glib
     glib-networking
     gnome-desktop
+    gst_all_1.gstreamer
     adwaita-icon-theme
     cheese
     gnome-bluetooth_1_0
@@ -183,6 +185,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   separateDebugInfo = true;
 
+  # Fix GCC 14 build.
+  # cc-display-panel.c:962:41: error: passing argument 1 of 'gtk_widget_set_sensitive'
+  # from incompatible pointer type [-Wincompatible-pointer-types]
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types";
+
   passthru = {
     tests.version = testers.testVersion { package = finalAttrs.finalPackage; };
     updateScript = nix-update-script { };
