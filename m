From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/93] gnome-software: Move from gnome scope to top-level
Date: Sun, 11 Aug 2024 14:14:08 +0000
Message-ID: <333917.patch.967bb64c1672@nixpkgs.nixlore.dev>
In-Reply-To: <333917@nixpkgs.nixlore.dev>
References: <333917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333917/commits/967bb64c16724a1c37698d8ca59aaba9bd9ca6ba
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/x11/desktop-managers/gnome.nix   |   3 +-
 .../by-name/gn/gnome-software/fix-paths.patch |  11 ++
 pkgs/by-name/gn/gnome-software/package.nix    | 122 +++++++++++++++++
 .../gnome/core/gnome-software/default.nix     | 125 ------------------
 .../gnome/core/gnome-software/fix-paths.patch |  11 --
 pkgs/desktops/gnome/default.nix               |   3 +-
 6 files changed, 135 insertions(+), 140 deletions(-)
 create mode 100644 pkgs/by-name/gn/gnome-software/fix-paths.patch
 create mode 100644 pkgs/by-name/gn/gnome-software/package.nix
 delete mode 100644 pkgs/desktops/gnome/core/gnome-software/default.nix
 delete mode 100644 pkgs/desktops/gnome/core/gnome-software/fix-paths.patch

diff --git a/nixos/modules/services/x11/desktop-managers/gnome.nix b/nixos/modules/services/x11/desktop-managers/gnome.nix
index 9b17226a5bf1..cf54adc1a24c 100644
--- a/nixos/modules/services/x11/desktop-managers/gnome.nix
+++ b/nixos/modules/services/x11/desktop-managers/gnome.nix
@@ -395,7 +395,6 @@ in
     # Adapt from https://gitlab.gnome.org/GNOME/gnome-build-meta/-/blob/gnome-45/elements/core/meta-gnome-core-utilities.bst
     (lib.mkIf serviceCfg.core-utilities.enable {
       environment.systemPackages =
-        with pkgs.gnome;
         utils.removePackagesByName
           ([
             pkgs.baobab
@@ -423,7 +422,7 @@ in
           ] ++ lib.optionals config.services.flatpak.enable [
             # Since PackageKit Nix support is not there yet,
             # only install gnome-software if flatpak is enabled.
-            gnome-software
+            pkgs.gnome-software
           ])
           config.environment.gnome.excludePackages;
 
diff --git a/pkgs/by-name/gn/gnome-software/fix-paths.patch b/pkgs/by-name/gn/gnome-software/fix-paths.patch
new file mode 100644
index 000000000000..6f443a8a43ed
--- /dev/null
+++ b/pkgs/by-name/gn/gnome-software/fix-paths.patch
@@ -0,0 +1,11 @@
+--- a/src/gs-language.c
++++ b/src/gs-language.c
+@@ -95,7 +95,7 @@
+ 	g_autoptr(GMarkupParseContext) context = NULL;
+ 
+ 	/* find filename */
+-	filename = g_build_filename (DATADIR, "xml", "iso-codes", "iso_639.xml", NULL);
++	filename = g_build_filename ("@isocodes@", "share", "xml", "iso-codes", "iso_639.xml", NULL);
+ 	if (!g_file_test (filename, G_FILE_TEST_EXISTS)) {
+ 		g_free (filename);
+ 		filename = g_build_filename ("/usr", "share", "xml", "iso-codes", "iso_639.xml", NULL);
diff --git a/pkgs/by-name/gn/gnome-software/package.nix b/pkgs/by-name/gn/gnome-software/package.nix
new file mode 100644
index 000000000000..8636bb0d3b36
--- /dev/null
+++ b/pkgs/by-name/gn/gnome-software/package.nix
@@ -0,0 +1,122 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  substituteAll,
+  pkg-config,
+  meson,
+  ninja,
+  gettext,
+  gnome,
+  wrapGAppsHook4,
+  packagekit,
+  ostree,
+  glib,
+  appstream,
+  libsoup_3,
+  libadwaita,
+  polkit,
+  isocodes,
+  gspell,
+  libxslt,
+  gobject-introspection,
+  flatpak,
+  fwupd,
+  gtk4,
+  gsettings-desktop-schemas,
+  gnome-desktop,
+  libgudev,
+  libxmlb,
+  malcontent,
+  json-glib,
+  glib-networking,
+  libsecret,
+  valgrind-light,
+  docbook-xsl-nons,
+  docbook_xml_dtd_42,
+  docbook_xml_dtd_43,
+  gtk-doc,
+  desktop-file-utils,
+  libsysprof-capture,
+  gst_all_1,
+}:
+
+let
+  withFwupd = stdenv.hostPlatform.isx86;
+in
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gnome-software";
+  version = "46.4";
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/gnome-software/${lib.versions.major finalAttrs.version}/gnome-software-${finalAttrs.version}.tar.xz";
+    hash = "sha256-ZVTR3gfnxjUtqLBjhP6hPaZJnXHAW1rQANjiHLFT9a8=";
+  };
+
+  patches = [
+    (substituteAll {
+      src = ./fix-paths.patch;
+      inherit isocodes;
+    })
+  ];
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    gettext
+    wrapGAppsHook4
+    libxslt
+    docbook_xml_dtd_42
+    docbook_xml_dtd_43
+    valgrind-light
+    docbook-xsl-nons
+    gtk-doc
+    desktop-file-utils
+    gobject-introspection
+  ];
+
+  buildInputs = [
+    gtk4
+    glib
+    glib-networking
+    packagekit
+    appstream
+    libsoup_3
+    libadwaita
+    gsettings-desktop-schemas
+    gnome-desktop
+    gspell
+    json-glib
+    libsecret
+    ostree
+    polkit
+    flatpak
+    libgudev
+    libxmlb
+    malcontent
+    libsysprof-capture
+    # For video screenshots
+    gst_all_1.gst-plugins-base
+    gst_all_1.gst-plugins-good
+  ] ++ lib.optionals withFwupd [ fwupd ];
+
+  mesonFlags = [
+    # Requires /etc/machine-id, D-Bus system bus, etc.
+    "-Dtests=false"
+  ] ++ lib.optionals (!withFwupd) [ "-Dfwupd=false" ];
+
+  passthru = {
+    updateScript = gnome.updateScript { packageName = "gnome-software"; };
+  };
+
+  meta = with lib; {
+    description = "Software store that lets you install and update applications and system extensions";
+    mainProgram = "gnome-software";
+    homepage = "https://apps.gnome.org/Software/";
+    license = licenses.gpl2Plus;
+    maintainers = teams.gnome.members;
+    platforms = platforms.linux;
+  };
+})
diff --git a/pkgs/desktops/gnome/core/gnome-software/default.nix b/pkgs/desktops/gnome/core/gnome-software/default.nix
deleted file mode 100644
index c7d2dc271f7a..000000000000
--- a/pkgs/desktops/gnome/core/gnome-software/default.nix
+++ /dev/null
@@ -1,125 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  substituteAll,
-  pkg-config,
-  meson,
-  ninja,
-  gettext,
-  gnome,
-  wrapGAppsHook4,
-  packagekit,
-  ostree,
-  glib,
-  appstream,
-  libsoup_3,
-  libadwaita,
-  polkit,
-  isocodes,
-  gspell,
-  libxslt,
-  gobject-introspection,
-  flatpak,
-  fwupd,
-  gtk4,
-  gsettings-desktop-schemas,
-  gnome-desktop,
-  libgudev,
-  libxmlb,
-  malcontent,
-  json-glib,
-  glib-networking,
-  libsecret,
-  valgrind-light,
-  docbook-xsl-nons,
-  docbook_xml_dtd_42,
-  docbook_xml_dtd_43,
-  gtk-doc,
-  desktop-file-utils,
-  libsysprof-capture,
-  gst_all_1,
-}:
-
-let
-  withFwupd = stdenv.hostPlatform.isx86;
-in
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "gnome-software";
-  version = "46.4";
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/gnome-software/${lib.versions.major finalAttrs.version}/gnome-software-${finalAttrs.version}.tar.xz";
-    hash = "sha256-ZVTR3gfnxjUtqLBjhP6hPaZJnXHAW1rQANjiHLFT9a8=";
-  };
-
-  patches = [
-    (substituteAll {
-      src = ./fix-paths.patch;
-      inherit isocodes;
-    })
-  ];
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-    gettext
-    wrapGAppsHook4
-    libxslt
-    docbook_xml_dtd_42
-    docbook_xml_dtd_43
-    valgrind-light
-    docbook-xsl-nons
-    gtk-doc
-    desktop-file-utils
-    gobject-introspection
-  ];
-
-  buildInputs = [
-    gtk4
-    glib
-    glib-networking
-    packagekit
-    appstream
-    libsoup_3
-    libadwaita
-    gsettings-desktop-schemas
-    gnome-desktop
-    gspell
-    json-glib
-    libsecret
-    ostree
-    polkit
-    flatpak
-    libgudev
-    libxmlb
-    malcontent
-    libsysprof-capture
-    # For video screenshots
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
-  ] ++ lib.optionals withFwupd [ fwupd ];
-
-  mesonFlags = [
-    # Requires /etc/machine-id, D-Bus system bus, etc.
-    "-Dtests=false"
-  ] ++ lib.optionals (!withFwupd) [ "-Dfwupd=false" ];
-
-  passthru = {
-    updateScript = gnome.updateScript {
-      packageName = "gnome-software";
-      attrPath = "gnome.gnome-software";
-    };
-  };
-
-  meta = with lib; {
-    description = "Software store that lets you install and update applications and system extensions";
-    mainProgram = "gnome-software";
-    homepage = "https://apps.gnome.org/Software/";
-    license = licenses.gpl2Plus;
-    maintainers = teams.gnome.members;
-    platforms = platforms.linux;
-  };
-})
diff --git a/pkgs/desktops/gnome/core/gnome-software/fix-paths.patch b/pkgs/desktops/gnome/core/gnome-software/fix-paths.patch
deleted file mode 100644
index 6f443a8a43ed..000000000000
--- a/pkgs/desktops/gnome/core/gnome-software/fix-paths.patch
+++ /dev/null
@@ -1,11 +0,0 @@
---- a/src/gs-language.c
-+++ b/src/gs-language.c
-@@ -95,7 +95,7 @@
- 	g_autoptr(GMarkupParseContext) context = NULL;
- 
- 	/* find filename */
--	filename = g_build_filename (DATADIR, "xml", "iso-codes", "iso_639.xml", NULL);
-+	filename = g_build_filename ("@isocodes@", "share", "xml", "iso-codes", "iso_639.xml", NULL);
- 	if (!g_file_test (filename, G_FILE_TEST_EXISTS)) {
- 		g_free (filename);
- 		filename = g_build_filename ("/usr", "share", "xml", "iso-codes", "iso_639.xml", NULL);
diff --git a/pkgs/desktops/gnome/default.nix b/pkgs/desktops/gnome/default.nix
index 6a4827fae437..fdbd7b8e796f 100644
--- a/pkgs/desktops/gnome/default.nix
+++ b/pkgs/desktops/gnome/default.nix
@@ -47,8 +47,6 @@ in
   # Using 43 to match Mutter used in Pantheon
   gnome-settings-daemon43 = callPackage ./core/gnome-settings-daemon/43 { };
 
-  gnome-software = callPackage ./core/gnome-software { };
-
   gvfs = pkgs.gvfs.override { gnomeSupport = true; };
 
   mutter = callPackage ./core/mutter { };
@@ -179,6 +177,7 @@ in
   gnome-packagekit = lib.warn "The ‘gnome.gnome-packagekit’ was moved to top-level. Please use ‘pkgs.gnome-packagekit’ directly." pkgs.gnome-packagekit; # Added on 2024-06-22.
   gnome-power-manager = lib.warn "The ‘gnome.gnome-power-manager’ was moved to top-level. Please use ‘pkgs.gnome-power-manager’ directly." pkgs.gnome-power-manager; # Added on 2024-08-11.
   gnome-screenshot = lib.warn "The ‘gnome.gnome-screenshot’ was moved to top-level. Please use ‘pkgs.gnome-screenshot’ directly." pkgs.gnome-screenshot; # Added on 2024-06-22.
+  gnome-software = lib.warn "The ‘gnome.gnome-software’ was moved to top-level. Please use ‘pkgs.gnome-software’ directly." pkgs.gnome-software; # Added on 2024-08-11.
   gnome-sound-recorder = lib.warn "The ‘gnome.gnome-sound-recorder’ was moved to top-level. Please use ‘pkgs.gnome-sound-recorder’ directly." pkgs.gnome-sound-recorder; # Added on 2024-08-11.
   gnome-system-monitor = lib.warn "The ‘gnome.gnome-system-monitor’ was moved to top-level. Please use ‘pkgs.gnome-system-monitor’ directly." pkgs.gnome-system-monitor; # Added on 2024-06-22.
   gnome-terminal = lib.warn "The ‘gnome.gnome-terminal’ was moved to top-level. Please use ‘pkgs.gnome-terminal’ directly." pkgs.gnome-terminal; # Added on 2024-06-13.
