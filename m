From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] pulseaudio: nixfmt-rfc-style
Date: Fri, 04 Oct 2024 02:18:11 +0000
Message-ID: <346301.patch.fb70fd710d86@nixpkgs.nixlore.dev>
In-Reply-To: <346301@nixpkgs.nixlore.dev>
References: <346301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346301/commits/fb70fd710d86b5413c9f634237346500c4aafbac
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/pulseaudio/package.nix | 340 ++++++++++++++++---------
 1 file changed, 215 insertions(+), 125 deletions(-)

diff --git a/pkgs/by-name/pu/pulseaudio/package.nix b/pkgs/by-name/pu/pulseaudio/package.nix
index 0df2e1630620..2aac83429826 100644
--- a/pkgs/by-name/pu/pulseaudio/package.nix
+++ b/pkgs/by-name/pu/pulseaudio/package.nix
@@ -1,44 +1,76 @@
-{ lib, stdenv, fetchurl, pkg-config
-, libsndfile, libtool, makeWrapper, perlPackages
-, xorg, libcap, alsa-lib, glib, dconf
-, avahi, libjack2, libasyncns, lirc, dbus
-, sbc, bluez5, udev, openssl, fftwFloat
-, soxr, speexdsp, systemd, webrtc-audio-processing_1
-, gst_all_1
-, check, libintl, meson, ninja, m4, wrapGAppsHook3
-, fetchpatch2
-, nixosTests
+{
+  lib,
+  stdenv,
+  fetchurl,
+  pkg-config,
+  libsndfile,
+  libtool,
+  makeWrapper,
+  perlPackages,
+  xorg,
+  libcap,
+  alsa-lib,
+  glib,
+  dconf,
+  avahi,
+  libjack2,
+  libasyncns,
+  lirc,
+  dbus,
+  sbc,
+  bluez5,
+  udev,
+  openssl,
+  fftwFloat,
+  soxr,
+  speexdsp,
+  systemd,
+  webrtc-audio-processing_1,
+  gst_all_1,
+  check,
+  libintl,
+  meson,
+  ninja,
+  m4,
+  wrapGAppsHook3,
+  fetchpatch2,
+  nixosTests,
 
-, x11Support ? false
+  x11Support ? false,
 
-, useSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd
+  useSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,
 
-, # Whether to support the JACK sound system as a backend.
-  jackaudioSupport ? false
+  # Whether to support the JACK sound system as a backend.
+  jackaudioSupport ? false,
 
-, # Whether to build the OSS wrapper ("padsp").
-  ossWrapper ? true
+  # Whether to build the OSS wrapper ("padsp").
+  ossWrapper ? true,
 
-, airtunesSupport ? false
+  airtunesSupport ? false,
 
-, bluetoothSupport ? stdenv.hostPlatform.isLinux
-, advancedBluetoothCodecs ? false
+  bluetoothSupport ? stdenv.hostPlatform.isLinux,
+  advancedBluetoothCodecs ? false,
 
-, remoteControlSupport ? false
+  remoteControlSupport ? false,
 
-, zeroconfSupport ? false
+  zeroconfSupport ? false,
 
-, alsaSupport ? stdenv.hostPlatform.isLinux
-, udevSupport ? stdenv.hostPlatform.isLinux
+  alsaSupport ? stdenv.hostPlatform.isLinux,
+  udevSupport ? stdenv.hostPlatform.isLinux,
 
-, # Whether to build only the library.
-  libOnly ? false
+  # Whether to build only the library.
+  libOnly ? false,
 
-, darwin
+  darwin,
 }:
 
 let
-  inherit (darwin.apple_sdk.frameworks) CoreServices AudioUnit Cocoa CoreAudio;
+  inherit (darwin.apple_sdk.frameworks)
+    CoreServices
+    AudioUnit
+    Cocoa
+    CoreAudio
+    ;
 in
 stdenv.mkDerivation rec {
   pname = "${lib.optionalString libOnly "lib"}pulseaudio";
@@ -68,78 +100,132 @@ stdenv.mkDerivation rec {
     })
   ];
 
-  outputs = [ "out" "dev" ];
+  outputs = [
+    "out"
+    "dev"
+  ];
 
-  nativeBuildInputs = [ pkg-config meson ninja makeWrapper perlPackages.perl perlPackages.XMLParser m4 ]
+  nativeBuildInputs =
+    [
+      pkg-config
+      meson
+      ninja
+      makeWrapper
+      perlPackages.perl
+      perlPackages.XMLParser
+      m4
+    ]
     ++ lib.optionals stdenv.hostPlatform.isLinux [ glib ]
     # gstreamer plugin discovery requires wrapping
     ++ lib.optional (bluetoothSupport && advancedBluetoothCodecs) wrapGAppsHook3;
 
-  propagatedBuildInputs =
-    lib.optionals stdenv.hostPlatform.isLinux [ libcap ];
+  propagatedBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [ libcap ];
 
   buildInputs =
-    [ libtool libsndfile soxr speexdsp fftwFloat check ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [ glib dbus ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [ AudioUnit Cocoa CoreServices CoreAudio libintl ]
+    [
+      libtool
+      libsndfile
+      soxr
+      speexdsp
+      fftwFloat
+      check
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      glib
+      dbus
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      AudioUnit
+      Cocoa
+      CoreServices
+      CoreAudio
+      libintl
+    ]
     ++ lib.optionals (!libOnly) (
-      [ libasyncns webrtc-audio-processing_1 ]
+      [
+        libasyncns
+        webrtc-audio-processing_1
+      ]
       ++ lib.optional jackaudioSupport libjack2
-      ++ lib.optionals x11Support [ xorg.libICE xorg.libSM xorg.libX11 xorg.libXi xorg.libXtst ]
+      ++ lib.optionals x11Support [
+        xorg.libICE
+        xorg.libSM
+        xorg.libX11
+        xorg.libXi
+        xorg.libXtst
+      ]
       ++ lib.optional useSystemd systemd
-      ++ lib.optionals stdenv.hostPlatform.isLinux [ alsa-lib udev ]
+      ++ lib.optionals stdenv.hostPlatform.isLinux [
+        alsa-lib
+        udev
+      ]
       ++ lib.optional airtunesSupport openssl
-      ++ lib.optionals bluetoothSupport [ bluez5 sbc ]
+      ++ lib.optionals bluetoothSupport [
+        bluez5
+        sbc
+      ]
       # aptX and LDAC codecs are in gst-plugins-bad so far, rtpldacpay is in -good
-      ++ lib.optionals (bluetoothSupport && advancedBluetoothCodecs) (builtins.attrValues { inherit (gst_all_1) gst-plugins-bad gst-plugins-good gst-plugins-base gstreamer; })
+      ++ lib.optionals (bluetoothSupport && advancedBluetoothCodecs) (
+        builtins.attrValues {
+          inherit (gst_all_1)
+            gst-plugins-bad
+            gst-plugins-good
+            gst-plugins-base
+            gstreamer
+            ;
+        }
+      )
       ++ lib.optional remoteControlSupport lirc
-      ++ lib.optional zeroconfSupport  avahi
-  );
-
-  mesonFlags = [
-    (lib.mesonEnable "alsa" (!libOnly && alsaSupport))
-    (lib.mesonEnable "asyncns" (!libOnly))
-    (lib.mesonEnable "avahi" zeroconfSupport)
-    (lib.mesonEnable "bluez5" (!libOnly && bluetoothSupport))
-    # advanced bluetooth audio codecs are provided by gstreamer
-    (lib.mesonEnable "bluez5-gstreamer" (!libOnly && bluetoothSupport && advancedBluetoothCodecs))
-    (lib.mesonOption "database" "simple")
-    (lib.mesonBool "doxygen" false)
-    (lib.mesonEnable "elogind" false)
-    # gsettings does not support cross-compilation
-    (lib.mesonEnable "gsettings" (stdenv.hostPlatform.isLinux && (stdenv.buildPlatform == stdenv.hostPlatform)))
-    (lib.mesonEnable "gstreamer" false)
-    (lib.mesonEnable "gtk" false)
-    (lib.mesonEnable "jack" (jackaudioSupport && !libOnly))
-    (lib.mesonEnable "lirc" remoteControlSupport)
-    (lib.mesonEnable "openssl" airtunesSupport)
-    (lib.mesonEnable "orc" false)
-    (lib.mesonEnable "systemd" (useSystemd && !libOnly))
-    (lib.mesonEnable "tcpwrap" false)
-    (lib.mesonEnable "udev" (!libOnly && udevSupport))
-    (lib.mesonEnable "valgrind" false)
-    (lib.mesonEnable "webrtc-aec" (!libOnly))
-    (lib.mesonEnable "x11" x11Support)
-
-    (lib.mesonOption "localstatedir" "/var")
-    (lib.mesonOption "sysconfdir" "/etc")
-    (lib.mesonOption "sysconfdir_install" "${placeholder "out"}/etc")
-    (lib.mesonOption "udevrulesdir" "${placeholder "out"}/lib/udev/rules.d")
-
-    # pulseaudio complains if its binary is moved after installation;
-    # this is needed so that wrapGApp can operate *without*
-    # renaming the unwrapped binaries (see below)
-    "--bindir=${placeholder "out"}/.bin-unwrapped"
-  ]
-  ++ lib.optionals (stdenv.hostPlatform.isLinux && useSystemd) [
-    (lib.mesonOption "systemduserunitdir" "${placeholder "out"}/lib/systemd/user")
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    (lib.mesonEnable "consolekit" false)
-    (lib.mesonEnable "dbus" false)
-    (lib.mesonEnable "glib" false)
-    (lib.mesonEnable "oss-output" false)
-  ];
+      ++ lib.optional zeroconfSupport avahi
+    );
+
+  mesonFlags =
+    [
+      (lib.mesonEnable "alsa" (!libOnly && alsaSupport))
+      (lib.mesonEnable "asyncns" (!libOnly))
+      (lib.mesonEnable "avahi" zeroconfSupport)
+      (lib.mesonEnable "bluez5" (!libOnly && bluetoothSupport))
+      # advanced bluetooth audio codecs are provided by gstreamer
+      (lib.mesonEnable "bluez5-gstreamer" (!libOnly && bluetoothSupport && advancedBluetoothCodecs))
+      (lib.mesonOption "database" "simple")
+      (lib.mesonBool "doxygen" false)
+      (lib.mesonEnable "elogind" false)
+      # gsettings does not support cross-compilation
+      (lib.mesonEnable "gsettings" (
+        stdenv.hostPlatform.isLinux && (stdenv.buildPlatform == stdenv.hostPlatform)
+      ))
+      (lib.mesonEnable "gstreamer" false)
+      (lib.mesonEnable "gtk" false)
+      (lib.mesonEnable "jack" (jackaudioSupport && !libOnly))
+      (lib.mesonEnable "lirc" remoteControlSupport)
+      (lib.mesonEnable "openssl" airtunesSupport)
+      (lib.mesonEnable "orc" false)
+      (lib.mesonEnable "systemd" (useSystemd && !libOnly))
+      (lib.mesonEnable "tcpwrap" false)
+      (lib.mesonEnable "udev" (!libOnly && udevSupport))
+      (lib.mesonEnable "valgrind" false)
+      (lib.mesonEnable "webrtc-aec" (!libOnly))
+      (lib.mesonEnable "x11" x11Support)
+
+      (lib.mesonOption "localstatedir" "/var")
+      (lib.mesonOption "sysconfdir" "/etc")
+      (lib.mesonOption "sysconfdir_install" "${placeholder "out"}/etc")
+      (lib.mesonOption "udevrulesdir" "${placeholder "out"}/lib/udev/rules.d")
+
+      # pulseaudio complains if its binary is moved after installation;
+      # this is needed so that wrapGApp can operate *without*
+      # renaming the unwrapped binaries (see below)
+      "--bindir=${placeholder "out"}/.bin-unwrapped"
+    ]
+    ++ lib.optionals (stdenv.hostPlatform.isLinux && useSystemd) [
+      (lib.mesonOption "systemduserunitdir" "${placeholder "out"}/lib/systemd/user")
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      (lib.mesonEnable "consolekit" false)
+      (lib.mesonEnable "dbus" false)
+      (lib.mesonEnable "glib" false)
+      (lib.mesonEnable "oss-output" false)
+    ];
 
   # tests fail on Darwin because of timeouts
   doCheck = !stdenv.hostPlatform.isDarwin;
@@ -147,53 +233,57 @@ stdenv.mkDerivation rec {
     export HOME=$(mktemp -d)
   '';
 
-  postInstall = lib.optionalString libOnly ''
-    find $out/share -maxdepth 1 -mindepth 1 ! -name "vala" -prune -exec rm -r {} \;
-    find $out/share/vala -maxdepth 1 -mindepth 1 ! -name "vapi" -prune -exec rm -r {} \;
-    rm -r $out/{.bin-unwrapped,etc,lib/pulse-*}
-  ''
+  postInstall =
+    lib.optionalString libOnly ''
+      find $out/share -maxdepth 1 -mindepth 1 ! -name "vala" -prune -exec rm -r {} \;
+      find $out/share/vala -maxdepth 1 -mindepth 1 ! -name "vapi" -prune -exec rm -r {} \;
+      rm -r $out/{.bin-unwrapped,etc,lib/pulse-*}
+    ''
     + ''
-    moveToOutput lib/cmake "$dev"
-    rm -f $out/.bin-unwrapped/qpaeq # this is packaged by the "qpaeq" package now, because of missing deps
+      moveToOutput lib/cmake "$dev"
+      rm -f $out/.bin-unwrapped/qpaeq # this is packaged by the "qpaeq" package now, because of missing deps
 
-    cp config.h $dev/include/pulse
-  '';
+      cp config.h $dev/include/pulse
+    '';
 
-  preFixup = lib.optionalString (stdenv.hostPlatform.isLinux  && (stdenv.hostPlatform == stdenv.buildPlatform)) ''
-    wrapProgram $out/libexec/pulse/gsettings-helper \
-     --prefix XDG_DATA_DIRS : "$out/share/gsettings-schemas/${pname}-${version}" \
-     --prefix GIO_EXTRA_MODULES : "${lib.getLib dconf}/lib/gio/modules"
-  ''
-  # add .so symlinks for modules to be found under macOS
-  + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    for file in $out/lib/pulseaudio/modules/*.dylib; do
-      ln -s "''$file" "''${file%.dylib}.so"
-      ln -s "''$file" "$out/lib/pulseaudio/''$(basename ''$file .dylib).so"
-    done
-  ''
-  # put symlinks to binaries in `$prefix/bin`;
-  # then wrapGApp will *rename these symlinks* instead of
-  # the original binaries in `$prefix/.bin-unwrapped` (see above);
-  # when pulseaudio is looking for its own binary (it does!),
-  # it will be happy to find it in its original installation location
-  + lib.optionalString (!libOnly) ''
-    mkdir -p $out/bin
-    ln -st $out/bin $out/.bin-unwrapped/*
-
-    # Ensure that service files use the wrapped binaries.
-    find "$out" -name "*.service" | while read f; do
-        substituteInPlace "$f" --replace "$out/.bin-unwrapped/" "$out/bin/"
-    done
-  '';
+  preFixup =
+    lib.optionalString (stdenv.hostPlatform.isLinux && (stdenv.hostPlatform == stdenv.buildPlatform)) ''
+      wrapProgram $out/libexec/pulse/gsettings-helper \
+       --prefix XDG_DATA_DIRS : "$out/share/gsettings-schemas/${pname}-${version}" \
+       --prefix GIO_EXTRA_MODULES : "${lib.getLib dconf}/lib/gio/modules"
+    ''
+    # add .so symlinks for modules to be found under macOS
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      for file in $out/lib/pulseaudio/modules/*.dylib; do
+        ln -s "''$file" "''${file%.dylib}.so"
+        ln -s "''$file" "$out/lib/pulseaudio/''$(basename ''$file .dylib).so"
+      done
+    ''
+    # put symlinks to binaries in `$prefix/bin`;
+    # then wrapGApp will *rename these symlinks* instead of
+    # the original binaries in `$prefix/.bin-unwrapped` (see above);
+    # when pulseaudio is looking for its own binary (it does!),
+    # it will be happy to find it in its original installation location
+    + lib.optionalString (!libOnly) ''
+      mkdir -p $out/bin
+      ln -st $out/bin $out/.bin-unwrapped/*
 
-  passthru.tests = { inherit (nixosTests) pulseaudio; };
+      # Ensure that service files use the wrapped binaries.
+      find "$out" -name "*.service" | while read f; do
+          substituteInPlace "$f" --replace "$out/.bin-unwrapped/" "$out/bin/"
+      done
+    '';
+
+  passthru.tests = {
+    inherit (nixosTests) pulseaudio;
+  };
 
   meta = {
     description = "Sound server for POSIX and Win32 systems";
-    homepage    = "http://www.pulseaudio.org/";
-    license     = lib.licenses.lgpl2Plus;
+    homepage = "http://www.pulseaudio.org/";
+    license = lib.licenses.lgpl2Plus;
     maintainers = with lib.maintainers; [ lovek323 ];
-    platforms   = lib.platforms.unix;
+    platforms = lib.platforms.unix;
 
     # https://gitlab.freedesktop.org/pulseaudio/pulseaudio/-/issues/1089
     badPlatforms = [ lib.systems.inspect.platformPatterns.isStatic ];
