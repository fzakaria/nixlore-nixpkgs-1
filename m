From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] libsoup_2_4: Rename from libsoup
Date: Mon, 02 Dec 2024 00:00:05 +0000
Message-ID: <360908.patch.93558e0e59d2@nixpkgs.nixlore.dev>
In-Reply-To: <360908@nixpkgs.nixlore.dev>
References: <360908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360908/commits/93558e0e59d20aba5ac22403ee399a66527e8fe1
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The 2.4 ABI branch has not been supported by upstream for a while now but people still keep accidentally adding it to new packages.
---
 pkgs/applications/audio/pragha/default.nix    |  4 +-
 .../graphics/inkscape/default.nix             |  4 +-
 .../networking/browsers/surf/default.nix      |  4 +-
 .../instant-messengers/dino/default.nix       |  6 +--
 .../remote/citrix-workspace/generic.nix       |  4 +-
 pkgs/applications/office/grisbi/default.nix   |  4 +-
 pkgs/by-name/al/alcom/package.nix             |  4 +-
 pkgs/by-name/an/ansel/package.nix             |  4 +-
 pkgs/by-name/ar/ario/package.nix              |  4 +-
 pkgs/by-name/aw/aws-workspaces/package.nix    |  4 +-
 pkgs/by-name/ca/cargo-tauri_1/package.nix     |  4 +-
 .../ca/catppuccinifier-gui/package.nix        |  4 +-
 pkgs/by-name/da/darktable/package.nix         |  4 +-
 pkgs/by-name/de/desktop-postflop/package.nix  |  4 +-
 pkgs/by-name/dl/dleyna-renderer/package.nix   |  4 +-
 pkgs/by-name/dl/dleyna-server/package.nix     |  4 +-
 pkgs/by-name/en/en-croissant/package.nix      |  4 +-
 pkgs/by-name/fo/fondo/package.nix             |  4 +-
 pkgs/by-name/ga/gamehub/package.nix           |  4 +-
 pkgs/by-name/ge/geocode-glib/package.nix      |  6 +--
 pkgs/by-name/gf/gfbgraph/package.nix          |  4 +-
 pkgs/by-name/gi/gitbutler/package.nix         |  4 +-
 pkgs/by-name/gn/gnome-recipes/package.nix     |  4 +-
 pkgs/by-name/gp/gpauth/package.nix            |  4 +-
 pkgs/by-name/gt/gthumb/package.nix            |  4 +-
 pkgs/by-name/ha/hardinfo/package.nix          |  4 +-
 pkgs/by-name/hq/hqplayerd/rygel.nix           |  4 +-
 pkgs/by-name/in/insulator2/package.nix        |  4 +-
 pkgs/by-name/in/intune-portal/package.nix     |  4 +-
 pkgs/by-name/li/libchamplain/package.nix      |  4 +-
 pkgs/by-name/li/libepc/package.nix            |  4 +-
 pkgs/by-name/li/libgdata/package.nix          |  4 +-
 .../by-name/li/libhttpseverywhere/package.nix |  4 +-
 .../li/libxplayer-plparser/package.nix        |  4 +-
 pkgs/by-name/li/libzapojit/package.nix        |  4 +-
 pkgs/by-name/ma/markets/package.nix           |  4 +-
 pkgs/by-name/me/meteo/package.nix             |  4 +-
 pkgs/by-name/mi/midori-unwrapped/package.nix  |  4 +-
 pkgs/by-name/mo/mouse-actions-gui/package.nix |  4 +-
 pkgs/by-name/os/osm-gps-map/package.nix       |  4 +-
 pkgs/by-name/os/ostree/package.nix            |  4 +-
 pkgs/by-name/po/pot/package.nix               |  4 +-
 pkgs/by-name/sp/spice-up/package.nix          |  4 +-
 pkgs/by-name/sq/squirreldisk/package.nix      |  4 +-
 pkgs/by-name/ta/taxi/package.nix              |  4 +-
 pkgs/by-name/te/telepathy-gabble/package.nix  |  4 +-
 pkgs/by-name/ti/timezonemap/package.nix       |  4 +-
 pkgs/by-name/tr/treedome/package.nix          |  4 +-
 pkgs/by-name/tu/tuner/package.nix             |  4 +-
 pkgs/by-name/uh/uhttpmock/package.nix         |  4 +-
 pkgs/by-name/va/valum/package.nix             |  4 +-
 pkgs/by-name/vi/vimb-unwrapped/package.nix    |  4 +-
 pkgs/by-name/xp/xplorer/package.nix           |  4 +-
 pkgs/desktops/gnome-2/default.nix             |  2 +-
 pkgs/desktops/mate/libmateweather/default.nix |  4 +-
 .../pantheon/apps/elementary-code/default.nix |  4 +-
 .../applications-menu/default.nix             |  4 +-
 .../wingpanel-indicators/datetime/default.nix |  4 +-
 .../xfce4-weather-plugin/default.nix          |  4 +-
 .../haskell-modules/hackage-packages.nix      | 41 ++++++-------------
 .../libraries/gsignond/plugins/lastfm.nix     |  4 +-
 .../libraries/gsignond/plugins/oauth.nix      |  4 +-
 pkgs/development/libraries/gssdp/default.nix  |  4 +-
 pkgs/development/libraries/gupnp/default.nix  |  4 +-
 .../development/libraries/libgrss/default.nix |  4 +-
 .../development/libraries/librest/default.nix |  4 +-
 pkgs/development/tools/devpod/default.nix     |  4 +-
 .../tools/flatpak-builder/default.nix         |  4 +-
 pkgs/games/heroic/fhsenv.nix                  |  2 +-
 .../networking/networkmanager/default.nix     |  4 +-
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  5 ++-
 .../top-level/pkg-config/pkg-config-data.json |  2 +-
 73 files changed, 156 insertions(+), 169 deletions(-)

diff --git a/pkgs/applications/audio/pragha/default.nix b/pkgs/applications/audio/pragha/default.nix
index 00c442e7f58c..8cb57f200d2e 100644
--- a/pkgs/applications/audio/pragha/default.nix
+++ b/pkgs/applications/audio/pragha/default.nix
@@ -22,7 +22,7 @@
 , libcdio-paranoia, withCD ? true
 , keybinder3, withKeybinder ? false
 , libnotify, withLibnotify ? false
-, libsoup, withLibsoup ? false
+, libsoup_2_4, withLibsoup ? false
 , libgudev, withGudev ? false # experimental
 , libmtp, withMtp ? false # experimental
 , xfce, withXfce4ui ? false
@@ -73,7 +73,7 @@ mkDerivation rec {
   ++ lib.optional withLibnotify libnotify
   ++ lib.optional withLastfm liblastfmSF
   ++ lib.optional withGlyr glyr
-  ++ lib.optional withLibsoup libsoup
+  ++ lib.optional withLibsoup libsoup_2_4
   ++ lib.optional withMtp libmtp
   ++ lib.optional withXfce4ui xfce.libxfce4ui
   ++ lib.optional withTotemPlParser totem-pl-parser
diff --git a/pkgs/applications/graphics/inkscape/default.nix b/pkgs/applications/graphics/inkscape/default.nix
index 62f485ff916e..d80b7e820261 100644
--- a/pkgs/applications/graphics/inkscape/default.nix
+++ b/pkgs/applications/graphics/inkscape/default.nix
@@ -27,7 +27,7 @@
 , librevenge
 , librsvg
 , libsigcxx
-, libsoup
+, libsoup_2_4
 , libvisio
 , libwpg
 , libXft
@@ -155,7 +155,7 @@ stdenv.mkDerivation rec {
     librevenge
     librsvg # for loading icons
     libsigcxx
-    libsoup
+    libsoup_2_4
     libvisio
     libwpg
     libXft
diff --git a/pkgs/applications/networking/browsers/surf/default.nix b/pkgs/applications/networking/browsers/surf/default.nix
index 990036a8045e..3e98ff068c97 100644
--- a/pkgs/applications/networking/browsers/surf/default.nix
+++ b/pkgs/applications/networking/browsers/surf/default.nix
@@ -1,6 +1,6 @@
 { lib, stdenv, fetchgit
 , pkg-config, wrapGAppsHook3
-, glib, gcr, glib-networking, gsettings-desktop-schemas, gtk, libsoup, webkitgtk_4_0
+, glib, gcr, glib-networking, gsettings-desktop-schemas, gtk, libsoup_2_4, webkitgtk_4_0
 , xorg, dmenu, findutils, gnused, coreutils, gst_all_1
 , patches ? null
 }:
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
     glib-networking
     gsettings-desktop-schemas
     gtk
-    libsoup
+    libsoup_2_4
     webkitgtk_4_0
   ] ++ (with gst_all_1; [
     # Audio & video support for webkitgtk WebView
diff --git a/pkgs/applications/networking/instant-messengers/dino/default.nix b/pkgs/applications/networking/instant-messengers/dino/default.nix
index dd5f8f54c745..147db575ae63 100644
--- a/pkgs/applications/networking/instant-messengers/dino/default.nix
+++ b/pkgs/applications/networking/instant-messengers/dino/default.nix
@@ -3,7 +3,7 @@
 , vala, cmake, ninja, wrapGAppsHook4, pkg-config, gettext
 , gobject-introspection, glib, gdk-pixbuf, gtk4, glib-networking
 , libadwaita
-, libnotify, libsoup, libgee
+, libnotify, libsoup_2_4, libgee
 , libsignal-protocol-c
 , libgcrypt
 , sqlite
@@ -62,7 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
     libnotify
     gpgme
     libgcrypt
-    libsoup
+    libsoup_2_4
     pcre2
     icu
     libsignal-protocol-c
@@ -90,7 +90,7 @@ stdenv.mkDerivation (finalAttrs: {
     "-DXGETTEXT_EXECUTABLE=${lib.getBin buildPackages.gettext}/bin/xgettext"
     "-DMSGFMT_EXECUTABLE=${lib.getBin buildPackages.gettext}/bin/msgfmt"
     "-DGLIB_COMPILE_RESOURCES_EXECUTABLE=${lib.getDev buildPackages.glib}/bin/glib-compile-resources"
-    "-DSOUP_VERSION=${lib.versions.major libsoup.version}"
+    "-DSOUP_VERSION=${lib.versions.major libsoup_2_4.version}"
   ];
 
   # Undefined symbols for architecture arm64: "_gpg_strerror"
diff --git a/pkgs/applications/networking/remote/citrix-workspace/generic.nix b/pkgs/applications/networking/remote/citrix-workspace/generic.nix
index 015a723d116a..fc39b4ce622f 100644
--- a/pkgs/applications/networking/remote/citrix-workspace/generic.nix
+++ b/pkgs/applications/networking/remote/citrix-workspace/generic.nix
@@ -1,6 +1,6 @@
 { lib, stdenv, requireFile, makeWrapper, autoPatchelfHook, wrapGAppsHook3, which, more
 , file, atk, alsa-lib, cairo, fontconfig, gdk-pixbuf, glib, webkitgtk_4_0, gtk2-x11, gtk3
-, heimdal, krb5, libsoup, libvorbis, speex, openssl, zlib, xorg, pango, gtk2
+, heimdal, krb5, libsoup_2_4, libvorbis, speex, openssl, zlib, xorg, pango, gtk2
 , gnome2, mesa, nss, nspr, gtk_engines, freetype, dconf, libpng12, libxml2
 , libjpeg, libredirect, tzdata, cacert, systemd, libcxx, symlinkJoin
 , libpulseaudio, pcsclite, glib-networking, llvmPackages_12, opencv4
@@ -103,7 +103,7 @@ stdenv.mkDerivation rec {
     libpng12
     libpulseaudio
     libsecret
-    libsoup
+    libsoup_2_4
     libvorbis
     libxml2
     llvmPackages_12.libunwind
diff --git a/pkgs/applications/office/grisbi/default.nix b/pkgs/applications/office/grisbi/default.nix
index 911ed9715320..16c2652be526 100644
--- a/pkgs/applications/office/grisbi/default.nix
+++ b/pkgs/applications/office/grisbi/default.nix
@@ -6,7 +6,7 @@
 , libofx
 , intltool
 , wrapGAppsHook3
-, libsoup
+, libsoup_2_4
 , adwaita-icon-theme
 }:
 
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
     gtk
     libgsf
     libofx
-    libsoup
+    libsoup_2_4
     adwaita-icon-theme
   ];
 
diff --git a/pkgs/by-name/al/alcom/package.nix b/pkgs/by-name/al/alcom/package.nix
index f61070487d0d..4c8351d0a650 100644
--- a/pkgs/by-name/al/alcom/package.nix
+++ b/pkgs/by-name/al/alcom/package.nix
@@ -8,7 +8,7 @@
   glib-networking,
   google-fonts,
   lib,
-  libsoup,
+  libsoup_2_4,
   nodejs,
   npmHooks,
   openssl,
@@ -70,7 +70,7 @@ rustPlatform.buildRustPackage {
     [ openssl ]
     ++ lib.optionals stdenv.hostPlatform.isLinux [
       glib-networking
-      libsoup
+      libsoup_2_4
       webkitgtk_4_0
     ]
     ++ dotnetSdk.packages
diff --git a/pkgs/by-name/an/ansel/package.nix b/pkgs/by-name/an/ansel/package.nix
index 67ee8d878706..f8a33a0c4041 100644
--- a/pkgs/by-name/an/ansel/package.nix
+++ b/pkgs/by-name/an/ansel/package.nix
@@ -44,7 +44,7 @@
 , isocodes
 , libpsl
 , libepoxy
-, libsoup
+, libsoup_2_4
 , exiv2
 , libXtst
 , libthai
@@ -138,7 +138,7 @@ stdenv.mkDerivation {
     libsecret
     libselinux
     libsepol
-    libsoup
+    libsoup_2_4
     libsysprof-capture
     libthai
     libwebp
diff --git a/pkgs/by-name/ar/ario/package.nix b/pkgs/by-name/ar/ario/package.nix
index 2231031d0481..cf4065a8e9d1 100644
--- a/pkgs/by-name/ar/ario/package.nix
+++ b/pkgs/by-name/ar/ario/package.nix
@@ -10,7 +10,7 @@
 , gettext
 , gtk3
 , libmpdclient
-, libsoup
+, libsoup_2_4
 , libxml2
 , taglib
 , wrapGAppsHook3
@@ -39,7 +39,7 @@ stdenv.mkDerivation rec {
     dbus-glib
     gtk3
     libmpdclient
-    libsoup
+    libsoup_2_4
     libxml2
     taglib
   ];
diff --git a/pkgs/by-name/aw/aws-workspaces/package.nix b/pkgs/by-name/aw/aws-workspaces/package.nix
index 9598f6118cb1..5dad38307896 100644
--- a/pkgs/by-name/aw/aws-workspaces/package.nix
+++ b/pkgs/by-name/aw/aws-workspaces/package.nix
@@ -14,7 +14,7 @@
 , webkitgtk_4_0
 , librsvg
 , gdk-pixbuf
-, libsoup
+, libsoup_2_4
 , glib-networking
 , graphicsmagick_q16
 , libva
@@ -57,7 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
     webkitgtk_4_0
     librsvg
     gdk-pixbuf
-    libsoup
+    libsoup_2_4
     glib-networking
     graphicsmagick_q16
     hiredis
diff --git a/pkgs/by-name/ca/cargo-tauri_1/package.nix b/pkgs/by-name/ca/cargo-tauri_1/package.nix
index 7ee93d6642cc..3ec0a69ddcbd 100644
--- a/pkgs/by-name/ca/cargo-tauri_1/package.nix
+++ b/pkgs/by-name/ca/cargo-tauri_1/package.nix
@@ -6,7 +6,7 @@
   cargo-tauri,
   cargo-tauri_1,
   gtk3,
-  libsoup,
+  libsoup_2_4,
   openssl,
   webkitgtk_4_0,
 }:
@@ -40,7 +40,7 @@ cargo-tauri.overrideAttrs (
       [ openssl ]
       ++ lib.optionals stdenv.hostPlatform.isLinux [
         gtk3
-        libsoup
+        libsoup_2_4
         webkitgtk_4_0
       ];
 
diff --git a/pkgs/by-name/ca/catppuccinifier-gui/package.nix b/pkgs/by-name/ca/catppuccinifier-gui/package.nix
index 101ba9bb74ce..7c3c44b13791 100644
--- a/pkgs/by-name/ca/catppuccinifier-gui/package.nix
+++ b/pkgs/by-name/ca/catppuccinifier-gui/package.nix
@@ -8,7 +8,7 @@
   cairo,
   stdenv,
   librsvg,
-  libsoup,
+  libsoup_2_4,
   fetchzip,
   openssl_3,
   webkitgtk_4_0,
@@ -43,7 +43,7 @@ stdenv.mkDerivation {
     gtk3
     cairo
     gdk-pixbuf
-    libsoup
+    libsoup_2_4
     glib
     dbus
     openssl_3
diff --git a/pkgs/by-name/da/darktable/package.nix b/pkgs/by-name/da/darktable/package.nix
index e3a32dba4658..ee1a83dd1da9 100644
--- a/pkgs/by-name/da/darktable/package.nix
+++ b/pkgs/by-name/da/darktable/package.nix
@@ -1,7 +1,7 @@
 { lib
 , stdenv
 , fetchurl
-, libsoup
+, libsoup_2_4
 , graphicsmagick
 , json-glib
 , wrapGAppsHook3
@@ -86,7 +86,7 @@ stdenv.mkDerivation rec {
     openexr_3
     sqlite
     libxslt
-    libsoup
+    libsoup_2_4
     graphicsmagick
     json-glib
     openjpeg
diff --git a/pkgs/by-name/de/desktop-postflop/package.nix b/pkgs/by-name/de/desktop-postflop/package.nix
index 0eb643a44b04..98136e89ea97 100644
--- a/pkgs/by-name/de/desktop-postflop/package.nix
+++ b/pkgs/by-name/de/desktop-postflop/package.nix
@@ -6,7 +6,7 @@
 , makeDesktopItem
 , pkg-config
 , gtk3
-, libsoup
+, libsoup_2_4
 , webkitgtk_4_0
 }:
 
@@ -57,7 +57,7 @@ rustPlatform.buildRustPackage rec {
 
   buildInputs = [
     gtk3
-    libsoup
+    libsoup_2_4
     webkitgtk_4_0
   ];
 
diff --git a/pkgs/by-name/dl/dleyna-renderer/package.nix b/pkgs/by-name/dl/dleyna-renderer/package.nix
index 61574df27c19..cefe7e90fd0f 100644
--- a/pkgs/by-name/dl/dleyna-renderer/package.nix
+++ b/pkgs/by-name/dl/dleyna-renderer/package.nix
@@ -11,7 +11,7 @@
 , gupnp
 , gupnp-av
 , gupnp-dlna
-, libsoup
+, libsoup_2_4
 , makeWrapper
 , docbook-xsl-nons
 , libxslt
@@ -57,7 +57,7 @@ stdenv.mkDerivation rec {
     gupnp
     gupnp-av
     gupnp-dlna
-    libsoup
+    libsoup_2_4
   ];
 
   preFixup = ''
diff --git a/pkgs/by-name/dl/dleyna-server/package.nix b/pkgs/by-name/dl/dleyna-server/package.nix
index cec03d84c649..ff24f5bf7c56 100644
--- a/pkgs/by-name/dl/dleyna-server/package.nix
+++ b/pkgs/by-name/dl/dleyna-server/package.nix
@@ -12,7 +12,7 @@
 , gupnp
 , gupnp-av
 , gupnp-dlna
-, libsoup
+, libsoup_2_4
 }:
 
 stdenv.mkDerivation rec {
@@ -51,7 +51,7 @@ stdenv.mkDerivation rec {
     gupnp
     gupnp-av
     gupnp-dlna
-    libsoup
+    libsoup_2_4
   ];
 
   preFixup = ''
diff --git a/pkgs/by-name/en/en-croissant/package.nix b/pkgs/by-name/en/en-croissant/package.nix
index 62acfc4a55bc..6b8ea3e50f11 100644
--- a/pkgs/by-name/en/en-croissant/package.nix
+++ b/pkgs/by-name/en/en-croissant/package.nix
@@ -12,7 +12,7 @@
   makeBinaryWrapper,
 
   openssl,
-  libsoup,
+  libsoup_2_4,
   webkitgtk_4_0,
   gst_all_1,
   apple-sdk_11,
@@ -54,7 +54,7 @@ rustPlatform.buildRustPackage rec {
   buildInputs =
     lib.optionals stdenv.hostPlatform.isLinux [
       openssl
-      libsoup
+      libsoup_2_4
       webkitgtk_4_0
       gst_all_1.gstreamer
       gst_all_1.gst-plugins-base
diff --git a/pkgs/by-name/fo/fondo/package.nix b/pkgs/by-name/fo/fondo/package.nix
index 16fcd734286a..daaeb2b74f9b 100644
--- a/pkgs/by-name/fo/fondo/package.nix
+++ b/pkgs/by-name/fo/fondo/package.nix
@@ -13,7 +13,7 @@
 , gtk3
 , libgee
 , libhandy
-, libsoup
+, libsoup_2_4
 , json-glib
 , glib-networking
 , desktop-file-utils
@@ -49,7 +49,7 @@ stdenv.mkDerivation rec {
     json-glib
     libgee
     libhandy
-    libsoup
+    libsoup_2_4
     pantheon.granite
   ];
 
diff --git a/pkgs/by-name/ga/gamehub/package.nix b/pkgs/by-name/ga/gamehub/package.nix
index 4367de30f5d9..731a8678f2cf 100644
--- a/pkgs/by-name/ga/gamehub/package.nix
+++ b/pkgs/by-name/ga/gamehub/package.nix
@@ -10,7 +10,7 @@
 , gtk3
 , glib-networking
 , libgee
-, libsoup
+, libsoup_2_4
 , json-glib
 , sqlite
 , webkitgtk_4_0
@@ -46,7 +46,7 @@ stdenv.mkDerivation rec {
     json-glib
     libgee
     libmanette
-    libsoup
+    libsoup_2_4
     libXtst
     sqlite
     webkitgtk_4_0
diff --git a/pkgs/by-name/ge/geocode-glib/package.nix b/pkgs/by-name/ge/geocode-glib/package.nix
index c33b2cd6d391..b459ad08f662 100644
--- a/pkgs/by-name/ge/geocode-glib/package.nix
+++ b/pkgs/by-name/ge/geocode-glib/package.nix
@@ -10,7 +10,7 @@
 , docbook-xsl-nons
 , gobject-introspection
 , gnome
-, libsoup
+, libsoup_2_4
 , json-glib
 , glib
 , nixosTests
@@ -45,12 +45,12 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     glib
-    libsoup
+    libsoup_2_4
     json-glib
   ];
 
   mesonFlags = [
-    "-Dsoup2=${lib.boolToString (lib.versionOlder libsoup.version "2.99")}"
+    "-Dsoup2=${lib.boolToString (lib.versionOlder libsoup_2_4.version "2.99")}"
     "-Dinstalled_test_prefix=${placeholder "installedTests"}"
   ];
 
diff --git a/pkgs/by-name/gf/gfbgraph/package.nix b/pkgs/by-name/gf/gfbgraph/package.nix
index b099a2dd10e3..2affe005284c 100644
--- a/pkgs/by-name/gf/gfbgraph/package.nix
+++ b/pkgs/by-name/gf/gfbgraph/package.nix
@@ -6,7 +6,7 @@
 , librest
 , gnome-online-accounts
 , gnome
-, libsoup
+, libsoup_2_4
 , json-glib
 , gobject-introspection
 , gtk-doc
@@ -37,7 +37,7 @@ stdenv.mkDerivation rec {
   ];
 
   propagatedBuildInputs = [
-    libsoup
+    libsoup_2_4
     json-glib
     librest
   ];
diff --git a/pkgs/by-name/gi/gitbutler/package.nix b/pkgs/by-name/gi/gitbutler/package.nix
index c3ee127b2bd9..e6abb70723ce 100644
--- a/pkgs/by-name/gi/gitbutler/package.nix
+++ b/pkgs/by-name/gi/gitbutler/package.nix
@@ -15,7 +15,7 @@
   jq,
   nodejs,
   pkg-config,
-  libsoup,
+  libsoup_2_4,
   moreutils,
   openssl,
   rust,
@@ -70,7 +70,7 @@ rustPlatform.buildRustPackage rec {
     [ openssl ]
     ++ lib.optionals stdenv.hostPlatform.isLinux [
       glib-networking
-      libsoup
+      libsoup_2_4
       webkitgtk_4_0
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin (
diff --git a/pkgs/by-name/gn/gnome-recipes/package.nix b/pkgs/by-name/gn/gnome-recipes/package.nix
index ecc6413fe0f1..09a38f2cc506 100644
--- a/pkgs/by-name/gn/gnome-recipes/package.nix
+++ b/pkgs/by-name/gn/gnome-recipes/package.nix
@@ -11,7 +11,7 @@
 , wrapGAppsHook3
 , gtk3
 , glib
-, libsoup
+, libsoup_2_4
 , gnome-online-accounts
 , librest
 , json-glib
@@ -48,7 +48,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     gtk3
     glib
-    libsoup
+    libsoup_2_4
     gnome-online-accounts
     librest
     json-glib
diff --git a/pkgs/by-name/gp/gpauth/package.nix b/pkgs/by-name/gp/gpauth/package.nix
index a98459bbc0d1..5fb94061db92 100644
--- a/pkgs/by-name/gp/gpauth/package.nix
+++ b/pkgs/by-name/gp/gpauth/package.nix
@@ -2,7 +2,7 @@
   rustPlatform,
   lib,
   fetchFromGitHub,
-  libsoup,
+  libsoup_2_4,
   openssl,
   pkg-config,
   perl,
@@ -28,7 +28,7 @@ rustPlatform.buildRustPackage rec {
     pkg-config
   ];
   buildInputs = [
-    libsoup
+    libsoup_2_4
     openssl
     webkitgtk_4_0
   ];
diff --git a/pkgs/by-name/gt/gthumb/package.nix b/pkgs/by-name/gt/gthumb/package.nix
index f2666b3ee107..4424c109711b 100644
--- a/pkgs/by-name/gt/gthumb/package.nix
+++ b/pkgs/by-name/gt/gthumb/package.nix
@@ -12,7 +12,7 @@
 , libtiff
 , gst_all_1
 , libraw
-, libsoup
+, libsoup_2_4
 , libsecret
 , glib
 , gtk3
@@ -75,7 +75,7 @@ stdenv.mkDerivation rec {
     libraw
     librsvg
     libsecret
-    libsoup
+    libsoup_2_4
     libtiff
     libwebp
     libX11
diff --git a/pkgs/by-name/ha/hardinfo/package.nix b/pkgs/by-name/ha/hardinfo/package.nix
index 462ef09aca04..808a36a015ec 100644
--- a/pkgs/by-name/ha/hardinfo/package.nix
+++ b/pkgs/by-name/ha/hardinfo/package.nix
@@ -1,5 +1,5 @@
 { lib, stdenv, fetchurl, which, pkg-config, gtk2, pcre, glib, libxml2
-, libsoup ? null
+, libsoup_2_4 ? null
 }:
 
 stdenv.mkDerivation rec {
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
   # Not adding 'hostname' command, the build shouldn't depend on what the build
   # host is called.
   nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ which gtk2 pcre glib libxml2 libsoup ];
+  buildInputs = [ which gtk2 pcre glib libxml2 libsoup_2_4 ];
 
   # Fixes '#error You must compile this program without "-O"'
   hardeningDisable = [ "all" ];
diff --git a/pkgs/by-name/hq/hqplayerd/rygel.nix b/pkgs/by-name/hq/hqplayerd/rygel.nix
index a76680dfff8b..bf360c3f8cc1 100644
--- a/pkgs/by-name/hq/hqplayerd/rygel.nix
+++ b/pkgs/by-name/hq/hqplayerd/rygel.nix
@@ -16,7 +16,7 @@
 , gupnp-dlna
 , gst_all_1
 , libgee
-, libsoup
+, libsoup_2_4
 , gtk3
 , libmediaart
 , sqlite
@@ -61,7 +61,7 @@ stdenv.mkDerivation rec {
     gupnp-av
     gupnp-dlna
     libgee
-    libsoup
+    libsoup_2_4
     gtk3
     libmediaart
     sqlite
diff --git a/pkgs/by-name/in/insulator2/package.nix b/pkgs/by-name/in/insulator2/package.nix
index 876f89b4ca1a..ad02d51aecdf 100644
--- a/pkgs/by-name/in/insulator2/package.nix
+++ b/pkgs/by-name/in/insulator2/package.nix
@@ -6,7 +6,7 @@
 , openssl
 , pkg-config
 , freetype
-, libsoup
+, libsoup_2_4
 , gtk3
 , webkitgtk_4_0
 , perl
@@ -85,7 +85,7 @@ stdenv.mkDerivation rec {
     dbus
     openssl.out
     freetype
-    libsoup
+    libsoup_2_4
     gtk3
     webkitgtk_4_0
   ];
diff --git a/pkgs/by-name/in/intune-portal/package.nix b/pkgs/by-name/in/intune-portal/package.nix
index dbd3e3393529..009be9ce46de 100644
--- a/pkgs/by-name/in/intune-portal/package.nix
+++ b/pkgs/by-name/in/intune-portal/package.nix
@@ -8,7 +8,7 @@
 , openssl
 , libsecret
 , webkitgtk_4_0
-, libsoup
+, libsoup_2_4
 , gtk3
 , atk
 , pango
@@ -43,7 +43,7 @@ stdenv.mkDerivation rec {
           openssl
           libsecret
           webkitgtk_4_0
-          libsoup
+          libsoup_2_4
           gtk3
           atk
           glib
diff --git a/pkgs/by-name/li/libchamplain/package.nix b/pkgs/by-name/li/libchamplain/package.nix
index f49d12e639db..fc228f4d6a94 100644
--- a/pkgs/by-name/li/libchamplain/package.nix
+++ b/pkgs/by-name/li/libchamplain/package.nix
@@ -14,7 +14,7 @@
 , sqlite
 , gnome
 , clutter-gtk
-, libsoup
+, libsoup_2_4
 , libsoup_3
 , gobject-introspection /*, libmemphis */
 , withLibsoup3 ? false
@@ -46,7 +46,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     sqlite
-    (if withLibsoup3 then libsoup_3 else libsoup)
+    (if withLibsoup3 then libsoup_3 else libsoup_2_4)
   ];
 
   propagatedBuildInputs = [
diff --git a/pkgs/by-name/li/libepc/package.nix b/pkgs/by-name/li/libepc/package.nix
index 11cc35b2e509..3387e20ce699 100644
--- a/pkgs/by-name/li/libepc/package.nix
+++ b/pkgs/by-name/li/libepc/package.nix
@@ -10,7 +10,7 @@
 , avahi
 , gnutls
 , libuuid
-, libsoup
+, libsoup_2_4
 , gtk3
 , gnome
 }:
@@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
   propagatedBuildInputs = [
     avahi
     gnutls
-    libsoup
+    libsoup_2_4
   ];
 
   enableParallelBuilding = true;
diff --git a/pkgs/by-name/li/libgdata/package.nix b/pkgs/by-name/li/libgdata/package.nix
index 3f7242aedd33..ed706ee9b78c 100644
--- a/pkgs/by-name/li/libgdata/package.nix
+++ b/pkgs/by-name/li/libgdata/package.nix
@@ -16,7 +16,7 @@
 , p11-kit
 , openssl
 , uhttpmock
-, libsoup
+, libsoup_2_4
 }:
 
 stdenv.mkDerivation rec {
@@ -52,7 +52,7 @@ stdenv.mkDerivation rec {
 
   propagatedBuildInputs = [
     glib
-    libsoup
+    libsoup_2_4
     libxml2
     gnome-online-accounts
     json-glib
diff --git a/pkgs/by-name/li/libhttpseverywhere/package.nix b/pkgs/by-name/li/libhttpseverywhere/package.nix
index 80bc73e9a043..50072b6cbef3 100644
--- a/pkgs/by-name/li/libhttpseverywhere/package.nix
+++ b/pkgs/by-name/li/libhttpseverywhere/package.nix
@@ -1,5 +1,5 @@
 { lib, stdenv, fetchurl, pkg-config, meson, ninja, makeFontsConf, vala, fetchpatch
-, gnome, libgee, glib, json-glib, libarchive, libsoup, gobject-introspection }:
+, gnome, libgee, glib, json-glib, libarchive, libsoup_2_4, gobject-introspection }:
 
 let
   pname = "libhttpseverywhere";
@@ -13,7 +13,7 @@ in stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [ vala gobject-introspection meson ninja pkg-config ];
-  buildInputs = [ glib libgee json-glib libsoup libarchive ];
+  buildInputs = [ glib libgee json-glib libsoup_2_4 libarchive ];
 
   patches = [
     # Fixes build with vala >=0.42
diff --git a/pkgs/by-name/li/libxplayer-plparser/package.nix b/pkgs/by-name/li/libxplayer-plparser/package.nix
index 9a1ef21c014e..51358b45bbda 100644
--- a/pkgs/by-name/li/libxplayer-plparser/package.nix
+++ b/pkgs/by-name/li/libxplayer-plparser/package.nix
@@ -6,7 +6,7 @@
 , gobject-introspection
 , gmime3
 , libxml2
-, libsoup
+, libsoup_2_4
 , pkg-config
 }:
 
@@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     gmime3
     libxml2
-    libsoup
+    libsoup_2_4
   ];
 
   meta = with lib; {
diff --git a/pkgs/by-name/li/libzapojit/package.nix b/pkgs/by-name/li/libzapojit/package.nix
index cb7038d5355c..5de315b79457 100644
--- a/pkgs/by-name/li/libzapojit/package.nix
+++ b/pkgs/by-name/li/libzapojit/package.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, pkg-config, glib, intltool, json-glib, librest, libsoup, gnome, gnome-online-accounts, gobject-introspection }:
+{ lib, stdenv, fetchurl, pkg-config, glib, intltool, json-glib, librest, libsoup_2_4, gnome, gnome-online-accounts, gobject-introspection }:
 
 stdenv.mkDerivation rec {
   pname = "libzapojit";
@@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [ pkg-config intltool gobject-introspection ];
-  propagatedBuildInputs = [ glib json-glib librest libsoup gnome-online-accounts ]; # zapojit-0.0.pc
+  propagatedBuildInputs = [ glib json-glib librest libsoup_2_4 gnome-online-accounts ]; # zapojit-0.0.pc
 
   passthru = {
     updateScript = gnome.updateScript {
diff --git a/pkgs/by-name/ma/markets/package.nix b/pkgs/by-name/ma/markets/package.nix
index e24e902abc03..5365dea34609 100644
--- a/pkgs/by-name/ma/markets/package.nix
+++ b/pkgs/by-name/ma/markets/package.nix
@@ -1,7 +1,7 @@
 { lib, stdenv, fetchFromGitHub
 , desktop-file-utils, glib, gtk3, meson, ninja, pkg-config, python3, vala
 , wrapGAppsHook3
-, glib-networking, gobject-introspection, json-glib, libgee, libhandy, libsoup
+, glib-networking, gobject-introspection, json-glib, libgee, libhandy, libsoup_2_4
 }:
 
 stdenv.mkDerivation rec {
@@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
   ];
   buildInputs = [
     glib glib-networking gtk3 json-glib libgee libhandy
-    libsoup
+    libsoup_2_4
   ];
 
   postPatch = ''
diff --git a/pkgs/by-name/me/meteo/package.nix b/pkgs/by-name/me/meteo/package.nix
index e62d4edfe97f..226c8078c64e 100644
--- a/pkgs/by-name/me/meteo/package.nix
+++ b/pkgs/by-name/me/meteo/package.nix
@@ -15,7 +15,7 @@
 , gtk3
 , json-glib
 , libappindicator
-, libsoup
+, libsoup_2_4
 , webkitgtk_4_0
 }:
 
@@ -47,7 +47,7 @@ stdenv.mkDerivation rec {
     gtk3
     json-glib
     libappindicator
-    libsoup
+    libsoup_2_4
     webkitgtk_4_0
   ];
 
diff --git a/pkgs/by-name/mi/midori-unwrapped/package.nix b/pkgs/by-name/mi/midori-unwrapped/package.nix
index 3a2a67035328..74f25b636df0 100644
--- a/pkgs/by-name/mi/midori-unwrapped/package.nix
+++ b/pkgs/by-name/mi/midori-unwrapped/package.nix
@@ -12,7 +12,7 @@
 , webkitgtk_4_0
 , sqlite
 , gsettings-desktop-schemas
-, libsoup
+, libsoup_2_4
 , glib-networking
 , json-glib
 , libarchive
@@ -37,7 +37,7 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
-    (libsoup.override { gnomeSupport = true; })
+    (libsoup_2_4.override { gnomeSupport = true; })
     gcr
     glib-networking
     gsettings-desktop-schemas
diff --git a/pkgs/by-name/mo/mouse-actions-gui/package.nix b/pkgs/by-name/mo/mouse-actions-gui/package.nix
index 7fae4355255b..f0ea612c309b 100644
--- a/pkgs/by-name/mo/mouse-actions-gui/package.nix
+++ b/pkgs/by-name/mo/mouse-actions-gui/package.nix
@@ -14,7 +14,7 @@
   libXtst,
   libevdev,
   gtk3,
-  libsoup,
+  libsoup_2_4,
   webkitgtk_4_0,
 }:
 
@@ -46,7 +46,7 @@ rustPlatform.buildRustPackage rec {
 
     # Tauri deps
     gtk3
-    libsoup
+    libsoup_2_4
     webkitgtk_4_0
   ];
 
diff --git a/pkgs/by-name/os/osm-gps-map/package.nix b/pkgs/by-name/os/osm-gps-map/package.nix
index 0be196597c90..5beaf910e425 100644
--- a/pkgs/by-name/os/osm-gps-map/package.nix
+++ b/pkgs/by-name/os/osm-gps-map/package.nix
@@ -1,4 +1,4 @@
-{ cairo, fetchzip, glib, libsoup, gnome-common, gtk3, gobject-introspection, pkg-config, lib, stdenv }:
+{ cairo, fetchzip, glib, libsoup_2_4, gnome-common, gtk3, gobject-introspection, pkg-config, lib, stdenv }:
 
 stdenv.mkDerivation rec {
   pname = "osm-gps-map";
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     cairo glib
     gtk3
-    libsoup
+    libsoup_2_4
   ];
 
   meta = with lib; {
diff --git a/pkgs/by-name/os/ostree/package.nix b/pkgs/by-name/os/ostree/package.nix
index fd09015f67c7..dff3820b4112 100644
--- a/pkgs/by-name/os/ostree/package.nix
+++ b/pkgs/by-name/os/ostree/package.nix
@@ -12,7 +12,7 @@
 , systemd
 , xz
 , e2fsprogs
-, libsoup
+, libsoup_2_4
 , glib-networking
 , wrapGAppsNoGuiHook
 , gpgme
@@ -72,7 +72,7 @@ in stdenv.mkDerivation rec {
     glib
     systemd
     e2fsprogs
-    libsoup
+    libsoup_2_4
     glib-networking
     gpgme
     fuse3
diff --git a/pkgs/by-name/po/pot/package.nix b/pkgs/by-name/po/pot/package.nix
index 15331dfcef9d..4285db9048c2 100644
--- a/pkgs/by-name/po/pot/package.nix
+++ b/pkgs/by-name/po/pot/package.nix
@@ -15,7 +15,7 @@
   libayatana-appindicator,
   gtk3,
   webkitgtk_4_0,
-  libsoup,
+  libsoup_2_4,
   openssl,
   xdotool,
 }:
@@ -69,7 +69,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     gtk3
-    libsoup
+    libsoup_2_4
     libayatana-appindicator
     openssl
     webkitgtk_4_0
diff --git a/pkgs/by-name/sp/spice-up/package.nix b/pkgs/by-name/sp/spice-up/package.nix
index f8a7f3a7c268..ca99f88fa57b 100644
--- a/pkgs/by-name/sp/spice-up/package.nix
+++ b/pkgs/by-name/sp/spice-up/package.nix
@@ -14,7 +14,7 @@
 , libevdev
 , libgee
 , libgudev
-, libsoup
+, libsoup_2_4
 , pantheon
 }:
 
@@ -45,7 +45,7 @@ stdenv.mkDerivation rec {
     libevdev
     libgee
     libgudev
-    libsoup
+    libsoup_2_4
     pantheon.granite
   ];
 
diff --git a/pkgs/by-name/sq/squirreldisk/package.nix b/pkgs/by-name/sq/squirreldisk/package.nix
index 4ed964773063..d0ea01ba160f 100644
--- a/pkgs/by-name/sq/squirreldisk/package.nix
+++ b/pkgs/by-name/sq/squirreldisk/package.nix
@@ -2,7 +2,7 @@
   dbus,
   openssl,
   freetype,
-  libsoup,
+  libsoup_2_4,
   gtk3,
   webkitgtk_4_0,
   pkg-config,
@@ -66,7 +66,7 @@ in
     '';
 
     nativeBuildInputs = [pkg-config wrapGAppsHook3 copyDesktopItems];
-    buildInputs = [dbus openssl freetype libsoup gtk3 webkitgtk_4_0];
+    buildInputs = [dbus openssl freetype libsoup_2_4 gtk3 webkitgtk_4_0];
 
     # Disable checkPhase, since the project doesn't contain tests
     doCheck = false;
diff --git a/pkgs/by-name/ta/taxi/package.nix b/pkgs/by-name/ta/taxi/package.nix
index 9552afd1a635..2b39d517560a 100644
--- a/pkgs/by-name/ta/taxi/package.nix
+++ b/pkgs/by-name/ta/taxi/package.nix
@@ -6,7 +6,7 @@
 , libgee
 , libhandy
 , libsecret
-, libsoup
+, libsoup_2_4
 , meson
 , ninja
 , nix-update-script
@@ -43,7 +43,7 @@ stdenv.mkDerivation rec {
     libgee
     libhandy
     libsecret
-    libsoup
+    libsoup_2_4
     pantheon.granite
   ];
 
diff --git a/pkgs/by-name/te/telepathy-gabble/package.nix b/pkgs/by-name/te/telepathy-gabble/package.nix
index dc4b11caf0b9..d2e2676af5ad 100644
--- a/pkgs/by-name/te/telepathy-gabble/package.nix
+++ b/pkgs/by-name/te/telepathy-gabble/package.nix
@@ -1,5 +1,5 @@
 { lib, stdenv, fetchurl, pkg-config, libxslt, telepathy-glib, python3, libxml2, dbus-glib, dbus
-, sqlite, libsoup, libnice, gnutls
+, sqlite, libsoup_2_4, libnice, gnutls
 , fetchpatch
 }:
 
@@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
   ];
 
   nativeBuildInputs = [ pkg-config libxslt python3 ];
-  buildInputs = [ libxml2 dbus-glib sqlite libsoup libnice telepathy-glib gnutls ];
+  buildInputs = [ libxml2 dbus-glib sqlite libsoup_2_4 libnice telepathy-glib gnutls ];
 
   nativeCheckInputs = [ dbus ];
 
diff --git a/pkgs/by-name/ti/timezonemap/package.nix b/pkgs/by-name/ti/timezonemap/package.nix
index f2ceb056f25a..de7915b5f67b 100644
--- a/pkgs/by-name/ti/timezonemap/package.nix
+++ b/pkgs/by-name/ti/timezonemap/package.nix
@@ -9,7 +9,7 @@
 , file
 , gobject-introspection
 , json-glib
-, libsoup
+, libsoup_2_4
 }:
 
 stdenv.mkDerivation rec {
@@ -41,7 +41,7 @@ stdenv.mkDerivation rec {
     gtk3
     glib
     json-glib
-    libsoup
+    libsoup_2_4
   ];
 
   configureFlags = [
diff --git a/pkgs/by-name/tr/treedome/package.nix b/pkgs/by-name/tr/treedome/package.nix
index bd355787d487..64b086fd1733 100644
--- a/pkgs/by-name/tr/treedome/package.nix
+++ b/pkgs/by-name/tr/treedome/package.nix
@@ -7,7 +7,7 @@
 , freetype
 , gsettings-desktop-schemas
 , gtk3
-, libsoup
+, libsoup_2_4
 , stdenv
 , yarnConfigHook
 , yarnBuildHook
@@ -95,7 +95,7 @@ rustPlatform.buildRustPackage {
     dbus
     openssl
     freetype
-    libsoup
+    libsoup_2_4
     gtk3
     webkitgtk_4_0
     gsettings-desktop-schemas
diff --git a/pkgs/by-name/tu/tuner/package.nix b/pkgs/by-name/tu/tuner/package.nix
index 8637340f3826..e4834143db8c 100644
--- a/pkgs/by-name/tu/tuner/package.nix
+++ b/pkgs/by-name/tu/tuner/package.nix
@@ -9,7 +9,7 @@
 , itstool
 , wrapGAppsHook3
 , desktop-file-utils
-, libsoup
+, libsoup_2_4
 , json-glib
 , geoclue2
 , geocode-glib
@@ -42,7 +42,7 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
-    libsoup
+    libsoup_2_4
     json-glib
     geoclue2
     geocode-glib
diff --git a/pkgs/by-name/uh/uhttpmock/package.nix b/pkgs/by-name/uh/uhttpmock/package.nix
index 710979057d43..6fcee7fb8d53 100644
--- a/pkgs/by-name/uh/uhttpmock/package.nix
+++ b/pkgs/by-name/uh/uhttpmock/package.nix
@@ -10,7 +10,7 @@
 , gtk-doc
 , docbook-xsl-nons
 , glib
-, libsoup
+, libsoup_2_4
 }:
 
 stdenv.mkDerivation rec {
@@ -42,7 +42,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     glib
-    libsoup
+    libsoup_2_4
   ];
 
   meta = with lib; {
diff --git a/pkgs/by-name/va/valum/package.nix b/pkgs/by-name/va/valum/package.nix
index caf29a2cc027..2602324e8923 100644
--- a/pkgs/by-name/va/valum/package.nix
+++ b/pkgs/by-name/va/valum/package.nix
@@ -1,5 +1,5 @@
 { lib, stdenv, meson, ninja, pkg-config, fetchFromGitHub, glib, vala, ctpl
-, libgee, libsoup, fcgi }:
+, libgee, libsoup_2_4, fcgi }:
 
 stdenv.mkDerivation rec {
   pname = "valum";
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [ meson ninja pkg-config ];
-  buildInputs = [ glib vala ctpl libgee libsoup fcgi ];
+  buildInputs = [ glib vala ctpl libgee libsoup_2_4 fcgi ];
 
   meta = with lib; {
     homepage = "https://github.com/valum-framework/valum";
diff --git a/pkgs/by-name/vi/vimb-unwrapped/package.nix b/pkgs/by-name/vi/vimb-unwrapped/package.nix
index e02e07419ea1..0a629030f210 100644
--- a/pkgs/by-name/vi/vimb-unwrapped/package.nix
+++ b/pkgs/by-name/vi/vimb-unwrapped/package.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, pkg-config, libsoup, webkitgtk_4_0, gtk3, glib-networking
+{ lib, stdenv, fetchFromGitHub, pkg-config, libsoup_2_4, webkitgtk_4_0, gtk3, glib-networking
 , gsettings-desktop-schemas, wrapGAppsHook3
 }:
 
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [ wrapGAppsHook3 pkg-config ];
-  buildInputs = [ gtk3 libsoup webkitgtk_4_0 glib-networking gsettings-desktop-schemas ];
+  buildInputs = [ gtk3 libsoup_2_4 webkitgtk_4_0 glib-networking gsettings-desktop-schemas ];
 
   passthru = {
     inherit gtk3;
diff --git a/pkgs/by-name/xp/xplorer/package.nix b/pkgs/by-name/xp/xplorer/package.nix
index 6af5e5da6cf1..018b5bd3060d 100644
--- a/pkgs/by-name/xp/xplorer/package.nix
+++ b/pkgs/by-name/xp/xplorer/package.nix
@@ -5,7 +5,7 @@
 , fetchYarnDeps
 , freetype
 , gtk3
-, libsoup
+, libsoup_2_4
 , stdenvNoCC
 , yarnConfigHook
 , yarnBuildHook
@@ -74,7 +74,7 @@ rustPlatform.buildRustPackage {
   '';
 
   nativeBuildInputs = [ cmake pkg-config ];
-  buildInputs = [ dbus openssl freetype libsoup gtk3 webkitgtk_4_0 ];
+  buildInputs = [ dbus openssl freetype libsoup_2_4 gtk3 webkitgtk_4_0 ];
 
   checkFlags = [
     # tries to mutate the parent directory
diff --git a/pkgs/desktops/gnome-2/default.nix b/pkgs/desktops/gnome-2/default.nix
index b2316891f942..061e0306b9d5 100644
--- a/pkgs/desktops/gnome-2/default.nix
+++ b/pkgs/desktops/gnome-2/default.nix
@@ -42,7 +42,7 @@ lib.makeScope pkgs.newScope (self: with self; {
   pangomm = throw "gnome2.pangomm has been removed, please use top-level pangomm";
   gtkmm2 = throw "gnome2.gtkmm2 has been removed, please use top-level gtkmm2";
   libcanberra-gtk2 = throw "gnome2.libcanberra-gtk2 has been removed, please use top-level libcanberra-gtk2";
-  libsoup = throw "gnome2.libsoup has been removed, please use top-level libsoup";
+  libsoup = throw "gnome2.libsoup has been removed, please use top-level libsoup_2_4";
   libwnck2 = throw "gnome2.libwnck2 has been removed, please use top-level libwnck2";
   gtk-doc = throw "gnome2.gtk-doc has been removed, please use top-level gtk-doc";
   gnome-doc-utils = throw "gnome2.gnome-doc-utils has been removed, please use top-level gnome-doc-utils";
diff --git a/pkgs/desktops/mate/libmateweather/default.nix b/pkgs/desktops/mate/libmateweather/default.nix
index 4c003c4a9873..68cf463f7594 100644
--- a/pkgs/desktops/mate/libmateweather/default.nix
+++ b/pkgs/desktops/mate/libmateweather/default.nix
@@ -7,7 +7,7 @@
 , glib-networking
 , libxml2
 , gtk3
-, libsoup
+, libsoup_2_4
 , tzdata
 , mateUpdateScript
 }:
@@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
-    libsoup
+    libsoup_2_4
     tzdata
   ];
 
diff --git a/pkgs/desktops/pantheon/apps/elementary-code/default.nix b/pkgs/desktops/pantheon/apps/elementary-code/default.nix
index 5cab3288bd35..29404706ac67 100644
--- a/pkgs/desktops/pantheon/apps/elementary-code/default.nix
+++ b/pkgs/desktops/pantheon/apps/elementary-code/default.nix
@@ -19,7 +19,7 @@
 , libgit2-glib
 , libhandy
 , libpeas
-, libsoup
+, libsoup_2_4
 , vte
 , ctags
 }:
@@ -56,7 +56,7 @@ stdenv.mkDerivation rec {
     libgit2-glib
     libhandy
     libpeas
-    libsoup
+    libsoup_2_4
     vte
   ];
 
diff --git a/pkgs/desktops/pantheon/desktop/wingpanel-indicators/applications-menu/default.nix b/pkgs/desktops/pantheon/desktop/wingpanel-indicators/applications-menu/default.nix
index 12746579c499..c2b6f314f838 100644
--- a/pkgs/desktops/pantheon/desktop/wingpanel-indicators/applications-menu/default.nix
+++ b/pkgs/desktops/pantheon/desktop/wingpanel-indicators/applications-menu/default.nix
@@ -17,7 +17,7 @@
 , elementary-dock
 , bamf
 , switchboard-with-plugs
-, libsoup
+, libsoup_2_4
 , wingpanel
 , zeitgeist
 , bc
@@ -67,7 +67,7 @@ stdenv.mkDerivation rec {
     json-glib
     libgee
     libhandy
-    libsoup
+    libsoup_2_4
     switchboard-with-plugs
     wingpanel
     zeitgeist
diff --git a/pkgs/desktops/pantheon/desktop/wingpanel-indicators/datetime/default.nix b/pkgs/desktops/pantheon/desktop/wingpanel-indicators/datetime/default.nix
index a413498447ba..bd87eef9115d 100644
--- a/pkgs/desktops/pantheon/desktop/wingpanel-indicators/datetime/default.nix
+++ b/pkgs/desktops/pantheon/desktop/wingpanel-indicators/datetime/default.nix
@@ -15,7 +15,7 @@
 , libgee
 , libhandy
 , libxml2
-, libsoup
+, libsoup_2_4
 , elementary-calendar
 }:
 
@@ -52,7 +52,7 @@ stdenv.mkDerivation rec {
     libgee
     libhandy
     libical
-    libsoup
+    libsoup_2_4
     wingpanel
   ];
 
diff --git a/pkgs/desktops/xfce/panel-plugins/xfce4-weather-plugin/default.nix b/pkgs/desktops/xfce/panel-plugins/xfce4-weather-plugin/default.nix
index db7614394cb6..9d8d80fed106 100644
--- a/pkgs/desktops/xfce/panel-plugins/xfce4-weather-plugin/default.nix
+++ b/pkgs/desktops/xfce/panel-plugins/xfce4-weather-plugin/default.nix
@@ -7,7 +7,7 @@
 , gtk3
 , json_c
 , libxml2
-, libsoup
+, libsoup_2_4
 , upower
 , libxfce4ui
 , libxfce4util
@@ -40,7 +40,7 @@ stdenv.mkDerivation rec {
     gtk3
     json_c
     libxml2
-    libsoup
+    libsoup_2_4
     upower
     libxfce4ui
     libxfce4util
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index d51851b2c471..e63f422c123a 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -124461,7 +124461,7 @@ self: {
   "gi-soup" = callPackage
     ({ mkDerivation, base, bytestring, Cabal, containers, gi-gio
      , gi-glib, gi-gobject, haskell-gi, haskell-gi-base
-     , haskell-gi-overloading, libsoup, text, transformers
+     , haskell-gi-overloading, libsoup_2_4, text, transformers
      }:
      mkDerivation {
        pname = "gi-soup";
@@ -124474,15 +124474,15 @@ self: {
          base bytestring containers gi-gio gi-glib gi-gobject haskell-gi
          haskell-gi-base haskell-gi-overloading text transformers
        ];
-       libraryPkgconfigDepends = [ libsoup ];
+       libraryPkgconfigDepends = [ libsoup_2_4 ];
        description = "Libsoup bindings";
        license = lib.licenses.lgpl21Only;
-     }) {inherit (pkgs) libsoup;};
+     }) {inherit (pkgs) libsoup_2_4;};
 
   "gi-soup_3_0_3" = callPackage
     ({ mkDerivation, base, bytestring, Cabal, containers, gi-gio
      , gi-glib, gi-gobject, haskell-gi, haskell-gi-base
-     , haskell-gi-overloading, libsoup, text, transformers
+     , haskell-gi-overloading, libsoup_3, text, transformers
      }:
      mkDerivation {
        pname = "gi-soup";
@@ -124495,11 +124495,11 @@ self: {
          base bytestring containers gi-gio gi-glib gi-gobject haskell-gi
          haskell-gi-base haskell-gi-overloading text transformers
        ];
-       libraryPkgconfigDepends = [ libsoup ];
+       libraryPkgconfigDepends = [ libsoup_3 ];
        description = "Libsoup bindings";
        license = lib.licenses.lgpl21Only;
        hydraPlatforms = lib.platforms.none;
-     }) {inherit (pkgs) libsoup;};
+     }) {inherit (pkgs) libsoup_3;};
 
   "gi-vips" = callPackage
     ({ mkDerivation, base, bytestring, Cabal, containers, gi-glib
@@ -227267,33 +227267,18 @@ self: {
      }) {};
 
   "opencascade-hs" = callPackage
-    ({ mkDerivation, base, resourcet, TKBO, TKBRep, TKDEGLTF, TKDEOBJ
-     , TKDESTEP, TKDESTL, TKernel, TKFillet, TKG2d, TKG3d, TKGeomBase
-     , TKLCAF, TKMath, TKMesh, TKOffset, TKPrim, TKRWMesh, TKService
-     , TKShHealing, TKStd, TKTopAlgo, TKV3d, TKXCAF, TKXSBase
-     }:
+    ({ mkDerivation, base, opencascade-occt, resourcet }:
      mkDerivation {
        pname = "opencascade-hs";
        version = "0.4.0.0";
        sha256 = "1dhasjjhcg54qihcihid69z70l75dn7xsbsd765lsgzc35m1qbrl";
        libraryHaskellDepends = [ base resourcet ];
-       librarySystemDepends = [
-         TKBO TKBRep TKDEGLTF TKDEOBJ TKDESTEP TKDESTL TKernel TKFillet
-         TKG2d TKG3d TKGeomBase TKLCAF TKMath TKMesh TKOffset TKPrim
-         TKRWMesh TKService TKShHealing TKStd TKTopAlgo TKV3d TKXCAF
-         TKXSBase
-       ];
+       librarySystemDepends = [ opencascade-occt ];
        description = "Thin Wrapper for the OpenCASCADE CAD Kernel";
        license = lib.licenses.lgpl21Only;
        hydraPlatforms = lib.platforms.none;
        broken = true;
-     }) {TKBO = null; TKBRep = null; TKDEGLTF = null; TKDEOBJ = null; 
-         TKDESTEP = null; TKDESTL = null; TKFillet = null; TKG2d = null; 
-         TKG3d = null; TKGeomBase = null; TKLCAF = null; TKMath = null; 
-         TKMesh = null; TKOffset = null; TKPrim = null; TKRWMesh = null; 
-         TKService = null; TKShHealing = null; TKStd = null; 
-         TKTopAlgo = null; TKV3d = null; TKXCAF = null; TKXSBase = null; 
-         TKernel = null;};
+     }) {inherit (pkgs) opencascade-occt;};
 
   "opencc" = callPackage
     ({ mkDerivation, base, bytestring, mtl, opencc, text, transformers
@@ -289360,8 +289345,8 @@ self: {
 
   "spike" = callPackage
     ({ mkDerivation, base, containers, directory, filepath, glib
-     , global-variables, gtk, libsoup, mtl, process, random, rosezipper
-     , stm, webkit
+     , global-variables, gtk, libsoup_2_4, mtl, process, random
+     , rosezipper, stm, webkit
      }:
      mkDerivation {
        pname = "spike";
@@ -289373,12 +289358,12 @@ self: {
          base containers directory filepath glib global-variables gtk mtl
          process random rosezipper stm webkit
        ];
-       executablePkgconfigDepends = [ libsoup ];
+       executablePkgconfigDepends = [ libsoup_2_4 ];
        description = "Experimental web browser";
        license = lib.licenses.bsd3;
        hydraPlatforms = lib.platforms.none;
        mainProgram = "spike";
-     }) {inherit (pkgs) libsoup;};
+     }) {inherit (pkgs) libsoup_2_4;};
 
   "spine" = callPackage
     ({ mkDerivation, base }:
diff --git a/pkgs/development/libraries/gsignond/plugins/lastfm.nix b/pkgs/development/libraries/gsignond/plugins/lastfm.nix
index 7f58b4d11ce3..8ba7c0483dc6 100644
--- a/pkgs/development/libraries/gsignond/plugins/lastfm.nix
+++ b/pkgs/development/libraries/gsignond/plugins/lastfm.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitLab, pkg-config, meson, ninja, vala, glib, gsignond, json-glib, libsoup, gobject-introspection }:
+{ lib, stdenv, fetchFromGitLab, pkg-config, meson, ninja, vala, glib, gsignond, json-glib, libsoup_2_4, gobject-introspection }:
 
 stdenv.mkDerivation {
   pname = "gsignond-plugin-lastfm";
@@ -23,7 +23,7 @@ stdenv.mkDerivation {
     glib
     gsignond
     json-glib
-    libsoup
+    libsoup_2_4
   ];
 
   PKG_CONFIG_GSIGNOND_GPLUGINSDIR = "${placeholder "out"}/lib/gsignond/gplugins";
diff --git a/pkgs/development/libraries/gsignond/plugins/oauth.nix b/pkgs/development/libraries/gsignond/plugins/oauth.nix
index 06999b225de1..0261c39a8740 100644
--- a/pkgs/development/libraries/gsignond/plugins/oauth.nix
+++ b/pkgs/development/libraries/gsignond/plugins/oauth.nix
@@ -1,5 +1,5 @@
 { lib, stdenv, fetchFromGitLab, pkg-config, meson, ninja, glib, gsignond, check
-, json-glib, libsoup, gnutls, gtk-doc, docbook_xml_dtd_43, docbook_xml_dtd_45
+, json-glib, libsoup_2_4, gnutls, gtk-doc, docbook_xml_dtd_43, docbook_xml_dtd_45
 , docbook_xsl, glibcLocales, gobject-introspection }:
 
 stdenv.mkDerivation {
@@ -31,7 +31,7 @@ stdenv.mkDerivation {
     gnutls
     gsignond
     json-glib
-    libsoup
+    libsoup_2_4
   ];
 
   LC_ALL = "en_US.UTF-8";
diff --git a/pkgs/development/libraries/gssdp/default.nix b/pkgs/development/libraries/gssdp/default.nix
index a838efc15a70..d3ecb8913947 100644
--- a/pkgs/development/libraries/gssdp/default.nix
+++ b/pkgs/development/libraries/gssdp/default.nix
@@ -9,7 +9,7 @@
 , vala
 , gi-docgen
 , python3
-, libsoup
+, libsoup_2_4
 , glib
 , gnome
 , gssdp-tools
@@ -56,7 +56,7 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
-    libsoup
+    libsoup_2_4
   ];
 
   propagatedBuildInputs = [
diff --git a/pkgs/development/libraries/gupnp/default.nix b/pkgs/development/libraries/gupnp/default.nix
index 5fa0df314274..4835047a3edd 100644
--- a/pkgs/development/libraries/gupnp/default.nix
+++ b/pkgs/development/libraries/gupnp/default.nix
@@ -13,7 +13,7 @@
 , docbook_xml_dtd_45
 , glib
 , gssdp
-, libsoup
+, libsoup_2_4
 , libxml2
 , libuuid
 , gnome
@@ -75,7 +75,7 @@ stdenv.mkDerivation rec {
   propagatedBuildInputs = [
     glib
     gssdp
-    libsoup
+    libsoup_2_4
     libxml2
   ];
 
diff --git a/pkgs/development/libraries/libgrss/default.nix b/pkgs/development/libraries/libgrss/default.nix
index c6de97101be8..d2ac5a83602a 100644
--- a/pkgs/development/libraries/libgrss/default.nix
+++ b/pkgs/development/libraries/libgrss/default.nix
@@ -1,5 +1,5 @@
 { lib, stdenv, fetchurl, fetchpatch, pkg-config, vala, gobject-introspection, gtk-doc
-, docbook_xsl, docbook_xml_dtd_412, glib, libxml2, libsoup, gnome, buildPackages
+, docbook_xsl, docbook_xml_dtd_412, glib, libxml2, libsoup_2_4, gnome, buildPackages
 , Foundation, AppKit
 }:
 
@@ -35,7 +35,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     glib
     libxml2
-    libsoup
+    libsoup_2_4
   ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
     Foundation
     AppKit
diff --git a/pkgs/development/libraries/librest/default.nix b/pkgs/development/libraries/librest/default.nix
index de0ff52f1e1b..22e530959105 100644
--- a/pkgs/development/libraries/librest/default.nix
+++ b/pkgs/development/libraries/librest/default.nix
@@ -3,7 +3,7 @@
 , fetchurl
 , pkg-config
 , glib
-, libsoup
+, libsoup_2_4
 , libxml2
 , gobject-introspection
 , gtk-doc
@@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
 
   propagatedBuildInputs = [
     glib
-    libsoup
+    libsoup_2_4
     libxml2
   ];
 
diff --git a/pkgs/development/tools/devpod/default.nix b/pkgs/development/tools/devpod/default.nix
index 2236d27be2b3..4d4efc7b3608 100644
--- a/pkgs/development/tools/devpod/default.nix
+++ b/pkgs/development/tools/devpod/default.nix
@@ -9,7 +9,7 @@
 , installShellFiles
 , jq
 , libayatana-appindicator
-, libsoup
+, libsoup_2_4
 , makeDesktopItem
 , mkYarnPackage
 , openssl
@@ -141,7 +141,7 @@ rec {
       ];
 
       buildInputs = [
-        libsoup
+        libsoup_2_4
         openssl
       ] ++ lib.optionals stdenv.hostPlatform.isLinux [
         gtk3
diff --git a/pkgs/development/tools/flatpak-builder/default.nix b/pkgs/development/tools/flatpak-builder/default.nix
index 8d01cbeb5db8..ae3c3ce32192 100644
--- a/pkgs/development/tools/flatpak-builder/default.nix
+++ b/pkgs/development/tools/flatpak-builder/default.nix
@@ -32,7 +32,7 @@
 , gnutar
 , json-glib
 , libcap
-, libsoup
+, libsoup_2_4
 , libyaml
 , ostree
 , patch
@@ -104,7 +104,7 @@ stdenv.mkDerivation (finalAttrs: {
     glib
     json-glib
     libcap
-    libsoup
+    libsoup_2_4
     libxml2
     libyaml
     ostree
diff --git a/pkgs/games/heroic/fhsenv.nix b/pkgs/games/heroic/fhsenv.nix
index 9f3cdb067fde..f5b746938845 100644
--- a/pkgs/games/heroic/fhsenv.nix
+++ b/pkgs/games/heroic/fhsenv.nix
@@ -112,7 +112,7 @@ buildFHSEnv {
       libpulseaudio
       libselinux
       libsndfile
-      libsoup
+      libsoup_2_4
       libtheora
       libtiff
       libunwind
diff --git a/pkgs/tools/networking/networkmanager/default.nix b/pkgs/tools/networking/networkmanager/default.nix
index fbc7ec0857b5..fa91b2c64dca 100644
--- a/pkgs/tools/networking/networkmanager/default.nix
+++ b/pkgs/tools/networking/networkmanager/default.nix
@@ -27,7 +27,7 @@
 , openresolv
 , libndp
 , newt
-, libsoup
+, libsoup_2_4
 , ethtool
 , gnused
 , iputils
@@ -152,7 +152,7 @@ stdenv.mkDerivation rec {
     modemmanager
     readline
     newt
-    libsoup
+    libsoup_2_4
     jansson
     dbus # used to get directory paths with pkg-config during configuration
   ];
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 61f8f88d0745..e1d9ed62d477 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -654,6 +654,7 @@ mapAliases {
   librewolf-wayland = librewolf; # Added 2022-11-15
   libseat = throw "'libseat' has been renamed to/replaced by 'seatd'"; # Converted to throw 2024-10-17
   libsForQt515 = libsForQt5; # Added 2022-11-24
+  libsoup = lib.warnOnInstantiate "‘libsoup’ has been renamed to ‘libsoup_2_4’" libsoup_2_4; # Added 2024-12-02
   libstdcxx5 = throw "libstdcxx5 is severly outdated and has been removed"; # Added 2024-11-24
   libtensorflow-bin = libtensorflow; # Added 2022-09-25
   libtorrentRasterbar = throw "'libtorrentRasterbar' has been renamed to/replaced by 'libtorrent-rasterbar'"; # Converted to throw 2024-10-17
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8c7e272bba8c..c173f7ca026e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9143,7 +9143,7 @@ with pkgs;
   geoclue2-with-demo-agent = geoclue2.override { withDemoAgent = true; };
 
   geocode-glib_2 = geocode-glib.override {
-    libsoup = libsoup_3;
+    libsoup_2_4 = libsoup_3;
   };
 
   geoipWithDatabase = makeOverridable (callPackage ../development/libraries/geoip) {
@@ -10044,7 +10044,7 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Carbon AudioToolbox;
   };
 
-  libsoup = callPackage ../development/libraries/libsoup { };
+  libsoup_2_4 = callPackage ../development/libraries/libsoup { };
 
   libsoup_3 = callPackage ../development/libraries/libsoup/3.x.nix { };
 
@@ -11073,6 +11073,7 @@ with pkgs;
 
   webkitgtk_4_0 = callPackage ../development/libraries/webkitgtk {
     harfbuzz = harfbuzzFull;
+    libsoup = libsoup_2_4;
     inherit (gst_all_1) gst-plugins-base gst-plugins-bad;
     inherit (darwin) apple_sdk;
   };
diff --git a/pkgs/top-level/pkg-config/pkg-config-data.json b/pkgs/top-level/pkg-config/pkg-config-data.json
index 4c2286a47e90..60981baa69cf 100644
--- a/pkgs/top-level/pkg-config/pkg-config-data.json
+++ b/pkgs/top-level/pkg-config/pkg-config-data.json
@@ -578,7 +578,7 @@
     },
     "libsoup-gnome-2.4": {
       "attrPath": [
-        "libsoup"
+        "libsoup_2_4"
       ]
     },
     "libssh2": {
