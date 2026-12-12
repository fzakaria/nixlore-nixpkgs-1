From: "vv01f" <vv01f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cozy: fix album artwork sizing
Date: Sat, 12 Dec 2026 15:00:28 +0000
Message-ID: <601389.patch.c08e60569eb0@nixpkgs.nixlore.dev>
In-Reply-To: <601389@nixpkgs.nixlore.dev>
References: <601389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601389/commits/c08e60569eb0a46719145363a245e535b0e09544
X-GitHub-Login: vv01f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cozy/1050-book-card-cover-size.patch | 12 ++++++++++++
 pkgs/by-name/co/cozy/package.nix                     |  7 +++++--
 2 files changed, 17 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/co/cozy/1050-book-card-cover-size.patch

diff --git a/pkgs/by-name/co/cozy/1050-book-card-cover-size.patch b/pkgs/by-name/co/cozy/1050-book-card-cover-size.patch
new file mode 100644
index 000000000000..c380ed1c7c4f
--- /dev/null
+++ b/pkgs/by-name/co/cozy/1050-book-card-cover-size.patch
@@ -0,0 +1,12 @@
+diff --git a/cozy/ui/widgets/album_element.py b/cozy/ui/widgets/album_element.py
+index 11a84a1..4ce2bab 100644
+--- a/cozy/ui/widgets/album_element.py
++++ b/cozy/ui/widgets/album_element.py
+@@ -37,6 +37,7 @@ class AlbumElement(Gtk.Box):
+ 
+         if paintable:
+             self.album_art_image.set_from_paintable(paintable)
++            self.album_art_image.set_pixel_size(ALBUM_ART_SIZE)
+             self.album_art_image.set_size_request(ALBUM_ART_SIZE, ALBUM_ART_SIZE)
+         else:
+             self.album_art_image.set_from_icon_name("book-open-variant-symbolic")
diff --git a/pkgs/by-name/co/cozy/package.nix b/pkgs/by-name/co/cozy/package.nix
index 29e66f3446cc..1d6296744abd 100644
--- a/pkgs/by-name/co/cozy/package.nix
+++ b/pkgs/by-name/co/cozy/package.nix
@@ -11,12 +11,14 @@
   gobject-introspection,
   libadwaita,
   gst_all_1,
+  patches ? [ ./1050-book-card-cover-size.patch ],
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "cozy";
   version = "1.3.0";
   pyproject = false; # built with meson
+  inherit patches;
 
   src = fetchFromGitHub {
     owner = "geigi";
@@ -54,7 +56,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     gst-plugins-bad
   ]);
 
-  propagatedBuildInputs = with python3Packages; [
+  dependencies = with python3Packages; [
     distro
     mutagen
     peewee
@@ -74,8 +76,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
   '';
 
   meta = {
-    description = "Modern audio book player for Linux";
+    description = "Audio book player for Linux";
     homepage = "https://github.com/geigi/cozy";
+    changelog = "https://github.com/geigi/cozy/releases";
     maintainers = with lib.maintainers; [
       makefu
       aleksana
