From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_3/7]_libgedit-amtk:_5.6.1_=E2=86=92_5.8.0,_renamed_from_?= =?utf-8?q?amtk?=
Date: Sun, 31 Dec 2023 11:44:02 +0000
Message-ID: <277896.patch.ced24ce9f350@nixpkgs.nixlore.dev>
In-Reply-To: <277896@nixpkgs.nixlore.dev>
References: <277896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277896/commits/ced24ce9f3500a6140a2843882428f81fb3adafa
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See README.md in https://gitlab.gnome.org/Archive/amtk.
---
 pkgs/by-name/li/libgedit-amtk/package.nix   | 76 +++++++++++++++++++++
 pkgs/development/libraries/amtk/default.nix | 75 --------------------
 pkgs/top-level/aliases.nix                  |  1 +
 pkgs/top-level/all-packages.nix             |  2 -
 4 files changed, 77 insertions(+), 77 deletions(-)
 create mode 100644 pkgs/by-name/li/libgedit-amtk/package.nix
 delete mode 100644 pkgs/development/libraries/amtk/default.nix

diff --git a/pkgs/by-name/li/libgedit-amtk/package.nix b/pkgs/by-name/li/libgedit-amtk/package.nix
new file mode 100644
index 000000000000..4de7207660c9
--- /dev/null
+++ b/pkgs/by-name/li/libgedit-amtk/package.nix
@@ -0,0 +1,76 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, glib
+, gtk3
+, meson
+, mesonEmulatorHook
+, ninja
+, pkg-config
+, gobject-introspection
+, gtk-doc
+, docbook-xsl-nons
+, gitUpdater
+, dbus
+, xvfb-run
+}:
+
+stdenv.mkDerivation rec {
+  pname = "libgedit-amtk";
+  version = "5.8.0";
+
+  outputs = [ "out" "dev" "devdoc" ];
+
+  src = fetchFromGitHub {
+    owner = "gedit-technology";
+    repo = "libgedit-amtk";
+    rev = version;
+    hash = "sha256-U77/KMZw9k9ukebCXVXAsCa4uJaTgw9irfZ/l0303kk=";
+  };
+
+  strictDeps = true;
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    gobject-introspection
+    gtk-doc
+    docbook-xsl-nons
+  ] ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
+    mesonEmulatorHook
+  ];
+
+  propagatedBuildInputs = [
+    # Required by libgedit-amtk-5.pc
+    glib
+    gtk3
+  ];
+
+  nativeCheckInputs = [
+    dbus # For dbus-run-session
+  ];
+
+  doCheck = stdenv.isLinux;
+  checkPhase = ''
+    runHook preCheck
+
+    export NO_AT_BRIDGE=1
+    ${xvfb-run}/bin/xvfb-run -s '-screen 0 800x600x24' dbus-run-session \
+      --config-file=${dbus}/share/dbus-1/session.conf \
+      meson test --print-errorlogs
+
+    runHook postCheck
+  '';
+
+  passthru.updateScript = gitUpdater {
+    odd-unstable = true;
+  };
+
+  meta = with lib; {
+    homepage = "https://github.com/gedit-technology/libgedit-amtk";
+    description = "Actions, Menus and Toolbars Kit for GTK applications";
+    maintainers = with maintainers; [ manveru bobby285271 ];
+    license = licenses.lgpl21Plus;
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/development/libraries/amtk/default.nix b/pkgs/development/libraries/amtk/default.nix
deleted file mode 100644
index d0a0982900f0..000000000000
--- a/pkgs/development/libraries/amtk/default.nix
+++ /dev/null
@@ -1,75 +0,0 @@
-{ stdenv
-, lib
-, fetchurl
-, glib
-, gtk3
-, meson
-, mesonEmulatorHook
-, ninja
-, pkg-config
-, gobject-introspection
-, gtk-doc
-, docbook-xsl-nons
-, gnome
-, dbus
-, xvfb-run
-}:
-
-stdenv.mkDerivation rec {
-  pname = "amtk";
-  version = "5.6.1";
-
-  outputs = [ "out" "dev" "devdoc" ];
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
-    sha256 = "1QEVuFyHKqwpaTS17nJqP6FWxvWtltJ+Dt0Kpa0XMig=";
-  };
-
-  strictDeps = true;
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-    gobject-introspection
-    gtk-doc
-    docbook-xsl-nons
-  ] ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
-    mesonEmulatorHook
-  ];
-
-  propagatedBuildInputs = [
-    # Required by amtk-5.pc
-    glib
-    gtk3
-  ];
-
-  nativeCheckInputs = [
-    dbus # For dbus-run-session
-  ];
-
-  doCheck = stdenv.isLinux;
-  checkPhase = ''
-    runHook preCheck
-
-    export NO_AT_BRIDGE=1
-    ${xvfb-run}/bin/xvfb-run -s '-screen 0 800x600x24' dbus-run-session \
-      --config-file=${dbus}/share/dbus-1/session.conf \
-      meson test --print-errorlogs
-
-    runHook postCheck
-  '';
-
-  passthru.updateScript = gnome.updateScript {
-    packageName = pname;
-    versionPolicy = "none";
-  };
-
-  meta = with lib; {
-    homepage = "https://wiki.gnome.org/Projects/Amtk";
-    description = "Actions, Menus and Toolbars Kit for GTK applications";
-    maintainers = [ maintainers.manveru ];
-    license = licenses.lgpl21Plus;
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 0b2c369d43f7..c87ee8c5d1da 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -67,6 +67,7 @@ mapAliases ({
   alsaPlugins = alsa-plugins; # Added 2021-06-10
   alsaTools = alsa-tools; # Added 2021-06-10
   alsaUtils = alsa-utils; # Added 2021-06-10
+  amtk = throw "amtk has been renamed to libgedit-amtk and is now maintained by Gedit Technology"; # Added 2023-12-31
   angelfish = libsForQt5.kdeGear.angelfish; # Added 2021-10-06
   ansible_2_12 = throw "Ansible 2.12 goes end of life in 2023/05 and can't be supported throughout the 23.05 release cycle"; # Added 2023-05-16
   apacheAnt_1_9 = throw "Ant 1.9 has been removed since it's not used in nixpkgs anymore"; # Added 2023-11-12
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5ba31c6d6db2..2c4b87a8c424 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18153,8 +18153,6 @@ with pkgs;
 
   h3 = h3_3;
 
-  amtk = callPackage ../development/libraries/amtk { };
-
   avrlibc      = callPackage ../development/misc/avr/libc { };
   avrlibcCross = callPackage ../development/misc/avr/libc {
     stdenv = crossLibcStdenv;
