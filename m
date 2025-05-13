From: "mangoiv" <contact@mangoiv.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] papers: 47.3 -> 48.2
Date: Tue, 13 May 2025 11:43:29 +0000
Message-ID: <406739.patch.c4199ee420e5@nixpkgs.nixlore.dev>
In-Reply-To: <406739@nixpkgs.nixlore.dev>
References: <406739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406739/commits/c4199ee420e51364c7a014c4c619f727ece1d3b9
X-GitHub-Login: MangoIV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/papers/package.nix | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/pa/papers/package.nix b/pkgs/by-name/pa/papers/package.nix
index ebc7a6ff1c45..87c8dbd1276f 100644
--- a/pkgs/by-name/pa/papers/package.nix
+++ b/pkgs/by-name/pa/papers/package.nix
@@ -8,6 +8,7 @@
   appstream,
   desktop-file-utils,
   gtk4,
+  gtksourceview5,
   glib,
   pango,
   gdk-pixbuf,
@@ -27,6 +28,8 @@
   dbus,
   gi-docgen,
   libgxps,
+  libsysprof-capture,
+  libspelling,
   withLibsecret ? true,
   supportNautilus ? (!stdenv.hostPlatform.isDarwin),
   libadwaita,
@@ -37,7 +40,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "papers";
-  version = "47.3";
+  version = "48.2";
 
   outputs = [
     "out"
@@ -47,19 +50,16 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://gnome/sources/papers/${lib.versions.major finalAttrs.version}/papers-${finalAttrs.version}.tar.xz";
-    hash = "sha256-PlhTk+gef6D5r55U38hvYSa1w9hS6pDf3DumsHlSxKo=";
+    hash = "sha256-HpvFlhNCS/ZVIjxr3Khzri8d2ifPAtc0K/9bVZBRYG0=";
   };
 
-  cargoRoot = "shell-rs";
-
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs)
       src
       pname
       version
-      cargoRoot
       ;
-    hash = "sha256-66pOdZxgzbvXkvF07rNvWtcF/dJ2+RuS24IeI/VWykE=";
+    hash = "sha256-1HFecOTn84m9lT166HlmYjqP+KN/ZOTWW4ztigrpqNQ=";
   };
 
   nativeBuildInputs = [
@@ -85,12 +85,15 @@ stdenv.mkDerivation (finalAttrs: {
       gdk-pixbuf
       glib
       gtk4
+      gtksourceview5
       gsettings-desktop-schemas
       libadwaita
       libarchive
       libgxps
       librsvg
       libspectre
+      libsysprof-capture
+      libspelling
       pango
       poppler
     ]
@@ -102,10 +105,7 @@ stdenv.mkDerivation (finalAttrs: {
     ];
 
   mesonFlags =
-    [
-      "-Dps=enabled"
-    ]
-    ++ lib.optionals (!withLibsecret) [
+    lib.optionals (!withLibsecret) [
       "-Dkeyring=disabled"
     ]
     ++ lib.optionals (!supportNautilus) [
