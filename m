From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_039/100]_nautilus:_46.2_=E2=86=92_47.beta.1?=
Date: Sun, 11 Aug 2024 13:55:21 +0000
Message-ID: <333911.patch.041c109b579f@nixpkgs.nixlore.dev>
In-Reply-To: <333911@nixpkgs.nixlore.dev>
References: <333911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333911/commits/041c109b579ff52649cf97770cad8e073f5d2072
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/nautilus/-/compare/46.2...47.beta.1

fix-paths.patch won't function as the "tinysparql export --2to3" subcommand was dropped in
https://gitlab.gnome.org/GNOME/tinysparql/-/commit/e580569df5639bea171cf4211a31a2c5bdf809e9

Changelog-reviewed-by: Bobby Rong <rjl931189261@126.com>
---
 pkgs/by-name/na/nautilus/fix-paths.patch | 13 -------------
 pkgs/by-name/na/nautilus/package.nix     | 13 ++++---------
 2 files changed, 4 insertions(+), 22 deletions(-)
 delete mode 100644 pkgs/by-name/na/nautilus/fix-paths.patch

diff --git a/pkgs/by-name/na/nautilus/fix-paths.patch b/pkgs/by-name/na/nautilus/fix-paths.patch
deleted file mode 100644
index dc9874359b23..000000000000
--- a/pkgs/by-name/na/nautilus/fix-paths.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/src/nautilus-tag-manager.c b/src/nautilus-tag-manager.c
-index 28b96c996..0b1fad9ab 100644
---- a/src/nautilus-tag-manager.c
-+++ b/src/nautilus-tag-manager.c
-@@ -962,7 +962,7 @@ child_watch_cb (GPid     pid,
- static void
- export_tracker2_data (NautilusTagManager *self)
- {
--    gchar *argv[] = {"tracker3", "export", "--2to3", "files-starred", "--keyfile", NULL};
-+    gchar *argv[] = {"@tracker@/bin/tracker3", "export", "--2to3", "files-starred", "--keyfile", NULL};
-     gint stdout_fd;
-     GPid child_pid;
-     g_autoptr (GError) error = NULL;
diff --git a/pkgs/by-name/na/nautilus/package.nix b/pkgs/by-name/na/nautilus/package.nix
index 660867e81ebd..8fd138e9f556 100644
--- a/pkgs/by-name/na/nautilus/package.nix
+++ b/pkgs/by-name/na/nautilus/package.nix
@@ -9,6 +9,7 @@
   docbook-xsl-nons,
   gettext,
   desktop-file-utils,
+  wayland-scanner,
   wrapGAppsHook4,
   gtk4,
   libadwaita,
@@ -30,7 +31,6 @@
   libselinux,
   libcloudproviders,
   gdk-pixbuf,
-  substituteAll,
   gnome-desktop,
   gst_all_1,
   gsettings-desktop-schemas,
@@ -40,7 +40,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nautilus";
-  version = "46.2";
+  version = "47.beta.1";
 
   outputs = [
     "out"
@@ -50,18 +50,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://gnome/sources/nautilus/${lib.versions.major finalAttrs.version}/nautilus-${finalAttrs.version}.tar.xz";
-    hash = "sha256-bujJkBm540R/aRjWgjKiDeyonlUlwFgFQyt9iEDKcfo=";
+    hash = "sha256-ldMcmW6a2nABx2NnrT0ed9GZW7o7thPIwA7xb7mK880=";
   };
 
   patches = [
     # Allow changing extension directory using environment variable.
     ./extension_dir.patch
-
-    # Hardcode required paths.
-    (substituteAll {
-      src = ./fix-paths.patch;
-      inherit tracker;
-    })
   ];
 
   nativeBuildInputs = [
@@ -73,6 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
     gi-docgen
     docbook-xsl-nons
+    wayland-scanner
     wrapGAppsHook4
   ];
 
