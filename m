From: "Mica Semrick" <mica@silentumbrella.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] darktable: Update deps to make cmake stop complaining and fix nix-update script.
Date: Tue, 24 Dec 2024 21:53:47 +0000
Message-ID: <368007.patch.13bb42f29322@nixpkgs.nixlore.dev>
In-Reply-To: <368007@nixpkgs.nixlore.dev>
References: <368007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368007/commits/13bb42f293220b4bf465c172677f3fc532aeec00
X-GitHub-Login: paperdigits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/darktable/package.nix | 35 ++++++++++++++++++++++++---
 1 file changed, 32 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/da/darktable/package.nix b/pkgs/by-name/da/darktable/package.nix
index 41c63a54bc4f..df3bb7986b35 100644
--- a/pkgs/by-name/da/darktable/package.nix
+++ b/pkgs/by-name/da/darktable/package.nix
@@ -16,6 +16,7 @@
   # buildInputs
   SDL2,
   adwaita-icon-theme,
+  alsa-lib,
   cairo,
   curl,
   exiv2,
@@ -31,9 +32,14 @@
   json-glib,
   lcms2,
   lensfun,
+  lerc,
   libaom,
   libavif,
+  libdatrie,
+  libepoxy,
   libexif,
+  libgcrypt,
+  libgpg-error,
   libgphoto2,
   libheif,
   libjpeg,
@@ -42,21 +48,29 @@
   librsvg,
   libsecret,
   libsoup_2_4,
+  libsysprof-capture,
+  libthai,
   libtiff,
   libwebp,
   libxslt,
   lua,
+  util-linux,
   openexr_3,
   openjpeg,
   osm-gps-map,
-  pcre,
+  pcre2,
   portmidi,
   pugixml,
   sqlite,
   # Linux only
   colord,
   colord-gtk,
+  libselinux,
+  libsepol,
   libX11,
+  libXdmcp,
+  libxkbcommon,
+  libXtst,
   ocl-icd,
   # Darwin only
   gtk-mac-integration,
@@ -89,6 +103,7 @@ stdenv.mkDerivation rec {
     [
       SDL2
       adwaita-icon-theme
+      alsa-lib
       cairo
       curl
       exiv2
@@ -104,9 +119,14 @@ stdenv.mkDerivation rec {
       json-glib
       lcms2
       lensfun
+      lerc
       libaom
       libavif
+      libdatrie
+      libepoxy
       libexif
+      libgcrypt
+      libgpg-error
       libgphoto2
       libheif
       libjpeg
@@ -115,14 +135,17 @@ stdenv.mkDerivation rec {
       librsvg
       libsecret
       libsoup_2_4
+      libsysprof-capture
+      libthai
       libtiff
       libwebp
       libxslt
       lua
+      util-linux
       openexr_3
       openjpeg
       osm-gps-map
-      pcre
+      pcre2
       portmidi
       pugixml
       sqlite
@@ -130,7 +153,12 @@ stdenv.mkDerivation rec {
     ++ lib.optionals stdenv.hostPlatform.isLinux [
       colord
       colord-gtk
+      libselinux
+      libsepol
       libX11
+      libXdmcp
+      libxkbcommon
+      libXtst
       ocl-icd
     ]
     ++ lib.optional stdenv.hostPlatform.isDarwin gtk-mac-integration
@@ -173,7 +201,8 @@ stdenv.mkDerivation rec {
 
   passthru.updateScript = gitUpdater {
     rev-prefix = "release-";
-    url = "https://github.com/darktable-org/darktable";
+    odd-unstable = true;
+    url = "https://github.com/darktable-org/darktable.git";
   };
 
   meta = {
