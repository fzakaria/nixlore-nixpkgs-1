From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] pulseaudio: migrate to by-name
Date: Fri, 04 Oct 2024 02:18:10 +0000
Message-ID: <346301.patch.3368ddb27639@nixpkgs.nixlore.dev>
In-Reply-To: <346301@nixpkgs.nixlore.dev>
References: <346301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346301/commits/3368ddb27639baa92cd18475b74a243eb03e6aa5
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...d-option-for-installation-sysconfdir.patch |  93 ++++++++
 pkgs/by-name/pu/pulseaudio/package.nix        | 211 ++++++++++++++++++
 ...d-option-for-installation-sysconfdir.patch |  93 --------
 pkgs/servers/pulseaudio/default.nix           | 211 ------------------
 pkgs/top-level/all-packages.nix               |   2 -
 5 files changed, 304 insertions(+), 306 deletions(-)
 create mode 100644 pkgs/by-name/pu/pulseaudio/0000-add-option-for-installation-sysconfdir.patch
 create mode 100644 pkgs/by-name/pu/pulseaudio/package.nix
 delete mode 100644 pkgs/servers/pulseaudio/0000-add-option-for-installation-sysconfdir.patch
 delete mode 100644 pkgs/servers/pulseaudio/default.nix

diff --git a/pkgs/by-name/pu/pulseaudio/0000-add-option-for-installation-sysconfdir.patch b/pkgs/by-name/pu/pulseaudio/0000-add-option-for-installation-sysconfdir.patch
new file mode 100644
index 000000000000..920c2593d285
--- /dev/null
+++ b/pkgs/by-name/pu/pulseaudio/0000-add-option-for-installation-sysconfdir.patch
@@ -0,0 +1,93 @@
+--- a/meson.build
++++ b/meson.build
+@@ -67,6 +67,11 @@ datadir = join_paths(prefix, get_option('datadir'))
+ localedir = join_paths(prefix, get_option('localedir'))
+ localstatedir = join_paths(prefix, get_option('localstatedir'))
+ sysconfdir = join_paths(prefix, get_option('sysconfdir'))
++if get_option('sysconfdir_install') != ''
++  sysconfdir_install = join_paths(get_option('prefix'), get_option('sysconfdir_install'))
++else
++  sysconfdir_install = sysconfdir
++endif
+ privlibdir = join_paths(libdir, 'pulseaudio')
+ 
+ if host_machine.system() == 'windows'
+@@ -82,6 +87,11 @@ endif
+ pkgconfigdir = join_paths(libdir, 'pkgconfig')
+ pulselibexecdir = join_paths(libexecdir, 'pulse')
+ pulsesysconfdir = join_paths(sysconfdir, 'pulse')
++if get_option('sysconfdir_install') != ''
++  pulsesysconfdir_install = join_paths(get_option('prefix'),  get_option('sysconfdir_install'), 'pulse')
++else
++  pulsesysconfdir_install = pulsesysconfdir
++endif
+ 
+ modlibexecdir = get_option('modlibexecdir')
+ if modlibexecdir == ''
+--- a/meson_options.txt
++++ b/meson_options.txt
+@@ -72,6 +72,9 @@ option('bashcompletiondir',
+ option('zshcompletiondir',
+        type : 'string',
+        description : 'Directory for zsh completion scripts ["no" disables]')
++option('sysconfdir_install',
++       type: 'string', value: '',
++       description: 'sysconfdir to use during installation')
+ 
+ # Optional features
+ 
+--- a/src/daemon/meson.build
++++ b/src/daemon/meson.build
+@@ -52,7 +52,7 @@ if x11_dep.found()
+     output : '00-pulseaudio-x11',
+     configuration : conf,
+     install : true,
+-    install_dir : join_paths(sysconfdir, 'xdg', 'Xwayland-session.d'),
++    install_dir : join_paths(sysconfdir_install, 'xdg', 'Xwayland-session.d'),
+   )
+ 
+   desktop_file = i18n.merge_file(
+@@ -61,7 +61,7 @@ if x11_dep.found()
+     po_dir : po_dir,
+     type : 'desktop',
+     install : true,
+-    install_dir : join_paths(sysconfdir, 'xdg', 'autostart'),
++    install_dir : join_paths(sysconfdir_install, 'xdg', 'autostart'),
+   )
+ 
+   desktop_utils = find_program('desktop-file-validate', required: false)
+@@ -93,7 +93,7 @@ custom_target('daemon.conf',
+   command : [m4, '@INPUT@'],
+   build_by_default : true,
+   install : true,
+-  install_dir : pulsesysconfdir,
++  install_dir : pulsesysconfdir_install,
+ )
+ 
+ default_conf = configuration_data()
+@@ -117,7 +117,7 @@ custom_target('default.pa',
+   command : [m4, '@INPUT@'],
+   build_by_default : true,
+   install : true,
+-  install_dir : pulsesysconfdir,
++  install_dir : pulsesysconfdir_install,
+ )
+ 
+ system_conf = configuration_data()
+@@ -136,6 +136,6 @@ custom_target('system.pa',
+   command : [m4, '@INPUT@'],
+   build_by_default : true,
+   install : true,
+-  install_dir : pulsesysconfdir,
++  install_dir : pulsesysconfdir_install,
+ )
+ 
+--- a/src/pulse/meson.build
++++ b/src/pulse/meson.build
+@@ -134,5 +134,5 @@ client_conf_file = configure_file(
+   input : 'client.conf.in',
+   output : 'client.conf',
+   configuration : client_conf,
+-  install_dir : pulsesysconfdir,
++  install_dir : pulsesysconfdir_install,
+ )
diff --git a/pkgs/by-name/pu/pulseaudio/package.nix b/pkgs/by-name/pu/pulseaudio/package.nix
new file mode 100644
index 000000000000..0df2e1630620
--- /dev/null
+++ b/pkgs/by-name/pu/pulseaudio/package.nix
@@ -0,0 +1,211 @@
+{ lib, stdenv, fetchurl, pkg-config
+, libsndfile, libtool, makeWrapper, perlPackages
+, xorg, libcap, alsa-lib, glib, dconf
+, avahi, libjack2, libasyncns, lirc, dbus
+, sbc, bluez5, udev, openssl, fftwFloat
+, soxr, speexdsp, systemd, webrtc-audio-processing_1
+, gst_all_1
+, check, libintl, meson, ninja, m4, wrapGAppsHook3
+, fetchpatch2
+, nixosTests
+
+, x11Support ? false
+
+, useSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd
+
+, # Whether to support the JACK sound system as a backend.
+  jackaudioSupport ? false
+
+, # Whether to build the OSS wrapper ("padsp").
+  ossWrapper ? true
+
+, airtunesSupport ? false
+
+, bluetoothSupport ? stdenv.hostPlatform.isLinux
+, advancedBluetoothCodecs ? false
+
+, remoteControlSupport ? false
+
+, zeroconfSupport ? false
+
+, alsaSupport ? stdenv.hostPlatform.isLinux
+, udevSupport ? stdenv.hostPlatform.isLinux
+
+, # Whether to build only the library.
+  libOnly ? false
+
+, darwin
+}:
+
+let
+  inherit (darwin.apple_sdk.frameworks) CoreServices AudioUnit Cocoa CoreAudio;
+in
+stdenv.mkDerivation rec {
+  pname = "${lib.optionalString libOnly "lib"}pulseaudio";
+  version = "17.0";
+
+  src = fetchurl {
+    url = "http://freedesktop.org/software/pulseaudio/releases/pulseaudio-${version}.tar.xz";
+    hash = "sha256-BTeU1mcaPjl9hJ5HioC4KmPLnYyilr01tzMXu1zrh7U=";
+  };
+
+  patches = [
+    # Install sysconfdir files inside of the nix store,
+    # but use a conventional runtime sysconfdir outside the store
+    ./0000-add-option-for-installation-sysconfdir.patch
+
+    # Fix crashes with some UCM devices
+    # See https://gitlab.archlinux.org/archlinux/packaging/packages/pulseaudio/-/issues/4
+    (fetchpatch2 {
+      name = "alsa-ucm-Check-UCM-verb-before-working-with-device-status.patch";
+      url = "https://gitlab.freedesktop.org/pulseaudio/pulseaudio/-/commit/f5cacd94abcc47003bd88ad7ca1450de649ffb15.patch";
+      hash = "sha256-WyEqCitrqic2n5nNHeVS10vvGy5IzwObPPXftZKy/A8=";
+    })
+    (fetchpatch2 {
+      name = "alsa-ucm-Replace-port-device-UCM-context-assertion-with-an-error.patch";
+      url = "https://gitlab.freedesktop.org/pulseaudio/pulseaudio/-/commit/ed3d4f0837f670e5e5afb1afa5bcfc8ff05d3407.patch";
+      hash = "sha256-fMJ3EYq56sHx+zTrG6osvI/QgnhqLvWiifZxrRLMvns=";
+    })
+  ];
+
+  outputs = [ "out" "dev" ];
+
+  nativeBuildInputs = [ pkg-config meson ninja makeWrapper perlPackages.perl perlPackages.XMLParser m4 ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [ glib ]
+    # gstreamer plugin discovery requires wrapping
+    ++ lib.optional (bluetoothSupport && advancedBluetoothCodecs) wrapGAppsHook3;
+
+  propagatedBuildInputs =
+    lib.optionals stdenv.hostPlatform.isLinux [ libcap ];
+
+  buildInputs =
+    [ libtool libsndfile soxr speexdsp fftwFloat check ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [ glib dbus ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [ AudioUnit Cocoa CoreServices CoreAudio libintl ]
+    ++ lib.optionals (!libOnly) (
+      [ libasyncns webrtc-audio-processing_1 ]
+      ++ lib.optional jackaudioSupport libjack2
+      ++ lib.optionals x11Support [ xorg.libICE xorg.libSM xorg.libX11 xorg.libXi xorg.libXtst ]
+      ++ lib.optional useSystemd systemd
+      ++ lib.optionals stdenv.hostPlatform.isLinux [ alsa-lib udev ]
+      ++ lib.optional airtunesSupport openssl
+      ++ lib.optionals bluetoothSupport [ bluez5 sbc ]
+      # aptX and LDAC codecs are in gst-plugins-bad so far, rtpldacpay is in -good
+      ++ lib.optionals (bluetoothSupport && advancedBluetoothCodecs) (builtins.attrValues { inherit (gst_all_1) gst-plugins-bad gst-plugins-good gst-plugins-base gstreamer; })
+      ++ lib.optional remoteControlSupport lirc
+      ++ lib.optional zeroconfSupport  avahi
+  );
+
+  mesonFlags = [
+    (lib.mesonEnable "alsa" (!libOnly && alsaSupport))
+    (lib.mesonEnable "asyncns" (!libOnly))
+    (lib.mesonEnable "avahi" zeroconfSupport)
+    (lib.mesonEnable "bluez5" (!libOnly && bluetoothSupport))
+    # advanced bluetooth audio codecs are provided by gstreamer
+    (lib.mesonEnable "bluez5-gstreamer" (!libOnly && bluetoothSupport && advancedBluetoothCodecs))
+    (lib.mesonOption "database" "simple")
+    (lib.mesonBool "doxygen" false)
+    (lib.mesonEnable "elogind" false)
+    # gsettings does not support cross-compilation
+    (lib.mesonEnable "gsettings" (stdenv.hostPlatform.isLinux && (stdenv.buildPlatform == stdenv.hostPlatform)))
+    (lib.mesonEnable "gstreamer" false)
+    (lib.mesonEnable "gtk" false)
+    (lib.mesonEnable "jack" (jackaudioSupport && !libOnly))
+    (lib.mesonEnable "lirc" remoteControlSupport)
+    (lib.mesonEnable "openssl" airtunesSupport)
+    (lib.mesonEnable "orc" false)
+    (lib.mesonEnable "systemd" (useSystemd && !libOnly))
+    (lib.mesonEnable "tcpwrap" false)
+    (lib.mesonEnable "udev" (!libOnly && udevSupport))
+    (lib.mesonEnable "valgrind" false)
+    (lib.mesonEnable "webrtc-aec" (!libOnly))
+    (lib.mesonEnable "x11" x11Support)
+
+    (lib.mesonOption "localstatedir" "/var")
+    (lib.mesonOption "sysconfdir" "/etc")
+    (lib.mesonOption "sysconfdir_install" "${placeholder "out"}/etc")
+    (lib.mesonOption "udevrulesdir" "${placeholder "out"}/lib/udev/rules.d")
+
+    # pulseaudio complains if its binary is moved after installation;
+    # this is needed so that wrapGApp can operate *without*
+    # renaming the unwrapped binaries (see below)
+    "--bindir=${placeholder "out"}/.bin-unwrapped"
+  ]
+  ++ lib.optionals (stdenv.hostPlatform.isLinux && useSystemd) [
+    (lib.mesonOption "systemduserunitdir" "${placeholder "out"}/lib/systemd/user")
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    (lib.mesonEnable "consolekit" false)
+    (lib.mesonEnable "dbus" false)
+    (lib.mesonEnable "glib" false)
+    (lib.mesonEnable "oss-output" false)
+  ];
+
+  # tests fail on Darwin because of timeouts
+  doCheck = !stdenv.hostPlatform.isDarwin;
+  preCheck = ''
+    export HOME=$(mktemp -d)
+  '';
+
+  postInstall = lib.optionalString libOnly ''
+    find $out/share -maxdepth 1 -mindepth 1 ! -name "vala" -prune -exec rm -r {} \;
+    find $out/share/vala -maxdepth 1 -mindepth 1 ! -name "vapi" -prune -exec rm -r {} \;
+    rm -r $out/{.bin-unwrapped,etc,lib/pulse-*}
+  ''
+    + ''
+    moveToOutput lib/cmake "$dev"
+    rm -f $out/.bin-unwrapped/qpaeq # this is packaged by the "qpaeq" package now, because of missing deps
+
+    cp config.h $dev/include/pulse
+  '';
+
+  preFixup = lib.optionalString (stdenv.hostPlatform.isLinux  && (stdenv.hostPlatform == stdenv.buildPlatform)) ''
+    wrapProgram $out/libexec/pulse/gsettings-helper \
+     --prefix XDG_DATA_DIRS : "$out/share/gsettings-schemas/${pname}-${version}" \
+     --prefix GIO_EXTRA_MODULES : "${lib.getLib dconf}/lib/gio/modules"
+  ''
+  # add .so symlinks for modules to be found under macOS
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    for file in $out/lib/pulseaudio/modules/*.dylib; do
+      ln -s "''$file" "''${file%.dylib}.so"
+      ln -s "''$file" "$out/lib/pulseaudio/''$(basename ''$file .dylib).so"
+    done
+  ''
+  # put symlinks to binaries in `$prefix/bin`;
+  # then wrapGApp will *rename these symlinks* instead of
+  # the original binaries in `$prefix/.bin-unwrapped` (see above);
+  # when pulseaudio is looking for its own binary (it does!),
+  # it will be happy to find it in its original installation location
+  + lib.optionalString (!libOnly) ''
+    mkdir -p $out/bin
+    ln -st $out/bin $out/.bin-unwrapped/*
+
+    # Ensure that service files use the wrapped binaries.
+    find "$out" -name "*.service" | while read f; do
+        substituteInPlace "$f" --replace "$out/.bin-unwrapped/" "$out/bin/"
+    done
+  '';
+
+  passthru.tests = { inherit (nixosTests) pulseaudio; };
+
+  meta = {
+    description = "Sound server for POSIX and Win32 systems";
+    homepage    = "http://www.pulseaudio.org/";
+    license     = lib.licenses.lgpl2Plus;
+    maintainers = with lib.maintainers; [ lovek323 ];
+    platforms   = lib.platforms.unix;
+
+    # https://gitlab.freedesktop.org/pulseaudio/pulseaudio/-/issues/1089
+    badPlatforms = [ lib.systems.inspect.platformPatterns.isStatic ];
+
+    longDescription = ''
+      PulseAudio is a sound server for POSIX and Win32 systems.  A
+      sound server is basically a proxy for your sound applications.
+      It allows you to do advanced operations on your sound data as it
+      passes between your application and your hardware.  Things like
+      transferring the audio to a different machine, changing the
+      sample format or channel count and mixing several sounds into
+      one are easily achieved using a sound server.
+    '';
+  };
+}
diff --git a/pkgs/servers/pulseaudio/0000-add-option-for-installation-sysconfdir.patch b/pkgs/servers/pulseaudio/0000-add-option-for-installation-sysconfdir.patch
deleted file mode 100644
index 920c2593d285..000000000000
--- a/pkgs/servers/pulseaudio/0000-add-option-for-installation-sysconfdir.patch
+++ /dev/null
@@ -1,93 +0,0 @@
---- a/meson.build
-+++ b/meson.build
-@@ -67,6 +67,11 @@ datadir = join_paths(prefix, get_option('datadir'))
- localedir = join_paths(prefix, get_option('localedir'))
- localstatedir = join_paths(prefix, get_option('localstatedir'))
- sysconfdir = join_paths(prefix, get_option('sysconfdir'))
-+if get_option('sysconfdir_install') != ''
-+  sysconfdir_install = join_paths(get_option('prefix'), get_option('sysconfdir_install'))
-+else
-+  sysconfdir_install = sysconfdir
-+endif
- privlibdir = join_paths(libdir, 'pulseaudio')
- 
- if host_machine.system() == 'windows'
-@@ -82,6 +87,11 @@ endif
- pkgconfigdir = join_paths(libdir, 'pkgconfig')
- pulselibexecdir = join_paths(libexecdir, 'pulse')
- pulsesysconfdir = join_paths(sysconfdir, 'pulse')
-+if get_option('sysconfdir_install') != ''
-+  pulsesysconfdir_install = join_paths(get_option('prefix'),  get_option('sysconfdir_install'), 'pulse')
-+else
-+  pulsesysconfdir_install = pulsesysconfdir
-+endif
- 
- modlibexecdir = get_option('modlibexecdir')
- if modlibexecdir == ''
---- a/meson_options.txt
-+++ b/meson_options.txt
-@@ -72,6 +72,9 @@ option('bashcompletiondir',
- option('zshcompletiondir',
-        type : 'string',
-        description : 'Directory for zsh completion scripts ["no" disables]')
-+option('sysconfdir_install',
-+       type: 'string', value: '',
-+       description: 'sysconfdir to use during installation')
- 
- # Optional features
- 
---- a/src/daemon/meson.build
-+++ b/src/daemon/meson.build
-@@ -52,7 +52,7 @@ if x11_dep.found()
-     output : '00-pulseaudio-x11',
-     configuration : conf,
-     install : true,
--    install_dir : join_paths(sysconfdir, 'xdg', 'Xwayland-session.d'),
-+    install_dir : join_paths(sysconfdir_install, 'xdg', 'Xwayland-session.d'),
-   )
- 
-   desktop_file = i18n.merge_file(
-@@ -61,7 +61,7 @@ if x11_dep.found()
-     po_dir : po_dir,
-     type : 'desktop',
-     install : true,
--    install_dir : join_paths(sysconfdir, 'xdg', 'autostart'),
-+    install_dir : join_paths(sysconfdir_install, 'xdg', 'autostart'),
-   )
- 
-   desktop_utils = find_program('desktop-file-validate', required: false)
-@@ -93,7 +93,7 @@ custom_target('daemon.conf',
-   command : [m4, '@INPUT@'],
-   build_by_default : true,
-   install : true,
--  install_dir : pulsesysconfdir,
-+  install_dir : pulsesysconfdir_install,
- )
- 
- default_conf = configuration_data()
-@@ -117,7 +117,7 @@ custom_target('default.pa',
-   command : [m4, '@INPUT@'],
-   build_by_default : true,
-   install : true,
--  install_dir : pulsesysconfdir,
-+  install_dir : pulsesysconfdir_install,
- )
- 
- system_conf = configuration_data()
-@@ -136,6 +136,6 @@ custom_target('system.pa',
-   command : [m4, '@INPUT@'],
-   build_by_default : true,
-   install : true,
--  install_dir : pulsesysconfdir,
-+  install_dir : pulsesysconfdir_install,
- )
- 
---- a/src/pulse/meson.build
-+++ b/src/pulse/meson.build
-@@ -134,5 +134,5 @@ client_conf_file = configure_file(
-   input : 'client.conf.in',
-   output : 'client.conf',
-   configuration : client_conf,
--  install_dir : pulsesysconfdir,
-+  install_dir : pulsesysconfdir_install,
- )
diff --git a/pkgs/servers/pulseaudio/default.nix b/pkgs/servers/pulseaudio/default.nix
deleted file mode 100644
index 0df2e1630620..000000000000
--- a/pkgs/servers/pulseaudio/default.nix
+++ /dev/null
@@ -1,211 +0,0 @@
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
-
-, x11Support ? false
-
-, useSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd
-
-, # Whether to support the JACK sound system as a backend.
-  jackaudioSupport ? false
-
-, # Whether to build the OSS wrapper ("padsp").
-  ossWrapper ? true
-
-, airtunesSupport ? false
-
-, bluetoothSupport ? stdenv.hostPlatform.isLinux
-, advancedBluetoothCodecs ? false
-
-, remoteControlSupport ? false
-
-, zeroconfSupport ? false
-
-, alsaSupport ? stdenv.hostPlatform.isLinux
-, udevSupport ? stdenv.hostPlatform.isLinux
-
-, # Whether to build only the library.
-  libOnly ? false
-
-, darwin
-}:
-
-let
-  inherit (darwin.apple_sdk.frameworks) CoreServices AudioUnit Cocoa CoreAudio;
-in
-stdenv.mkDerivation rec {
-  pname = "${lib.optionalString libOnly "lib"}pulseaudio";
-  version = "17.0";
-
-  src = fetchurl {
-    url = "http://freedesktop.org/software/pulseaudio/releases/pulseaudio-${version}.tar.xz";
-    hash = "sha256-BTeU1mcaPjl9hJ5HioC4KmPLnYyilr01tzMXu1zrh7U=";
-  };
-
-  patches = [
-    # Install sysconfdir files inside of the nix store,
-    # but use a conventional runtime sysconfdir outside the store
-    ./0000-add-option-for-installation-sysconfdir.patch
-
-    # Fix crashes with some UCM devices
-    # See https://gitlab.archlinux.org/archlinux/packaging/packages/pulseaudio/-/issues/4
-    (fetchpatch2 {
-      name = "alsa-ucm-Check-UCM-verb-before-working-with-device-status.patch";
-      url = "https://gitlab.freedesktop.org/pulseaudio/pulseaudio/-/commit/f5cacd94abcc47003bd88ad7ca1450de649ffb15.patch";
-      hash = "sha256-WyEqCitrqic2n5nNHeVS10vvGy5IzwObPPXftZKy/A8=";
-    })
-    (fetchpatch2 {
-      name = "alsa-ucm-Replace-port-device-UCM-context-assertion-with-an-error.patch";
-      url = "https://gitlab.freedesktop.org/pulseaudio/pulseaudio/-/commit/ed3d4f0837f670e5e5afb1afa5bcfc8ff05d3407.patch";
-      hash = "sha256-fMJ3EYq56sHx+zTrG6osvI/QgnhqLvWiifZxrRLMvns=";
-    })
-  ];
-
-  outputs = [ "out" "dev" ];
-
-  nativeBuildInputs = [ pkg-config meson ninja makeWrapper perlPackages.perl perlPackages.XMLParser m4 ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [ glib ]
-    # gstreamer plugin discovery requires wrapping
-    ++ lib.optional (bluetoothSupport && advancedBluetoothCodecs) wrapGAppsHook3;
-
-  propagatedBuildInputs =
-    lib.optionals stdenv.hostPlatform.isLinux [ libcap ];
-
-  buildInputs =
-    [ libtool libsndfile soxr speexdsp fftwFloat check ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [ glib dbus ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [ AudioUnit Cocoa CoreServices CoreAudio libintl ]
-    ++ lib.optionals (!libOnly) (
-      [ libasyncns webrtc-audio-processing_1 ]
-      ++ lib.optional jackaudioSupport libjack2
-      ++ lib.optionals x11Support [ xorg.libICE xorg.libSM xorg.libX11 xorg.libXi xorg.libXtst ]
-      ++ lib.optional useSystemd systemd
-      ++ lib.optionals stdenv.hostPlatform.isLinux [ alsa-lib udev ]
-      ++ lib.optional airtunesSupport openssl
-      ++ lib.optionals bluetoothSupport [ bluez5 sbc ]
-      # aptX and LDAC codecs are in gst-plugins-bad so far, rtpldacpay is in -good
-      ++ lib.optionals (bluetoothSupport && advancedBluetoothCodecs) (builtins.attrValues { inherit (gst_all_1) gst-plugins-bad gst-plugins-good gst-plugins-base gstreamer; })
-      ++ lib.optional remoteControlSupport lirc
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
-
-  # tests fail on Darwin because of timeouts
-  doCheck = !stdenv.hostPlatform.isDarwin;
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
-  postInstall = lib.optionalString libOnly ''
-    find $out/share -maxdepth 1 -mindepth 1 ! -name "vala" -prune -exec rm -r {} \;
-    find $out/share/vala -maxdepth 1 -mindepth 1 ! -name "vapi" -prune -exec rm -r {} \;
-    rm -r $out/{.bin-unwrapped,etc,lib/pulse-*}
-  ''
-    + ''
-    moveToOutput lib/cmake "$dev"
-    rm -f $out/.bin-unwrapped/qpaeq # this is packaged by the "qpaeq" package now, because of missing deps
-
-    cp config.h $dev/include/pulse
-  '';
-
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
-
-  passthru.tests = { inherit (nixosTests) pulseaudio; };
-
-  meta = {
-    description = "Sound server for POSIX and Win32 systems";
-    homepage    = "http://www.pulseaudio.org/";
-    license     = lib.licenses.lgpl2Plus;
-    maintainers = with lib.maintainers; [ lovek323 ];
-    platforms   = lib.platforms.unix;
-
-    # https://gitlab.freedesktop.org/pulseaudio/pulseaudio/-/issues/1089
-    badPlatforms = [ lib.systems.inspect.platformPatterns.isStatic ];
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
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ef8cec3812bc..0e4587a36510 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24766,8 +24766,6 @@ with pkgs;
 
   hsphfpd = callPackage ../servers/pulseaudio/hsphfpd.nix { };
 
-  pulseaudio = callPackage ../servers/pulseaudio { };
-
   qpaeq = libsForQt5.callPackage ../servers/pulseaudio/qpaeq.nix { };
 
   pulseaudioFull = pulseaudio.override {
