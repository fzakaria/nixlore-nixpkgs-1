From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/19] cinnamon-common: Move from cinnamon scope to top-level
Date: Mon, 22 Jul 2024 16:46:01 +0000
Message-ID: <329199.patch.d1a7acfc4707@nixpkgs.nixlore.dev>
In-Reply-To: <329199@nixpkgs.nixlore.dev>
References: <329199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329199/commits/d1a7acfc47077e33f768ceed8d14f026d05fdafd
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../x11/desktop-managers/cinnamon.nix         |   8 +-
 pkgs/by-name/ci/cinnamon-common/libdir.patch  |  25 +++
 pkgs/by-name/ci/cinnamon-common/package.nix   | 205 ++++++++++++++++++
 .../use-sane-install-dir.patch                |  33 +++
 pkgs/data/themes/arc/default.nix              |   4 +-
 .../cinnamon/cinnamon-common/default.nix      | 205 ------------------
 .../cinnamon/cinnamon-common/libdir.patch     |  25 ---
 .../use-sane-install-dir.patch                |  33 ---
 pkgs/desktops/cinnamon/default.nix            |   2 +-
 9 files changed, 270 insertions(+), 270 deletions(-)
 create mode 100644 pkgs/by-name/ci/cinnamon-common/libdir.patch
 create mode 100644 pkgs/by-name/ci/cinnamon-common/package.nix
 create mode 100644 pkgs/by-name/ci/cinnamon-common/use-sane-install-dir.patch
 delete mode 100644 pkgs/desktops/cinnamon/cinnamon-common/default.nix
 delete mode 100644 pkgs/desktops/cinnamon/cinnamon-common/libdir.patch
 delete mode 100644 pkgs/desktops/cinnamon/cinnamon-common/use-sane-install-dir.patch

diff --git a/nixos/modules/services/x11/desktop-managers/cinnamon.nix b/nixos/modules/services/x11/desktop-managers/cinnamon.nix
index 6d36ba6ec1ed..075832a1c716 100644
--- a/nixos/modules/services/x11/desktop-managers/cinnamon.nix
+++ b/nixos/modules/services/x11/desktop-managers/cinnamon.nix
@@ -60,7 +60,7 @@ in
 
   config = mkMerge [
     (mkIf cfg.enable {
-      services.displayManager.sessionPackages = [ pkgs.cinnamon.cinnamon-common ];
+      services.displayManager.sessionPackages = [ pkgs.cinnamon-common ];
 
       services.xserver.displayManager.lightdm.greeters.slick = {
         enable = mkDefault true;
@@ -102,7 +102,7 @@ in
       services.accounts-daemon.enable = true;
       services.system-config-printer.enable = (mkIf config.services.printing.enable (mkDefault true));
       services.dbus.packages = with pkgs; [
-        cinnamon.cinnamon-common
+        cinnamon-common
         cinnamon.cinnamon-screensaver
         nemo-with-extensions
         xapp
@@ -138,7 +138,7 @@ in
         desktop-file-utils
 
         # common-files
-        cinnamon.cinnamon-common
+        cinnamon-common
         cinnamon-session
         cinnamon-desktop
         cinnamon-menus
@@ -200,7 +200,7 @@ in
         })
       ];
 
-      xdg.portal.configPackages = mkDefault [ pkgs.cinnamon.cinnamon-common ];
+      xdg.portal.configPackages = mkDefault [ pkgs.cinnamon-common ];
 
       # Override GSettings schemas
       environment.sessionVariables.NIX_GSETTINGS_OVERRIDES_DIR = "${nixos-gsettings-overrides}/share/gsettings-schemas/nixos-gsettings-overrides/glib-2.0/schemas";
diff --git a/pkgs/by-name/ci/cinnamon-common/libdir.patch b/pkgs/by-name/ci/cinnamon-common/libdir.patch
new file mode 100644
index 000000000000..7783d0b3ad12
--- /dev/null
+++ b/pkgs/by-name/ci/cinnamon-common/libdir.patch
@@ -0,0 +1,25 @@
+From 1c99ff9b042d77d97a0841c78fceb7cfbf41aa8b Mon Sep 17 00:00:00 2001
+From: =?UTF-8?q?Maciej=20Kr=C3=BCger?= <mkg20001@gmail.com>
+Date: Sun, 28 Feb 2021 05:58:09 +0100
+Subject: [PATCH] libdir patch
+
+---
+ meson.build | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/meson.build b/meson.build
+index 3c1e9a4f..a77d9b3c 100644
+--- a/meson.build
++++ b/meson.build
+@@ -14,7 +14,7 @@ includedir = get_option('includedir')
+ libexecdir = get_option('libexecdir')
+ desktopdir = join_paths(datadir, 'applications')
+ schemadir = join_paths(datadir, 'glib-2.0', 'schemas')
+-pkglibdir = join_paths(libdir, meson.project_name().to_lower())
++pkglibdir = libdir
+ servicedir = join_paths(datadir, 'dbus-1', 'services')
+ pkgdatadir = join_paths(datadir, meson.project_name().to_lower())
+ po_dir = join_paths(meson.source_root(), 'po')
+-- 
+2.30.0
+
diff --git a/pkgs/by-name/ci/cinnamon-common/package.nix b/pkgs/by-name/ci/cinnamon-common/package.nix
new file mode 100644
index 000000000000..ffca0b823085
--- /dev/null
+++ b/pkgs/by-name/ci/cinnamon-common/package.nix
@@ -0,0 +1,205 @@
+{ atk
+, cacert
+, dbus
+, cinnamon-control-center
+, cinnamon-desktop
+, cinnamon-menus
+, cinnamon-session
+, cinnamon-translations
+, cjs
+, evolution-data-server
+, fetchFromGitHub
+, gdk-pixbuf
+, gettext
+, libgnomekbd
+, glib
+, gobject-introspection
+, gsound
+, gtk3
+, intltool
+, json-glib
+, callPackage
+, libstartup_notification
+, libXtst
+, libXdamage
+, mesa
+, muffin
+, networkmanager
+, pkg-config
+, polkit
+, lib
+, stdenv
+, wrapGAppsHook3
+, libxml2
+, gtk-doc
+, gnome
+, python3
+, keybinder3
+, cairo
+, xapp
+, upower
+, nemo
+, libnotify
+, accountsservice
+, gnome-online-accounts
+, glib-networking
+, pciutils
+, timezonemap
+, libnma
+, meson
+, ninja
+, gst_all_1
+, perl
+}:
+
+let
+  pythonEnv = python3.withPackages (pp: with pp; [
+    dbus-python
+    setproctitle
+    pygobject3
+    pycairo
+    python-xapp
+    pillow
+    pyinotify # for looking-glass
+    pytz
+    tinycss2
+    python-pam
+    pexpect
+    distro
+    requests
+  ]);
+in
+stdenv.mkDerivation rec {
+  pname = "cinnamon-common";
+  version = "6.2.7";
+
+  src = fetchFromGitHub {
+    owner = "linuxmint";
+    repo = "cinnamon";
+    rev = version;
+    hash = "sha256-j9Jk/mG/EYQUyVCBMJ7B4ZFiSSb3fl+TgQ+wvSSpcwo=";
+  };
+
+  patches = [
+    ./use-sane-install-dir.patch
+    ./libdir.patch
+  ];
+
+  buildInputs = [
+    atk
+    cacert
+    cinnamon-control-center
+    cinnamon-desktop
+    cinnamon-menus
+    cjs
+    dbus
+    evolution-data-server # for calendar-server
+    gdk-pixbuf
+    glib
+    gsound
+    gtk3
+    json-glib
+    libstartup_notification
+    libXtst
+    libXdamage
+    mesa
+    muffin
+    networkmanager
+    polkit
+    pythonEnv
+    libxml2
+    libgnomekbd
+    gst_all_1.gstreamer
+
+    # bindings
+    cairo
+    gnome.caribou
+    keybinder3
+    upower
+    xapp
+    timezonemap
+    nemo
+    libnotify
+    accountsservice
+    libnma
+
+    # gsi bindings
+    gnome-online-accounts
+    glib-networking # for goa
+  ];
+
+  nativeBuildInputs = [
+    gobject-introspection
+    meson
+    ninja
+    wrapGAppsHook3
+    intltool
+    gtk-doc
+    perl
+    python3.pkgs.wrapPython
+    pkg-config
+  ];
+
+  postPatch = ''
+    find . -type f -exec sed -i \
+      -e s,/usr/share/cinnamon,$out/share/cinnamon,g \
+      -e s,/usr/share/locale,/run/current-system/sw/share/locale,g \
+      {} +
+
+    # All optional and may introduce circular dependency.
+    find ./files/usr/share/cinnamon/applets -type f -exec sed -i \
+      -e '/^#/!s,/usr/bin,/run/current-system/sw/bin,g' \
+      {} +
+
+    pushd ./files/usr/share/cinnamon/cinnamon-settings
+      substituteInPlace ./bin/capi.py                     --replace-fail '"/usr/lib"' '"${cinnamon-control-center}/lib"'
+      substituteInPlace ./bin/SettingsWidgets.py          --replace-fail "/usr/share/sounds" "/run/current-system/sw/share/sounds"
+      substituteInPlace ./bin/Spices.py                   --replace-fail "subprocess.run(['/usr/bin/" "subprocess.run(['" \
+                                                          --replace-fail 'subprocess.run(["/usr/bin/' 'subprocess.run(["' \
+                                                          --replace-fail "msgfmt" "${gettext}/bin/msgfmt"
+      substituteInPlace ./modules/cs_info.py              --replace-fail "lspci" "${pciutils}/bin/lspci"
+      substituteInPlace ./modules/cs_keyboard.py          --replace-fail "/usr/bin/cinnamon-dbus-command" "$out/bin/cinnamon-dbus-command"
+      substituteInPlace ./modules/cs_themes.py            --replace-fail "$out/share/cinnamon/styles.d" "/run/current-system/sw/share/cinnamon/styles.d"
+    popd
+
+    substituteInPlace ./files/usr/bin/cinnamon-session-{cinnamon,cinnamon2d} \
+      --replace-fail "exec cinnamon-session" "exec ${cinnamon-session}/bin/cinnamon-session"
+
+    patchShebangs src/data-to-c.pl
+  '';
+
+  postInstall = ''
+    # Use locales from cinnamon-translations.
+    ln -s ${cinnamon-translations}/share/locale $out/share/locale
+  '';
+
+  preFixup = ''
+    # https://github.com/NixOS/nixpkgs/issues/101881
+    gappsWrapperArgs+=(
+      --prefix XDG_DATA_DIRS : "${gnome.caribou}/share"
+    )
+
+    buildPythonPath "$out ${python3.pkgs.python-xapp}"
+
+    # https://github.com/NixOS/nixpkgs/issues/200397
+    patchPythonScript $out/bin/cinnamon-spice-updater
+
+    # https://github.com/NixOS/nixpkgs/issues/129946
+    patchPythonScript $out/share/cinnamon/cinnamon-desktop-editor/cinnamon-desktop-editor.py
+
+    # Called as `pkexec cinnamon-settings-users.py`.
+    wrapGApp $out/share/cinnamon/cinnamon-settings-users/cinnamon-settings-users.py
+  '';
+
+  passthru = {
+    providedSessions = [ "cinnamon" "cinnamon2d" "cinnamon-wayland" ];
+  };
+
+  meta = with lib; {
+    homepage = "https://github.com/linuxmint/cinnamon";
+    description = "Cinnamon desktop environment";
+    license = [ licenses.gpl2 ];
+    platforms = platforms.linux;
+    maintainers = teams.cinnamon.members;
+  };
+}
diff --git a/pkgs/by-name/ci/cinnamon-common/use-sane-install-dir.patch b/pkgs/by-name/ci/cinnamon-common/use-sane-install-dir.patch
new file mode 100644
index 000000000000..8cb6949cb2d3
--- /dev/null
+++ b/pkgs/by-name/ci/cinnamon-common/use-sane-install-dir.patch
@@ -0,0 +1,33 @@
+From f7e802959d7a5c217ed574cab30404fc769f174d Mon Sep 17 00:00:00 2001
+From: =?UTF-8?q?Maciej=20Kr=C3=BCger?= <mkg20001@gmail.com>
+Date: Sat, 6 Feb 2021 14:26:26 +0100
+Subject: [PATCH] use sane install dir
+
+---
+ meson.build | 10 ++++++++--
+ 1 file changed, 8 insertions(+), 2 deletions(-)
+
+diff --git a/meson.build b/meson.build
+index bd803f20..3c1e9a4f 100644
+--- a/meson.build
++++ b/meson.build
+@@ -127,8 +127,14 @@ configure_file(
+ )
+ 
+ install_subdir(
+-    'files',
+-    install_dir: '/',
++    'files/usr',
++    install_dir: get_option('prefix'),
++    strip_directory: true,
++)
++
++install_subdir(
++    'files/etc',
++    install_dir: join_paths(get_option('prefix'), 'etc'),
+     strip_directory: true,
+ )
+ 
+-- 
+2.30.0
+
diff --git a/pkgs/data/themes/arc/default.nix b/pkgs/data/themes/arc/default.nix
index 2a737d677b0e..b3625858ec98 100644
--- a/pkgs/data/themes/arc/default.nix
+++ b/pkgs/data/themes/arc/default.nix
@@ -8,7 +8,7 @@
 , gnome-themes-extra
 , gtk-engine-murrine
 , inkscape
-, cinnamon
+, cinnamon-common
 , makeFontsConf
 , python3
 }:
@@ -53,7 +53,7 @@ stdenv.mkDerivation rec {
   mesonFlags = [
     # "-Dthemes=cinnamon,gnome-shell,gtk2,gtk3,plank,xfwm,metacity"
     # "-Dvariants=light,darker,dark,lighter"
-    "-Dcinnamon_version=${cinnamon.cinnamon-common.version}"
+    "-Dcinnamon_version=${cinnamon-common.version}"
     "-Dgnome_shell_version=${gnome.gnome-shell.version}"
     # You will need to patch gdm to make use of this.
     "-Dgnome_shell_gresource=true"
diff --git a/pkgs/desktops/cinnamon/cinnamon-common/default.nix b/pkgs/desktops/cinnamon/cinnamon-common/default.nix
deleted file mode 100644
index ffca0b823085..000000000000
--- a/pkgs/desktops/cinnamon/cinnamon-common/default.nix
+++ /dev/null
@@ -1,205 +0,0 @@
-{ atk
-, cacert
-, dbus
-, cinnamon-control-center
-, cinnamon-desktop
-, cinnamon-menus
-, cinnamon-session
-, cinnamon-translations
-, cjs
-, evolution-data-server
-, fetchFromGitHub
-, gdk-pixbuf
-, gettext
-, libgnomekbd
-, glib
-, gobject-introspection
-, gsound
-, gtk3
-, intltool
-, json-glib
-, callPackage
-, libstartup_notification
-, libXtst
-, libXdamage
-, mesa
-, muffin
-, networkmanager
-, pkg-config
-, polkit
-, lib
-, stdenv
-, wrapGAppsHook3
-, libxml2
-, gtk-doc
-, gnome
-, python3
-, keybinder3
-, cairo
-, xapp
-, upower
-, nemo
-, libnotify
-, accountsservice
-, gnome-online-accounts
-, glib-networking
-, pciutils
-, timezonemap
-, libnma
-, meson
-, ninja
-, gst_all_1
-, perl
-}:
-
-let
-  pythonEnv = python3.withPackages (pp: with pp; [
-    dbus-python
-    setproctitle
-    pygobject3
-    pycairo
-    python-xapp
-    pillow
-    pyinotify # for looking-glass
-    pytz
-    tinycss2
-    python-pam
-    pexpect
-    distro
-    requests
-  ]);
-in
-stdenv.mkDerivation rec {
-  pname = "cinnamon-common";
-  version = "6.2.7";
-
-  src = fetchFromGitHub {
-    owner = "linuxmint";
-    repo = "cinnamon";
-    rev = version;
-    hash = "sha256-j9Jk/mG/EYQUyVCBMJ7B4ZFiSSb3fl+TgQ+wvSSpcwo=";
-  };
-
-  patches = [
-    ./use-sane-install-dir.patch
-    ./libdir.patch
-  ];
-
-  buildInputs = [
-    atk
-    cacert
-    cinnamon-control-center
-    cinnamon-desktop
-    cinnamon-menus
-    cjs
-    dbus
-    evolution-data-server # for calendar-server
-    gdk-pixbuf
-    glib
-    gsound
-    gtk3
-    json-glib
-    libstartup_notification
-    libXtst
-    libXdamage
-    mesa
-    muffin
-    networkmanager
-    polkit
-    pythonEnv
-    libxml2
-    libgnomekbd
-    gst_all_1.gstreamer
-
-    # bindings
-    cairo
-    gnome.caribou
-    keybinder3
-    upower
-    xapp
-    timezonemap
-    nemo
-    libnotify
-    accountsservice
-    libnma
-
-    # gsi bindings
-    gnome-online-accounts
-    glib-networking # for goa
-  ];
-
-  nativeBuildInputs = [
-    gobject-introspection
-    meson
-    ninja
-    wrapGAppsHook3
-    intltool
-    gtk-doc
-    perl
-    python3.pkgs.wrapPython
-    pkg-config
-  ];
-
-  postPatch = ''
-    find . -type f -exec sed -i \
-      -e s,/usr/share/cinnamon,$out/share/cinnamon,g \
-      -e s,/usr/share/locale,/run/current-system/sw/share/locale,g \
-      {} +
-
-    # All optional and may introduce circular dependency.
-    find ./files/usr/share/cinnamon/applets -type f -exec sed -i \
-      -e '/^#/!s,/usr/bin,/run/current-system/sw/bin,g' \
-      {} +
-
-    pushd ./files/usr/share/cinnamon/cinnamon-settings
-      substituteInPlace ./bin/capi.py                     --replace-fail '"/usr/lib"' '"${cinnamon-control-center}/lib"'
-      substituteInPlace ./bin/SettingsWidgets.py          --replace-fail "/usr/share/sounds" "/run/current-system/sw/share/sounds"
-      substituteInPlace ./bin/Spices.py                   --replace-fail "subprocess.run(['/usr/bin/" "subprocess.run(['" \
-                                                          --replace-fail 'subprocess.run(["/usr/bin/' 'subprocess.run(["' \
-                                                          --replace-fail "msgfmt" "${gettext}/bin/msgfmt"
-      substituteInPlace ./modules/cs_info.py              --replace-fail "lspci" "${pciutils}/bin/lspci"
-      substituteInPlace ./modules/cs_keyboard.py          --replace-fail "/usr/bin/cinnamon-dbus-command" "$out/bin/cinnamon-dbus-command"
-      substituteInPlace ./modules/cs_themes.py            --replace-fail "$out/share/cinnamon/styles.d" "/run/current-system/sw/share/cinnamon/styles.d"
-    popd
-
-    substituteInPlace ./files/usr/bin/cinnamon-session-{cinnamon,cinnamon2d} \
-      --replace-fail "exec cinnamon-session" "exec ${cinnamon-session}/bin/cinnamon-session"
-
-    patchShebangs src/data-to-c.pl
-  '';
-
-  postInstall = ''
-    # Use locales from cinnamon-translations.
-    ln -s ${cinnamon-translations}/share/locale $out/share/locale
-  '';
-
-  preFixup = ''
-    # https://github.com/NixOS/nixpkgs/issues/101881
-    gappsWrapperArgs+=(
-      --prefix XDG_DATA_DIRS : "${gnome.caribou}/share"
-    )
-
-    buildPythonPath "$out ${python3.pkgs.python-xapp}"
-
-    # https://github.com/NixOS/nixpkgs/issues/200397
-    patchPythonScript $out/bin/cinnamon-spice-updater
-
-    # https://github.com/NixOS/nixpkgs/issues/129946
-    patchPythonScript $out/share/cinnamon/cinnamon-desktop-editor/cinnamon-desktop-editor.py
-
-    # Called as `pkexec cinnamon-settings-users.py`.
-    wrapGApp $out/share/cinnamon/cinnamon-settings-users/cinnamon-settings-users.py
-  '';
-
-  passthru = {
-    providedSessions = [ "cinnamon" "cinnamon2d" "cinnamon-wayland" ];
-  };
-
-  meta = with lib; {
-    homepage = "https://github.com/linuxmint/cinnamon";
-    description = "Cinnamon desktop environment";
-    license = [ licenses.gpl2 ];
-    platforms = platforms.linux;
-    maintainers = teams.cinnamon.members;
-  };
-}
diff --git a/pkgs/desktops/cinnamon/cinnamon-common/libdir.patch b/pkgs/desktops/cinnamon/cinnamon-common/libdir.patch
deleted file mode 100644
index 7783d0b3ad12..000000000000
--- a/pkgs/desktops/cinnamon/cinnamon-common/libdir.patch
+++ /dev/null
@@ -1,25 +0,0 @@
-From 1c99ff9b042d77d97a0841c78fceb7cfbf41aa8b Mon Sep 17 00:00:00 2001
-From: =?UTF-8?q?Maciej=20Kr=C3=BCger?= <mkg20001@gmail.com>
-Date: Sun, 28 Feb 2021 05:58:09 +0100
-Subject: [PATCH] libdir patch
-
----
- meson.build | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/meson.build b/meson.build
-index 3c1e9a4f..a77d9b3c 100644
---- a/meson.build
-+++ b/meson.build
-@@ -14,7 +14,7 @@ includedir = get_option('includedir')
- libexecdir = get_option('libexecdir')
- desktopdir = join_paths(datadir, 'applications')
- schemadir = join_paths(datadir, 'glib-2.0', 'schemas')
--pkglibdir = join_paths(libdir, meson.project_name().to_lower())
-+pkglibdir = libdir
- servicedir = join_paths(datadir, 'dbus-1', 'services')
- pkgdatadir = join_paths(datadir, meson.project_name().to_lower())
- po_dir = join_paths(meson.source_root(), 'po')
--- 
-2.30.0
-
diff --git a/pkgs/desktops/cinnamon/cinnamon-common/use-sane-install-dir.patch b/pkgs/desktops/cinnamon/cinnamon-common/use-sane-install-dir.patch
deleted file mode 100644
index 8cb6949cb2d3..000000000000
--- a/pkgs/desktops/cinnamon/cinnamon-common/use-sane-install-dir.patch
+++ /dev/null
@@ -1,33 +0,0 @@
-From f7e802959d7a5c217ed574cab30404fc769f174d Mon Sep 17 00:00:00 2001
-From: =?UTF-8?q?Maciej=20Kr=C3=BCger?= <mkg20001@gmail.com>
-Date: Sat, 6 Feb 2021 14:26:26 +0100
-Subject: [PATCH] use sane install dir
-
----
- meson.build | 10 ++++++++--
- 1 file changed, 8 insertions(+), 2 deletions(-)
-
-diff --git a/meson.build b/meson.build
-index bd803f20..3c1e9a4f 100644
---- a/meson.build
-+++ b/meson.build
-@@ -127,8 +127,14 @@ configure_file(
- )
- 
- install_subdir(
--    'files',
--    install_dir: '/',
-+    'files/usr',
-+    install_dir: get_option('prefix'),
-+    strip_directory: true,
-+)
-+
-+install_subdir(
-+    'files/etc',
-+    install_dir: join_paths(get_option('prefix'), 'etc'),
-     strip_directory: true,
- )
- 
--- 
-2.30.0
-
diff --git a/pkgs/desktops/cinnamon/default.nix b/pkgs/desktops/cinnamon/default.nix
index ea7810ce907a..48e450fcc629 100644
--- a/pkgs/desktops/cinnamon/default.nix
+++ b/pkgs/desktops/cinnamon/default.nix
@@ -1,12 +1,12 @@
 { config, pkgs, lib }:
 
 lib.makeScope pkgs.newScope (self: with self; {
-  cinnamon-common = callPackage ./cinnamon-common { };
   cinnamon-gsettings-overrides = callPackage ./cinnamon-gsettings-overrides { };
   cinnamon-screensaver = callPackage ./cinnamon-screensaver { };
 }) // lib.optionalAttrs config.allowAliases {
   # Aliases need to be outside the scope or they will shadow the attributes from parent scope.
   bulky = lib.warn "cinnamon.bulky was moved to top-level. Please use pkgs.bulky directly." pkgs.bulky; # Added on 2024-07-14
+  cinnamon-common = lib.warn "cinnamon.cinnamon-common was moved to top-level. Please use pkgs.cinnamon-common directly." pkgs.cinnamon-common; # Added on 2024-07-22
   cinnamon-control-center = lib.warn "cinnamon.cinnamon-control-center was moved to top-level. Please use pkgs.cinnamon-control-center directly." pkgs.cinnamon-control-center; # Added on 2024-07-22
   cinnamon-desktop = lib.warn "cinnamon.cinnamon-desktop was moved to top-level. Please use pkgs.cinnamon-desktop directly." pkgs.cinnamon-desktop; # Added on 2024-07-22
   cinnamon-menus = lib.warn "cinnamon.cinnamon-menus was moved to top-level. Please use pkgs.cinnamon-menus directly." pkgs.cinnamon-menus; # Added on 2024-07-22
