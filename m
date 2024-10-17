From: =?utf-8?q?Fabi=C3=A1n_Heredia_Montiel?= <fabianhjr@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glycin-loaders: 1.0.1 -> 1.1.1
Date: Thu, 17 Oct 2024 21:11:42 +0000
Message-ID: <349368.patch.096186d8744c@nixpkgs.nixlore.dev>
In-Reply-To: <349368@nixpkgs.nixlore.dev>
References: <349368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349368/commits/096186d8744c8c69d4b9f71374ca76ac4e97ab88
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/sophie-h/glycin/-/compare/1.0.1...1.1.1

https://gitlab.gnome.org/sophie-h/glycin/-/blob/main/NEWS
---
 pkgs/by-name/gl/glycin-loaders/package.nix | 33 ++++++++++++++--------
 1 file changed, 22 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/gl/glycin-loaders/package.nix b/pkgs/by-name/gl/glycin-loaders/package.nix
index 7804acd778f7..80ea584a6389 100644
--- a/pkgs/by-name/gl/glycin-loaders/package.nix
+++ b/pkgs/by-name/gl/glycin-loaders/package.nix
@@ -3,29 +3,31 @@
 , fetchurl
 , substituteAll
 , bubblewrap
+, cairo
 , cargo
 , git
+, gnome
+, gtk4
+, lcms2
+, libheif
+, libjxl
+, librsvg
+, libseccomp
+, libxml2
 , meson
 , ninja
 , pkg-config
 , rustc
 , rustPlatform
-, gtk4
-, cairo
-, libheif
-, libxml2
-, libseccomp
-, libjxl
-, gnome
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "glycin-loaders";
-  version = "1.0.1";
+  version = "1.1.1";
 
   src = fetchurl {
-    url = "mirror://gnome/sources/glycin-loaders/${lib.versions.majorMinor finalAttrs.version}/glycin-loaders-${finalAttrs.version}.tar.xz";
-    hash = "sha256-0PAiRi/1VYVuheqUBHRHC7NrN8n/y8umOgP+XpVDcM8=";
+    url = "mirror://gnome/sources/glycin/${lib.versions.majorMinor finalAttrs.version}/glycin-${finalAttrs.version}.tar.xz";
+    hash = "sha256-Vg7kIWfB7SKCZhjmHYPkkUDbW/R6Zam6js4s1z0qSqg=";
   };
 
   patches = [
@@ -49,15 +51,24 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     gtk4 # for GdkTexture
     cairo
+    lcms2
     libheif
     libxml2 # for librsvg crate
+    librsvg
     libseccomp
     libjxl
   ];
 
+  mesonFlags = [
+    "-Dglycin-loaders=true"
+    "-Dlibglycin=false"
+    "-Dvapi=false"
+  ];
+
   passthru = {
     updateScript = gnome.updateScript {
-      packageName = "glycin-loaders";
+      attrPath = "glycin-loaders";
+      packageName = "glycin";
     };
 
     glycinPathsPatch = substituteAll {
