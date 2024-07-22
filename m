From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/19] cjs: Move from cinnamon scope to top-level
Date: Mon, 22 Jul 2024 16:45:51 +0000
Message-ID: <329199.patch.9c24fb82f9c8@nixpkgs.nixlore.dev>
In-Reply-To: <329199@nixpkgs.nixlore.dev>
References: <329199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329199/commits/9c24fb82f9c8e3b69f6692a296a6ab8b798852e3
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cj/cjs/package.nix        | 77 ++++++++++++++++++++++++++
 pkgs/desktops/cinnamon/cjs/default.nix | 77 --------------------------
 pkgs/desktops/cinnamon/default.nix     |  2 +-
 3 files changed, 78 insertions(+), 78 deletions(-)
 create mode 100644 pkgs/by-name/cj/cjs/package.nix
 delete mode 100644 pkgs/desktops/cinnamon/cjs/default.nix

diff --git a/pkgs/by-name/cj/cjs/package.nix b/pkgs/by-name/cj/cjs/package.nix
new file mode 100644
index 000000000000..bb7ab672dbf0
--- /dev/null
+++ b/pkgs/by-name/cj/cjs/package.nix
@@ -0,0 +1,77 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, gobject-introspection
+, pkg-config
+, cairo
+, glib
+, readline
+, libsysprof-capture
+, spidermonkey_115
+, meson
+, mesonEmulatorHook
+, dbus
+, ninja
+, which
+, libxml2
+}:
+
+stdenv.mkDerivation rec {
+  pname = "cjs";
+  version = "6.2.0";
+
+  src = fetchFromGitHub {
+    owner = "linuxmint";
+    repo = "cjs";
+    rev = version;
+    hash = "sha256-/74E10txRjwN9RkjVB8M0MPYakJ659yJWanc4DC09wg=";
+  };
+
+  outputs = [ "out" "dev" ];
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    which # for locale detection
+    libxml2 # for xml-stripblanks
+    dbus # for dbus-run-session
+    gobject-introspection
+  ] ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
+    mesonEmulatorHook
+  ];
+
+  buildInputs = [
+    cairo
+    readline
+    libsysprof-capture
+    spidermonkey_115
+  ];
+
+  propagatedBuildInputs = [
+    glib
+  ];
+
+  mesonFlags = lib.optionals stdenv.hostPlatform.isMusl [
+    "-Dprofiler=disabled"
+  ];
+
+  meta = with lib; {
+    homepage = "https://github.com/linuxmint/cjs";
+    description = "JavaScript bindings for Cinnamon";
+
+    longDescription = ''
+      This module contains JavaScript bindings based on gobject-introspection.
+    '';
+
+    license = with licenses; [
+      gpl2Plus
+      lgpl2Plus
+      mit
+      mpl11
+    ];
+
+    platforms = platforms.linux;
+    maintainers = teams.cinnamon.members;
+  };
+}
diff --git a/pkgs/desktops/cinnamon/cjs/default.nix b/pkgs/desktops/cinnamon/cjs/default.nix
deleted file mode 100644
index bb7ab672dbf0..000000000000
--- a/pkgs/desktops/cinnamon/cjs/default.nix
+++ /dev/null
@@ -1,77 +0,0 @@
-{ stdenv
-, lib
-, fetchFromGitHub
-, gobject-introspection
-, pkg-config
-, cairo
-, glib
-, readline
-, libsysprof-capture
-, spidermonkey_115
-, meson
-, mesonEmulatorHook
-, dbus
-, ninja
-, which
-, libxml2
-}:
-
-stdenv.mkDerivation rec {
-  pname = "cjs";
-  version = "6.2.0";
-
-  src = fetchFromGitHub {
-    owner = "linuxmint";
-    repo = "cjs";
-    rev = version;
-    hash = "sha256-/74E10txRjwN9RkjVB8M0MPYakJ659yJWanc4DC09wg=";
-  };
-
-  outputs = [ "out" "dev" ];
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-    which # for locale detection
-    libxml2 # for xml-stripblanks
-    dbus # for dbus-run-session
-    gobject-introspection
-  ] ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
-    mesonEmulatorHook
-  ];
-
-  buildInputs = [
-    cairo
-    readline
-    libsysprof-capture
-    spidermonkey_115
-  ];
-
-  propagatedBuildInputs = [
-    glib
-  ];
-
-  mesonFlags = lib.optionals stdenv.hostPlatform.isMusl [
-    "-Dprofiler=disabled"
-  ];
-
-  meta = with lib; {
-    homepage = "https://github.com/linuxmint/cjs";
-    description = "JavaScript bindings for Cinnamon";
-
-    longDescription = ''
-      This module contains JavaScript bindings based on gobject-introspection.
-    '';
-
-    license = with licenses; [
-      gpl2Plus
-      lgpl2Plus
-      mit
-      mpl11
-    ];
-
-    platforms = platforms.linux;
-    maintainers = teams.cinnamon.members;
-  };
-}
diff --git a/pkgs/desktops/cinnamon/default.nix b/pkgs/desktops/cinnamon/default.nix
index ce336e48aeff..6d652c11a421 100644
--- a/pkgs/desktops/cinnamon/default.nix
+++ b/pkgs/desktops/cinnamon/default.nix
@@ -7,7 +7,6 @@ lib.makeScope pkgs.newScope (self: with self; {
   cinnamon-screensaver = callPackage ./cinnamon-screensaver { };
   cinnamon-session = callPackage ./cinnamon-session { };
   cinnamon-settings-daemon = callPackage ./cinnamon-settings-daemon { };
-  cjs = callPackage ./cjs { };
   nemo = callPackage ./nemo { };
   nemo-emblems = callPackage ./nemo-extensions/nemo-emblems { };
   nemo-fileroller = callPackage ./nemo-extensions/nemo-fileroller { };
@@ -20,6 +19,7 @@ lib.makeScope pkgs.newScope (self: with self; {
   cinnamon-desktop = lib.warn "cinnamon.cinnamon-desktop was moved to top-level. Please use pkgs.cinnamon-desktop directly." pkgs.cinnamon-desktop; # Added on 2024-07-22
   cinnamon-menus = lib.warn "cinnamon.cinnamon-menus was moved to top-level. Please use pkgs.cinnamon-menus directly." pkgs.cinnamon-menus; # Added on 2024-07-22
   cinnamon-translations = lib.warn "cinnamon.cinnamon-translations was moved to top-level. Please use pkgs.cinnamon-translations directly." pkgs.cinnamon-translations; # Added on 2024-07-22
+  cjs = lib.warn "cinnamon.cjs was moved to top-level. Please use pkgs.cjs directly." pkgs.cjs; # Added on 2024-07-22
   iso-flags-png-320x420 = lib.warn "cinnamon.iso-flags-png-320x420 was moved to top-level and renamed to pkgs.iso-flags-png-320x240." pkgs.iso-flags-png-320x240; # Added on 2024-07-14
   iso-flags-svg = throw "cinnamon.iso-flags-svg was removed because this is not used in Cinnamon. You can directly obtain the images from \"\${pkgs.iso-flags.src}/svg\"."; # Added on 2024-07-14
   folder-color-switcher = lib.warn "cinnamon.folder-color-switcher was moved to top-level. Please use pkgs.folder-color-switcher directly." pkgs.folder-color-switcher; # Added on 2024-07-14
