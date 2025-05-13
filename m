From: "mangoiv" <contact@mangoiv.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] papers: 47.3 -> 48.2
Date: Tue, 13 May 2025 15:51:00 +0000
Message-ID: <406778.patch.12ba949529bb@nixpkgs.nixlore.dev>
In-Reply-To: <406778@nixpkgs.nixlore.dev>
References: <406778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406778/commits/12ba949529bbce8380bd67b6fb7f7dc5596fd289
X-GitHub-Login: MangoIV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/papers/package.nix | 22 ++++++++--------------
 1 file changed, 8 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/pa/papers/package.nix b/pkgs/by-name/pa/papers/package.nix
index ebc7a6ff1c45..afa12ce2a4d5 100644
--- a/pkgs/by-name/pa/papers/package.nix
+++ b/pkgs/by-name/pa/papers/package.nix
@@ -16,7 +16,6 @@
   poppler,
   nautilus,
   djvulibre,
-  libspectre,
   libarchive,
   libsecret,
   wrapGAppsHook4,
@@ -26,7 +25,8 @@
   gsettings-desktop-schemas,
   dbus,
   gi-docgen,
-  libgxps,
+  libsysprof-capture,
+  libspelling,
   withLibsecret ? true,
   supportNautilus ? (!stdenv.hostPlatform.isDarwin),
   libadwaita,
@@ -37,7 +37,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "papers";
-  version = "47.3";
+  version = "48.2";
 
   outputs = [
     "out"
@@ -47,19 +47,16 @@ stdenv.mkDerivation (finalAttrs: {
 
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
@@ -88,9 +85,9 @@ stdenv.mkDerivation (finalAttrs: {
       gsettings-desktop-schemas
       libadwaita
       libarchive
-      libgxps
       librsvg
-      libspectre
+      libsysprof-capture
+      libspelling
       pango
       poppler
     ]
@@ -102,10 +99,7 @@ stdenv.mkDerivation (finalAttrs: {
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
