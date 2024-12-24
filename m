From: "Mica Semrick" <mica@silentumbrella.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Make cmake stop complaining and fix nix-updater.
Date: Tue, 24 Dec 2024 21:19:22 +0000
Message-ID: <368002.patch.07285396e4a2@nixpkgs.nixlore.dev>
In-Reply-To: <368002@nixpkgs.nixlore.dev>
References: <368002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368002/commits/07285396e4a2d0227a93b0d6b53c8f91e3ec8e2b
X-GitHub-Login: paperdigits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/darktable/package.nix | 38 ++++++++++++++++++++++++---
 1 file changed, 34 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/da/darktable/package.nix b/pkgs/by-name/da/darktable/package.nix
index 8545d57c91ea..df3bb7986b35 100644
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
@@ -42,27 +48,35 @@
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
 
   versionCheckHook,
-  nix-update-script,
+  gitUpdater,
 }:
 
 stdenv.mkDerivation rec {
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
@@ -171,8 +199,10 @@ stdenv.mkDerivation rec {
   versionCheckProgramArg = [ "--version" ];
   doInstallCheck = true;
 
-  passthru.updateScript = nix-update-script {
+  passthru.updateScript = gitUpdater {
     rev-prefix = "release-";
+    odd-unstable = true;
+    url = "https://github.com/darktable-org/darktable.git";
   };
 
   meta = {
