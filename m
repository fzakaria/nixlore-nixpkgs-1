From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] geocode-glib: drop, geocode-glib_2: refactor
Date: Wed, 16 Apr 2025 07:18:42 +0000
Message-ID: <399091.patch.8a11a371d9b9@nixpkgs.nixlore.dev>
In-Reply-To: <399091@nixpkgs.nixlore.dev>
References: <399091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399091/commits/8a11a371d9b9cf63d70edbd85fd2344a95da5def
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../geocode-glib/installed-tests-path.patch   | 26 ------
 pkgs/by-name/ge/geocode-glib/package.nix      | 80 ------------------
 .../geocode-glib_2/installed-tests-path.patch | 26 ++++++
 pkgs/by-name/ge/geocode-glib_2/package.nix    | 82 +++++++++++++++++++
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  4 -
 6 files changed, 109 insertions(+), 110 deletions(-)
 delete mode 100644 pkgs/by-name/ge/geocode-glib/installed-tests-path.patch
 delete mode 100644 pkgs/by-name/ge/geocode-glib/package.nix
 create mode 100644 pkgs/by-name/ge/geocode-glib_2/installed-tests-path.patch
 create mode 100644 pkgs/by-name/ge/geocode-glib_2/package.nix

diff --git a/pkgs/by-name/ge/geocode-glib/installed-tests-path.patch b/pkgs/by-name/ge/geocode-glib/installed-tests-path.patch
deleted file mode 100644
index e5f24abdddd1..000000000000
--- a/pkgs/by-name/ge/geocode-glib/installed-tests-path.patch
+++ /dev/null
@@ -1,26 +0,0 @@
-diff --git a/geocode-glib/tests/meson.build b/geocode-glib/tests/meson.build
-index 5cd1fca..c2f9a9d 100644
---- a/geocode-glib/tests/meson.build
-+++ b/geocode-glib/tests/meson.build
-@@ -1,5 +1,5 @@
--install_dir = get_option('prefix') / get_option('datadir') / 'installed-tests' / library_name
--install_bindir = get_option('prefix') / get_option('libexecdir') / library_name
-+install_dir = get_option('installed_test_prefix') / 'share' / 'installed-tests' / library_name
-+install_bindir = get_option('installed_test_prefix') / 'libexec' / library_name
- 
- e = executable('geo-uri',
-                'geo-uri.c',
-diff --git a/meson_options.txt b/meson_options.txt
-index 62b713d..1454416 100644
---- a/meson_options.txt
-+++ b/meson_options.txt
-@@ -1,6 +1,9 @@
- option('enable-installed-tests',
-        type: 'boolean', value: true,
-        description: 'Build & install test programs')
-+option('installed_test_prefix',
-+       type: 'string', value: '',
-+       description: 'Prefix for installed tests')
- option('enable-introspection',
-         type: 'boolean', value: true,
-         description: 'Whether to enable the introspection generation')
diff --git a/pkgs/by-name/ge/geocode-glib/package.nix b/pkgs/by-name/ge/geocode-glib/package.nix
deleted file mode 100644
index 9461c9fcb412..000000000000
--- a/pkgs/by-name/ge/geocode-glib/package.nix
+++ /dev/null
@@ -1,80 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchurl,
-  meson,
-  mesonEmulatorHook,
-  ninja,
-  pkg-config,
-  gettext,
-  gtk-doc,
-  docbook-xsl-nons,
-  gobject-introspection,
-  gnome,
-  libsoup_2_4,
-  json-glib,
-  glib,
-  nixosTests,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "geocode-glib";
-  version = "3.26.4";
-
-  outputs = [
-    "out"
-    "dev"
-    "devdoc"
-    "installedTests"
-  ];
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/geocode-glib/${lib.versions.majorMinor version}/geocode-glib-${version}.tar.xz";
-    sha256 = "LZpoJtFYRwRJoXOHEiFZbaD4Pr3P+YuQxwSQiQVqN6o=";
-  };
-
-  patches = [
-    ./installed-tests-path.patch
-  ];
-
-  nativeBuildInputs =
-    [
-      meson
-      ninja
-      pkg-config
-      gettext
-      gtk-doc
-      docbook-xsl-nons
-      gobject-introspection
-    ]
-    ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
-      mesonEmulatorHook
-    ];
-
-  buildInputs = [
-    glib
-    libsoup_2_4
-    json-glib
-  ];
-
-  mesonFlags = [
-    "-Dsoup2=${lib.boolToString (lib.versionOlder libsoup_2_4.version "2.99")}"
-    "-Dinstalled_test_prefix=${placeholder "installedTests"}"
-  ];
-
-  passthru = {
-    updateScript = gnome.updateScript {
-      packageName = pname;
-    };
-    tests = {
-      installed-tests = nixosTests.installed-tests.geocode-glib;
-    };
-  };
-
-  meta = with lib; {
-    description = "Convenience library for the geocoding and reverse geocoding using Nominatim service";
-    license = licenses.lgpl2Plus;
-    maintainers = teams.gnome.members;
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/by-name/ge/geocode-glib_2/installed-tests-path.patch b/pkgs/by-name/ge/geocode-glib_2/installed-tests-path.patch
new file mode 100644
index 000000000000..e5f24abdddd1
--- /dev/null
+++ b/pkgs/by-name/ge/geocode-glib_2/installed-tests-path.patch
@@ -0,0 +1,26 @@
+diff --git a/geocode-glib/tests/meson.build b/geocode-glib/tests/meson.build
+index 5cd1fca..c2f9a9d 100644
+--- a/geocode-glib/tests/meson.build
++++ b/geocode-glib/tests/meson.build
+@@ -1,5 +1,5 @@
+-install_dir = get_option('prefix') / get_option('datadir') / 'installed-tests' / library_name
+-install_bindir = get_option('prefix') / get_option('libexecdir') / library_name
++install_dir = get_option('installed_test_prefix') / 'share' / 'installed-tests' / library_name
++install_bindir = get_option('installed_test_prefix') / 'libexec' / library_name
+ 
+ e = executable('geo-uri',
+                'geo-uri.c',
+diff --git a/meson_options.txt b/meson_options.txt
+index 62b713d..1454416 100644
+--- a/meson_options.txt
++++ b/meson_options.txt
+@@ -1,6 +1,9 @@
+ option('enable-installed-tests',
+        type: 'boolean', value: true,
+        description: 'Build & install test programs')
++option('installed_test_prefix',
++       type: 'string', value: '',
++       description: 'Prefix for installed tests')
+ option('enable-introspection',
+         type: 'boolean', value: true,
+         description: 'Whether to enable the introspection generation')
diff --git a/pkgs/by-name/ge/geocode-glib_2/package.nix b/pkgs/by-name/ge/geocode-glib_2/package.nix
new file mode 100644
index 000000000000..46cf04ba34d4
--- /dev/null
+++ b/pkgs/by-name/ge/geocode-glib_2/package.nix
@@ -0,0 +1,82 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  meson,
+  mesonEmulatorHook,
+  ninja,
+  pkg-config,
+  gettext,
+  gtk-doc,
+  docbook-xsl-nons,
+  gobject-introspection,
+  gnome,
+  libsoup_3,
+  json-glib,
+  glib,
+  nixosTests,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "geocode-glib";
+  version = "3.26.4";
+
+  outputs = [
+    "out"
+    "dev"
+    "devdoc"
+    "installedTests"
+  ];
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/geocode-glib/${lib.versions.majorMinor finalAttrs.version}/geocode-glib-${finalAttrs.version}.tar.xz";
+    sha256 = "LZpoJtFYRwRJoXOHEiFZbaD4Pr3P+YuQxwSQiQVqN6o=";
+  };
+
+  patches = [
+    ./installed-tests-path.patch
+  ];
+
+  nativeBuildInputs =
+    [
+      meson
+      ninja
+      pkg-config
+      gettext
+      gtk-doc
+      docbook-xsl-nons
+      gobject-introspection
+    ]
+    ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
+      mesonEmulatorHook
+    ];
+
+  buildInputs = [
+    glib
+    libsoup_3
+    json-glib
+  ];
+
+  mesonFlags = [
+    "-Dsoup2=false"
+    "-Dinstalled_test_prefix=${placeholder "installedTests"}"
+  ];
+
+  passthru = {
+    updateScript = gnome.updateScript {
+      packageName = "geocode-glib";
+    };
+    tests = {
+      installed-tests = nixosTests.installed-tests.geocode-glib;
+    };
+  };
+
+  meta = {
+    changelog = "https://gitlab.gnome.org/GNOME/geocode-glib/-/blob/${finalAttrs.version}/NEWS?ref_type=tags";
+    description = "Convenience library for the geocoding and reverse geocoding using Nominatim service";
+    homepage = "https://gitlab.gnome.org/GNOME/geocode-glib";
+    license = lib.licenses.lgpl2Plus;
+    maintainers = lib.teams.gnome.members;
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 6010ea721ff8..277501407cf0 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -669,6 +669,7 @@ mapAliases {
   gcj6 = throw "gcj6 has been removed from Nixpkgs, as it is unmaintained and obsolete"; # Added 2024-09-13
   gcolor2 = throw "'gcolor2' has been removed due to lack of maintenance upstream and depending on gtk2. Consider using 'gcolor3' or 'eyedropper' instead"; # Added 2024-09-15
   gdome2 = throw "'gdome2' has been removed from nixpkgs, as it is umaintained and obsolete"; # Added 2024-12-29
+  geocode-glib = "throw 'geocode-glib' has been removed, as it was unused and used outdated libraries"; # Added 2025-04-16
   geos_3_11 = throw "geos_3_11 has been removed from nixpgks. Please use a more recent 'geos' instead.";
   gfortran48 = throw "'gfortran48' has been removed from nixpkgs"; # Added 2024-09-10
   gfortran49 = throw "'gfortran49' has been removed from nixpkgs"; # Added 2024-09-11
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b2ed9d41c624..9b2e641404fc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9415,10 +9415,6 @@ with pkgs;
 
   geoclue2-with-demo-agent = geoclue2.override { withDemoAgent = true; };
 
-  geocode-glib_2 = geocode-glib.override {
-    libsoup_2_4 = libsoup_3;
-  };
-
   geoipWithDatabase = makeOverridable (callPackage ../development/libraries/geoip) {
     drvName = "geoip-tools";
     geoipDatabase = geolite-legacy;
