From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_045/100]_tracker-miners:_3.7.3_=E2=86=92_3.8.beta_(local?= =?utf-8?q?search)?=
Date: Sun, 11 Aug 2024 13:55:27 +0000
Message-ID: <333911.patch.182c15df703e@nixpkgs.nixlore.dev>
In-Reply-To: <333911@nixpkgs.nixlore.dev>
References: <333911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333911/commits/182c15df703e30579f9a75000317bc63994658bd
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/localsearch/-/compare/3.7.3...3.8.beta

miner_rss is disabled by default.

Changelog-reviewed-by: Bobby Rong <rjl931189261@126.com>
---
 pkgs/by-name/tr/tracker-miners/package.nix | 23 +++++++++++-----------
 1 file changed, 12 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/tr/tracker-miners/package.nix b/pkgs/by-name/tr/tracker-miners/package.nix
index 963df6517e35..865e9f4125b7 100644
--- a/pkgs/by-name/tr/tracker-miners/package.nix
+++ b/pkgs/by-name/tr/tracker-miners/package.nix
@@ -20,6 +20,7 @@
 , exempi
 , giflib
 , glib
+, gobject-introspection
 , gnome
 , gst_all_1
 , icu
@@ -27,6 +28,7 @@
 , libcue
 , libexif
 , libgsf
+, libgudev
 , libgxps
 , libiptcdata
 , libjpeg
@@ -46,12 +48,12 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  pname = "tracker-miners";
-  version = "3.7.3";
+  pname = "localsearch";
+  version = "3.8.beta";
 
   src = fetchurl {
-    url = "mirror://gnome/sources/tracker-miners/${lib.versions.majorMinor finalAttrs.version}/tracker-miners-${finalAttrs.version}.tar.xz";
-    hash = "sha256-50OIFUtcGXtLfuQvDc6MX7vd1NNhCT74jU+zA+M9pf4=";
+    url = "mirror://gnome/sources/localsearch/${lib.versions.majorMinor finalAttrs.version}/localsearch-${finalAttrs.version}.tar.xz";
+    hash = "sha256-KPolJ/pOty5MBj3Jk1ydPQzvxB3O7HP8knQz3E7SBqk=";
   };
 
   patches = [
@@ -64,6 +66,7 @@ stdenv.mkDerivation (finalAttrs: {
     docbook_xml_dtd_45
     gettext
     glib
+    gobject-introspection
     itstool
     libxslt
     meson
@@ -95,6 +98,7 @@ stdenv.mkDerivation (finalAttrs: {
     libcue
     libexif
     libgsf
+    libgudev
     libgxps
     libiptcdata
     libjpeg
@@ -117,11 +121,6 @@ stdenv.mkDerivation (finalAttrs: {
   mesonFlags = [
     # TODO: tests do not like our sandbox
     "-Dfunctional_tests=false"
-
-    # libgrss is unmaintained and has no new releases since 2015, and an open
-    # security issue since then. Despite a patch now being availab, we're opting
-    # to be safe due to the general state of the project
-    "-Dminer_rss=false"
   ] ++ lib.optionals (!stdenv.hostPlatform.isLinux) [
     "-Dbattery_detection=none"
     "-Dnetwork_manager=disabled"
@@ -134,15 +133,17 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     updateScript = gnome.updateScript {
-      packageName = "tracker-miners";
+      packageName = "localsearch";
+      attrPath = "tracker-miners";
     };
   };
 
   meta = {
-    homepage = "https://gitlab.gnome.org/GNOME/tracker-miners";
+    homepage = "https://gitlab.gnome.org/GNOME/localsearch";
     description = "Desktop-neutral user information store, search tool and indexer";
     maintainers = lib.teams.gnome.members;
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.unix;
+    mainProgram = "localsearch";
   };
 })
