From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] pulseaudio: rewrite
Date: Fri, 04 Oct 2024 02:18:12 +0000
Message-ID: <346301.patch.a4204272b5fd@nixpkgs.nixlore.dev>
In-Reply-To: <346301@nixpkgs.nixlore.dev>
References: <346301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346301/commits/a4204272b5fdd5d778af11d465d111e82723d11b
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- finalAttrs
- reorder input arg list
- reorder meta
---
 pkgs/by-name/pu/pulseaudio/package.nix | 123 +++++++++++--------------
 1 file changed, 54 insertions(+), 69 deletions(-)

diff --git a/pkgs/by-name/pu/pulseaudio/package.nix b/pkgs/by-name/pu/pulseaudio/package.nix
index 2aac83429826..6dc15daa06e4 100644
--- a/pkgs/by-name/pu/pulseaudio/package.nix
+++ b/pkgs/by-name/pu/pulseaudio/package.nix
@@ -1,67 +1,54 @@
 {
   lib,
-  stdenv,
+  alsa-lib,
+  avahi,
+  bluez5,
+  check,
+  darwin,
+  dbus,
+  dconf,
+  fetchpatch2,
   fetchurl,
-  pkg-config,
+  fftwFloat,
+  glib,
+  gst_all_1,
+  libasyncns,
+  libcap,
+  libintl,
+  libjack2,
   libsndfile,
   libtool,
+  lirc,
+  m4,
   makeWrapper,
+  meson,
+  ninja,
+  nixosTests,
+  openssl,
   perlPackages,
-  xorg,
-  libcap,
-  alsa-lib,
-  glib,
-  dconf,
-  avahi,
-  libjack2,
-  libasyncns,
-  lirc,
-  dbus,
+  pkg-config,
   sbc,
-  bluez5,
-  udev,
-  openssl,
-  fftwFloat,
   soxr,
   speexdsp,
+  stdenv,
   systemd,
+  udev,
   webrtc-audio-processing_1,
-  gst_all_1,
-  check,
-  libintl,
-  meson,
-  ninja,
-  m4,
   wrapGAppsHook3,
-  fetchpatch2,
-  nixosTests,
-
-  x11Support ? false,
-
-  useSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,
-
-  # Whether to support the JACK sound system as a backend.
-  jackaudioSupport ? false,
-
-  # Whether to build the OSS wrapper ("padsp").
-  ossWrapper ? true,
-
+  xorg,
+  # Boolean flags
+  advancedBluetoothCodecs ? false,
   airtunesSupport ? false,
-
+  alsaSupport ? stdenv.hostPlatform.isLinux,
   bluetoothSupport ? stdenv.hostPlatform.isLinux,
-  advancedBluetoothCodecs ? false,
-
+  jackaudioSupport ? false, # Whether to support the JACK sound system as a backend
+  libOnly ? false, # Whether to build only the library
+  ossWrapper ? true, # Whether to build the OSS wrapper ("padsp")
   remoteControlSupport ? false,
-
-  zeroconfSupport ? false,
-
-  alsaSupport ? stdenv.hostPlatform.isLinux,
   udevSupport ? stdenv.hostPlatform.isLinux,
-
-  # Whether to build only the library.
-  libOnly ? false,
-
-  darwin,
+  useSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,
+  x11Support ? false,
+  zeroconfSupport ? false,
 }:
 
 let
@@ -72,12 +59,12 @@ let
     CoreAudio
     ;
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "${lib.optionalString libOnly "lib"}pulseaudio";
   version = "17.0";
 
   src = fetchurl {
-    url = "http://freedesktop.org/software/pulseaudio/releases/pulseaudio-${version}.tar.xz";
+    url = "http://freedesktop.org/software/pulseaudio/releases/pulseaudio-${finalAttrs.version}.tar.xz";
     hash = "sha256-BTeU1mcaPjl9hJ5HioC4KmPLnYyilr01tzMXu1zrh7U=";
   };
 
@@ -117,7 +104,7 @@ stdenv.mkDerivation rec {
     ]
     ++ lib.optionals stdenv.hostPlatform.isLinux [ glib ]
     # gstreamer plugin discovery requires wrapping
-    ++ lib.optional (bluetoothSupport && advancedBluetoothCodecs) wrapGAppsHook3;
+    ++ lib.optionals (bluetoothSupport && advancedBluetoothCodecs) [ wrapGAppsHook3 ];
 
   propagatedBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ libcap ];
 
@@ -146,7 +133,7 @@ stdenv.mkDerivation rec {
         libasyncns
         webrtc-audio-processing_1
       ]
-      ++ lib.optional jackaudioSupport libjack2
+      ++ lib.optionals jackaudioSupport [ libjack2 ]
       ++ lib.optionals x11Support [
         xorg.libICE
         xorg.libSM
@@ -154,12 +141,12 @@ stdenv.mkDerivation rec {
         xorg.libXi
         xorg.libXtst
       ]
-      ++ lib.optional useSystemd systemd
+      ++ lib.optionals useSystemd [ systemd ]
       ++ lib.optionals stdenv.hostPlatform.isLinux [
         alsa-lib
         udev
       ]
-      ++ lib.optional airtunesSupport openssl
+      ++ lib.optionals airtunesSupport [ openssl ]
       ++ lib.optionals bluetoothSupport [
         bluez5
         sbc
@@ -175,8 +162,8 @@ stdenv.mkDerivation rec {
             ;
         }
       )
-      ++ lib.optional remoteControlSupport lirc
-      ++ lib.optional zeroconfSupport avahi
+      ++ lib.optionals remoteControlSupport [ lirc ]
+      ++ lib.optionals zeroconfSupport [ avahi ]
     );
 
   mesonFlags =
@@ -229,6 +216,7 @@ stdenv.mkDerivation rec {
 
   # tests fail on Darwin because of timeouts
   doCheck = !stdenv.hostPlatform.isDarwin;
+
   preCheck = ''
     export HOME=$(mktemp -d)
   '';
@@ -249,7 +237,7 @@ stdenv.mkDerivation rec {
   preFixup =
     lib.optionalString (stdenv.hostPlatform.isLinux && (stdenv.hostPlatform == stdenv.buildPlatform)) ''
       wrapProgram $out/libexec/pulse/gsettings-helper \
-       --prefix XDG_DATA_DIRS : "$out/share/gsettings-schemas/${pname}-${version}" \
+       --prefix XDG_DATA_DIRS : "$out/share/gsettings-schemas/${finalAttrs.pname}-${finalAttrs.version}" \
        --prefix GIO_EXTRA_MODULES : "${lib.getLib dconf}/lib/gio/modules"
     ''
     # add .so symlinks for modules to be found under macOS
@@ -279,23 +267,20 @@ stdenv.mkDerivation rec {
   };
 
   meta = {
-    description = "Sound server for POSIX and Win32 systems";
     homepage = "http://www.pulseaudio.org/";
+    description = "Sound server for POSIX and Win32 systems";
+    longDescription = ''
+      PulseAudio is a sound server for POSIX and Win32 systems.  A sound server
+      is basically a proxy for your sound applications.  It allows you to do
+      advanced operations on your sound data as it passes between your
+      application and your hardware.  Things like transferring the audio to a
+      different machine, changing the sample format or channel count and mixing
+      several sounds into one are easily achieved using a sound server.
+    '';
     license = lib.licenses.lgpl2Plus;
     maintainers = with lib.maintainers; [ lovek323 ];
     platforms = lib.platforms.unix;
-
     # https://gitlab.freedesktop.org/pulseaudio/pulseaudio/-/issues/1089
     badPlatforms = [ lib.systems.inspect.platformPatterns.isStatic ];
-
-    longDescription = ''
-      PulseAudio is a sound server for POSIX and Win32 systems.  A
-      sound server is basically a proxy for your sound applications.
-      It allows you to do advanced operations on your sound data as it
-      passes between your application and your hardware.  Things like
-      transferring the audio to a different machine, changing the
-      sample format or channel count and mixing several sounds into
-      one are easily achieved using a sound server.
-    '';
   };
-}
+})
