From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vlc: a huge refactor
Date: Wed, 27 Mar 2024 22:29:17 +0000
Message-ID: <299600.patch.125be154a176@nixpkgs.nixlore.dev>
In-Reply-To: <299600@nixpkgs.nixlore.dev>
References: <299600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299600/commits/125be154a176a524bd707dfb6532e69c3fb3389e
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- New Boolean selectors
  - To bring a bit more granularity.
- Reorder according to nixpkgs-hammering guides
- use lib.enable* functions
- strictDeps
- version test
- meta
  - longDescription
  - mainProgram
---
 pkgs/by-name/vl/vlc/package.nix | 318 +++++++++++++++++---------------
 1 file changed, 170 insertions(+), 148 deletions(-)

diff --git a/pkgs/by-name/vl/vlc/package.nix b/pkgs/by-name/vl/vlc/package.nix
index 7c8b1e646985..a19b04727ea5 100644
--- a/pkgs/by-name/vl/vlc/package.nix
+++ b/pkgs/by-name/vl/vlc/package.nix
@@ -1,106 +1,110 @@
-{ lib
-, SDL
-, SDL_image
-, a52dec
-, alsa-lib
-, autoreconfHook
-, avahi
-, curl
-, dbus
-, faad2
-, fetchpatch
-, fetchurl
-, ffmpeg
-, flac
-, fluidsynth
-, freefont_ttf
-, freetype
-, fribidi
-, genericUpdater
-, gnutls
-, libSM
-, libXext
-, libXinerama
-, libXpm
-, libXv
-, libXvMC
-, libarchive
-, libass
-, libbluray
-, libcaca
-, libcddb
-, libdc1394
-, libdvbpsi
-, libdvdnav
-, libebml
-, libgcrypt
-, libgpg-error
-, libjack2
-, libkate
-, libmad
-, libmatroska
-, libmicrodns
-, libmodplug
-, libmtp
-, liboggz
-, libopus
-, libplacebo_5
-, libpulseaudio
-, libraw1394
-, librsvg
-, libsForQt5
-, libsamplerate
-, libspatialaudio
-, libssh2
-, libtheora
-, libtiger
-, libupnp
-, libv4l
-, libva
-, libvdpau
-, libvorbis
-, libxml2
-, live555
-, lua5
-, mpeg2dec
-, ncurses
-, perl
-, pkg-config
-, pkgsBuildBuild
-, protobuf
-, removeReferencesTo
-, samba
-, schroedinger
-, speex
-, srt
-, stdenv
-, systemd
-, taglib
-, unzip
-, wayland
-, wayland-protocols
-, wrapGAppsHook3
-, writeShellScript
-, xcbutilkeysyms
-, zlib
-
-, chromecastSupport ? true
-, jackSupport ? false
-, onlyLibVLC ? false
-, skins2Support ? !onlyLibVLC
-, waylandSupport ? true
-, withQt5 ? true
+{
+  lib,
+  SDL,
+  SDL_image,
+  a52dec,
+  alsa-lib,
+  autoreconfHook,
+  avahi,
+  curl,
+  dbus,
+  faad2,
+  fetchpatch,
+  fetchurl,
+  ffmpeg,
+  flac,
+  fluidsynth,
+  freefont_ttf,
+  freetype,
+  fribidi,
+  genericUpdater,
+  gnutls,
+  libSM,
+  libXext,
+  libXinerama,
+  libXpm,
+  libXv,
+  libXvMC,
+  libarchive,
+  libass,
+  libbluray,
+  libcaca,
+  libcddb,
+  libdc1394,
+  libdvbpsi,
+  libdvdnav,
+  libebml,
+  libgcrypt,
+  libgpg-error,
+  libjack2,
+  libkate,
+  libmad,
+  libmatroska,
+  libmicrodns,
+  libmodplug,
+  libmtp,
+  liboggz,
+  libopus,
+  libplacebo_5,
+  libpulseaudio,
+  libraw1394,
+  librsvg,
+  libsForQt5,
+  libsamplerate,
+  libspatialaudio,
+  libssh2,
+  libtheora,
+  libtiger,
+  libupnp,
+  libv4l,
+  libva,
+  libvdpau,
+  libvorbis,
+  libxml2,
+  live555,
+  lua5,
+  mpeg2dec,
+  ncurses,
+  perl,
+  pkg-config,
+  pkgsBuildBuild,
+  protobuf,
+  removeReferencesTo,
+  samba,
+  schroedinger,
+  speex,
+  srt,
+  stdenv,
+  systemd,
+  taglib,
+  testers,
+  unzip,
+  wayland,
+  wayland-protocols,
+  wrapGAppsHook3,
+  writeShellScript,
+  xcbutilkeysyms,
+  zlib,
+  # Boolean flags
+  enableLive555 ? (!stdenv.hostPlatform.isAarch && !onlyLibVLC),
+  chromecastSupport ? true,
+  enableLibmicrodns ? chromecastSupport,
+  enableProtobuf ? chromecastSupport,
+  enableSystemd ? true,
+  enableVdpau ? true,
+  jackSupport ? false,
+  onlyLibVLC ? false,
+  skins2Support ? !onlyLibVLC,
+  waylandSupport ? true,
+  withQt5 ? true,
 }:
 
 # chromecastSupport requires TCP port 8010 to be open for it to work.
 # If your firewall is enabled, make sure to have something like:
 #   networking.firewall.allowedTCPPorts = [ 8010 ];
 
-let
-  inherit (lib) optionalString optionals;
-in
 stdenv.mkDerivation (finalAttrs: {
-  pname = "${optionalString onlyLibVLC "lib"}vlc";
+  pname = "${lib.optionalString onlyLibVLC "lib"}vlc";
   version = "3.0.21";
 
   src = fetchurl {
@@ -117,9 +121,9 @@ stdenv.mkDerivation (finalAttrs: {
     unzip
     wrapGAppsHook3
   ]
-  ++ optionals chromecastSupport [ protobuf ]
-  ++ optionals withQt5 [ libsForQt5.wrapQtAppsHook ]
-  ++ optionals waylandSupport [
+  ++ lib.optionals enableProtobuf [ protobuf ]
+  ++ lib.optionals withQt5 [ libsForQt5.wrapQtAppsHook ]
+  ++ lib.optionals waylandSupport [
     wayland
     wayland-protocols
   ];
@@ -175,7 +179,6 @@ stdenv.mkDerivation (finalAttrs: {
     libupnp
     libv4l
     libva
-    libvdpau
     libvorbis
     libxml2
     lua5
@@ -185,36 +188,29 @@ stdenv.mkDerivation (finalAttrs: {
     schroedinger
     speex
     srt
-    systemd
     taglib
     xcbutilkeysyms
     zlib
   ]
-  ++ optionals (!stdenv.hostPlatform.isAarch && !onlyLibVLC) [ live555 ]
-  ++ optionals jackSupport [ libjack2 ]
-  ++ optionals chromecastSupport [ libmicrodns protobuf ]
-  ++ optionals skins2Support [
+  ++ lib.optionals enableLibmicrodns [ libmicrodns ]
+  ++ lib.optionals enableLive555 [ live555 ]
+  ++ lib.optionals enableProtobuf [ protobuf ]
+  ++ lib.optionals enableSystemd [ systemd ]
+  ++ lib.optionals enableVdpau [ libvdpau ]
+  ++ lib.optionals jackSupport [ libjack2 ]
+  ++ lib.optionals skins2Support [
     freetype
     libXext
     libXinerama
     libXpm
   ]
-  ++ optionals waylandSupport [ wayland wayland-protocols ]
-  ++ optionals withQt5 (with libsForQt5; [
+  ++ lib.optionals waylandSupport [ wayland wayland-protocols ]
+  ++ lib.optionals withQt5 (with libsForQt5; [
     qtbase
     qtsvg
     qtx11extras
   ])
-  ++ optionals (waylandSupport && withQt5) [ libsForQt5.qtwayland ];
-
-  env = {
-    # vlc depends on a c11-gcc wrapper script which we don't have so we need to
-    # set the path to the compiler
-    BUILDCC = "${pkgsBuildBuild.stdenv.cc}/bin/gcc";
-    PKG_CONFIG_WAYLAND_SCANNER_WAYLAND_SCANNER = "wayland-scanner";
-  } // lib.optionalAttrs (!stdenv.hostPlatform.isAarch) {
-    LIVE555_PREFIX = live555;
-  };
+  ++ lib.optionals (waylandSupport && withQt5) [ libsForQt5.qtwayland ];
 
   patches = [
     # patch to build with recent live555
@@ -225,6 +221,40 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
+  # Most of the libraries are auto-detected so we don't need to set a bunch of
+  # flags here
+  configureFlags = [
+    (lib.enableFeature true "srt") # Explicit enable srt to ensure the patch is applied.
+    (lib.withFeatureAs true "kde-solid" "$out/share/apps/solid/actions")
+    (lib.enableFeature (!onlyLibVLC) "vlc")
+    (lib.enableFeature chromecastSupport "chromecast")
+    (lib.enableFeature chromecastSupport "sout")
+    (lib.enableFeature enableLibmicrodns "microdns")
+    (lib.enableFeature skins2Support "skins2")
+    (lib.enableFeature waylandSupport "wayland")
+  ];
+
+  env = {
+    # vlc depends on a c11-gcc wrapper script which we don't have so we need to
+    # set the path to the compiler
+    BUILDCC = "${pkgsBuildBuild.stdenv.cc}/bin/gcc";
+    PKG_CONFIG_WAYLAND_SCANNER_WAYLAND_SCANNER = "wayland-scanner";
+  } // lib.optionalAttrs enableLive555 {
+    LIVE555_PREFIX = live555;
+  };
+
+  # to prevent double wrapping of Qtwrap and Gwrap
+  dontWrapGApps = true;
+
+  enableParallelBuilding = true;
+
+  # fails on high core machines
+  # ld: cannot find -lvlc_vdpau: No such file or directory
+  # https://code.videolan.org/videolan/vlc/-/issues/27338
+  enableParallelInstalling = false;
+
+  strictDeps = true;
+
   postPatch = ''
     substituteInPlace modules/text_renderer/freetype/platform_fonts.h \
       --replace \
@@ -239,35 +269,11 @@ stdenv.mkDerivation (finalAttrs: {
         --replace $'.luac \\\n' $'.lua \\\n'
   '';
 
-  enableParallelBuilding = true;
-
-  dontWrapGApps = true; # to prevent double wrapping of Qtwrap and Gwrap
-
-  # Most of the libraries are auto-detected so we don't need to set a bunch of
-  # "--enable-foo" flags here
-  configureFlags = [
-    "--enable-srt" # Explicit enable srt to ensure the patch is applied.
-    "--with-kde-solid=$out/share/apps/solid/actions"
-  ]
-  ++ optionals onlyLibVLC [ "--disable-vlc" ]
-  ++ optionals skins2Support [ "--enable-skins2" ]
-  ++ optionals waylandSupport [ "--enable-wayland" ]
-  ++ optionals chromecastSupport [
-    "--enable-sout"
-    "--enable-chromecast"
-    "--enable-microdns"
-  ];
-
   # Remove runtime dependencies on libraries
   postConfigure = ''
     sed -i 's|^#define CONFIGURE_LINE.*$|#define CONFIGURE_LINE "<removed>"|g' config.h
   '';
 
-  # fails on high core machines
-  # ld: cannot find -lvlc_vdpau: No such file or directory
-  # https://code.videolan.org/videolan/vlc/-/issues/27338
-  enableParallelInstalling = false;
-
   # Add missing SOFA files
   # Given in EXTRA_DIST, but not in install-data target
   postInstall = ''
@@ -287,21 +293,37 @@ stdenv.mkDerivation (finalAttrs: {
   # should be the same as pkgsBuildBuild.qt5.qttranslations.
   postFixup = ''
     find $out/lib/vlc/plugins -exec touch -d @1 '{}' ';'
-    ${if stdenv.buildPlatform.canExecute stdenv.hostPlatform then "$out" else pkgsBuildBuild.libvlc}/lib/vlc/vlc-cache-gen $out/vlc/plugins
-  '' + optionalString withQt5 ''
+    ${if stdenv.buildPlatform.canExecute stdenv.hostPlatform
+      then "$out"
+      else pkgsBuildBuild.libvlc}/lib/vlc/vlc-cache-gen $out/vlc/plugins
+  '' + lib.optionalString withQt5 ''
     remove-references-to -t "${libsForQt5.qtbase.dev}" $out/lib/vlc/plugins/gui/libqt_plugin.so
   '';
 
-  passthru.updateScript = genericUpdater {
-    versionLister = writeShellScript "vlc-versionLister" ''
-      ${curl}/bin/curl -s https://get.videolan.org/vlc/ | sed -En 's/^.*href="([0-9]+(\.[0-9]+)+)\/".*$/\1/p'
-    '';
+  passthru = {
+    tests = {
+      version = testers.testVersion {
+        package = finalAttrs.finalPackage;
+      };
+    };
+    updateScript = genericUpdater {
+      versionLister = writeShellScript "vlc-versionLister" ''
+        ${lib.getExe curl} -s https://get.videolan.org/vlc/ | \
+          sed -En 's/^.*href="([0-9]+(\.[0-9]+)+)\/".*$/\1/p'
+      '';
+    };
   };
 
   meta = {
-    description = "Cross-platform media player and streaming server";
     homepage = "https://www.videolan.org/vlc/";
+    description = "Cross-platform media player and streaming server";
+    longDescription = ''
+      VLC is a free and open source cross-platform multimedia player and
+      framework that plays most multimedia files as well as DVDs, Audio CDs,
+      VCDs, and various streaming protocols.
+    '';
     license = lib.licenses.lgpl21Plus;
+    mainProgram = "vlc";
     maintainers = with lib.maintainers; [ AndersonTorres alois31 ];
     platforms = lib.platforms.linux;
   };
