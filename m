From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 079/100] localsearch: Renamed from tracker-miners
Date: Sun, 11 Aug 2024 13:56:01 +0000
Message-ID: <333911.patch.bd9782dc896c@nixpkgs.nixlore.dev>
In-Reply-To: <333911@nixpkgs.nixlore.dev>
References: <333911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333911/commits/bd9782dc896caafcf7b445d11abca1d093b17f9c
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The project renamed in 3.8.

This commit is done by hand.
---
 .../services/desktops/gnome/localsearch.nix   |   6 +-
 .../graphics/gnome-photos/default.nix         |   4 +-
 .../gn/gnome-control-center/package.nix       |   4 +-
 pkgs/by-name/lo/localsearch/package.nix       | 146 +++++++++++++++++
 ...racker-landlock-nix-store-permission.patch |  15 ++
 pkgs/by-name/na/nautilus/package.nix          |   4 +-
 pkgs/by-name/tr/tracker-miners/package.nix    | 149 ------------------
 ...racker-landlock-nix-store-permission.patch |  15 --
 pkgs/top-level/aliases.nix                    |   1 +
 9 files changed, 171 insertions(+), 173 deletions(-)
 create mode 100644 pkgs/by-name/lo/localsearch/package.nix
 create mode 100644 pkgs/by-name/lo/localsearch/tracker-landlock-nix-store-permission.patch
 delete mode 100644 pkgs/by-name/tr/tracker-miners/package.nix
 delete mode 100644 pkgs/by-name/tr/tracker-miners/tracker-landlock-nix-store-permission.patch

diff --git a/nixos/modules/services/desktops/gnome/localsearch.nix b/nixos/modules/services/desktops/gnome/localsearch.nix
index 23eb363161ef..2b830f252f8c 100644
--- a/nixos/modules/services/desktops/gnome/localsearch.nix
+++ b/nixos/modules/services/desktops/gnome/localsearch.nix
@@ -35,11 +35,11 @@
 
   config = lib.mkIf config.services.gnome.localsearch.enable {
 
-    environment.systemPackages = [ pkgs.tracker-miners ];
+    environment.systemPackages = [ pkgs.localsearch ];
 
-    services.dbus.packages = [ pkgs.tracker-miners ];
+    services.dbus.packages = [ pkgs.localsearch ];
 
-    systemd.packages = [ pkgs.tracker-miners ];
+    systemd.packages = [ pkgs.localsearch ];
 
   };
 
diff --git a/pkgs/applications/graphics/gnome-photos/default.nix b/pkgs/applications/graphics/gnome-photos/default.nix
index d816adeb26ad..87455fede558 100644
--- a/pkgs/applications/graphics/gnome-photos/default.nix
+++ b/pkgs/applications/graphics/gnome-photos/default.nix
@@ -28,7 +28,7 @@
 , pkg-config
 , python3
 , tracker
-, tracker-miners
+, localsearch
 , wrapGAppsHook3
 }:
 
@@ -81,7 +81,7 @@ stdenv.mkDerivation rec {
     libportal-gtk3
     libhandy
     tracker
-    tracker-miners # For 'org.freedesktop.Tracker.Miner.Files' GSettings schema
+    localsearch # For 'org.freedesktop.Tracker.Miner.Files' GSettings schema
 
     at-spi2-core # for tests
   ];
diff --git a/pkgs/by-name/gn/gnome-control-center/package.nix b/pkgs/by-name/gn/gnome-control-center/package.nix
index c3f67a5a5098..e93caa6137c1 100644
--- a/pkgs/by-name/gn/gnome-control-center/package.nix
+++ b/pkgs/by-name/gn/gnome-control-center/package.nix
@@ -61,7 +61,7 @@
   shared-mime-info,
   sound-theme-freedesktop,
   tracker,
-  tracker-miners,
+  localsearch,
   tzdata,
   udisks2,
   upower,
@@ -145,7 +145,7 @@ stdenv.mkDerivation (finalAttrs: {
     polkit
     samba
     tracker
-    tracker-miners # for search locations dialog
+    localsearch # for search locations dialog
     udisks2
     upower
     # For animations in Mouse panel.
diff --git a/pkgs/by-name/lo/localsearch/package.nix b/pkgs/by-name/lo/localsearch/package.nix
new file mode 100644
index 000000000000..8f1185713c5a
--- /dev/null
+++ b/pkgs/by-name/lo/localsearch/package.nix
@@ -0,0 +1,146 @@
+{ stdenv
+, lib
+, fetchurl
+, asciidoc
+, docbook-xsl-nons
+, docbook_xml_dtd_45
+, gettext
+, itstool
+, libxslt
+, gexiv2
+, tracker
+, meson
+, mesonEmulatorHook
+, ninja
+, pkg-config
+, vala
+, wrapGAppsNoGuiHook
+, bzip2
+, dbus
+, exempi
+, giflib
+, glib
+, gobject-introspection
+, gnome
+, gst_all_1
+, icu
+, json-glib
+, libcue
+, libexif
+, libgsf
+, libgudev
+, libgxps
+, libiptcdata
+, libjpeg
+, libosinfo
+, libpng
+, libseccomp
+, libtiff
+, libuuid
+, libxml2
+, networkmanager
+, poppler
+, systemd
+, taglib
+, upower
+, totem-pl-parser
+, e2fsprogs
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "localsearch";
+  version = "3.8.beta";
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/localsearch/${lib.versions.majorMinor finalAttrs.version}/localsearch-${finalAttrs.version}.tar.xz";
+    hash = "sha256-KPolJ/pOty5MBj3Jk1ydPQzvxB3O7HP8knQz3E7SBqk=";
+  };
+
+  patches = [
+    ./tracker-landlock-nix-store-permission.patch
+  ];
+
+  nativeBuildInputs = [
+    asciidoc
+    docbook-xsl-nons
+    docbook_xml_dtd_45
+    gettext
+    glib
+    gobject-introspection
+    itstool
+    libxslt
+    meson
+    ninja
+    pkg-config
+    vala
+    wrapGAppsNoGuiHook
+  ] ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
+    mesonEmulatorHook
+  ];
+
+  # TODO: add libenca, libosinfo
+  buildInputs = [
+    bzip2
+    dbus
+    exempi
+    giflib
+    gexiv2
+    totem-pl-parser
+    tracker
+    gst_all_1.gst-plugins-base
+    gst_all_1.gst-plugins-good
+    gst_all_1.gst-plugins-bad
+    gst_all_1.gst-plugins-ugly
+    gst_all_1.gstreamer
+    gst_all_1.gst-libav
+    icu
+    json-glib
+    libcue
+    libexif
+    libgsf
+    libgudev
+    libgxps
+    libiptcdata
+    libjpeg
+    libosinfo
+    libpng
+    libtiff
+    libuuid
+    libxml2
+    poppler
+    taglib
+  ] ++ lib.optionals stdenv.hostPlatform.isLinux [
+    libseccomp
+    networkmanager
+    systemd
+    upower
+  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    e2fsprogs
+  ];
+
+  mesonFlags = [
+    # TODO: tests do not like our sandbox
+    "-Dfunctional_tests=false"
+  ] ++ lib.optionals (!stdenv.hostPlatform.isLinux) [
+    "-Dbattery_detection=none"
+    "-Dnetwork_manager=disabled"
+    "-Dsystemd_user_services=false"
+  ];
+
+  postInstall = ''
+    glib-compile-schemas "$out/share/glib-2.0/schemas"
+  '';
+
+  passthru = {
+    updateScript = gnome.updateScript { packageName = "localsearch"; };
+  };
+
+  meta = {
+    homepage = "https://gitlab.gnome.org/GNOME/localsearch";
+    description = "Desktop-neutral user information store, search tool and indexer";
+    maintainers = lib.teams.gnome.members;
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.unix;
+    mainProgram = "localsearch";
+  };
+})
diff --git a/pkgs/by-name/lo/localsearch/tracker-landlock-nix-store-permission.patch b/pkgs/by-name/lo/localsearch/tracker-landlock-nix-store-permission.patch
new file mode 100644
index 000000000000..4715241ee628
--- /dev/null
+++ b/pkgs/by-name/lo/localsearch/tracker-landlock-nix-store-permission.patch
@@ -0,0 +1,15 @@
+diff --git a/src/libtracker-miners-common/tracker-landlock.c b/src/libtracker-miners-common/tracker-landlock.c
+index 6d4510be1..1de5d5a90 100644
+--- a/src/libtracker-miners-common/tracker-landlock.c
++++ b/src/libtracker-miners-common/tracker-landlock.c
+@@ -184,6 +184,10 @@ gboolean
+ tracker_landlock_init (const gchar * const *indexed_folders)
+ {
+ 	TrackerLandlockRule stock_rules[] = {
++		{ "/nix/store",
++		 (LANDLOCK_ACCESS_FS_EXECUTE |
++		  LANDLOCK_ACCESS_FS_READ_FILE |
++		  LANDLOCK_ACCESS_FS_READ_DIR) },
+ 		/* Allow access to the executable itself */
+ 		{ LIBEXECDIR "/tracker-extract-3",
+ 		 LANDLOCK_ACCESS_FS_READ_FILE |
diff --git a/pkgs/by-name/na/nautilus/package.nix b/pkgs/by-name/na/nautilus/package.nix
index 8fd138e9f556..70a611cb50e7 100644
--- a/pkgs/by-name/na/nautilus/package.nix
+++ b/pkgs/by-name/na/nautilus/package.nix
@@ -26,7 +26,7 @@
   librsvg,
   webp-pixbuf-loader,
   tracker,
-  tracker-miners,
+  localsearch,
   gexiv2,
   libselinux,
   libcloudproviders,
@@ -90,7 +90,7 @@ stdenv.mkDerivation (finalAttrs: {
     libcloudproviders
     shared-mime-info
     tracker
-    tracker-miners
+    localsearch
     gnome-autoar
   ];
 
diff --git a/pkgs/by-name/tr/tracker-miners/package.nix b/pkgs/by-name/tr/tracker-miners/package.nix
deleted file mode 100644
index 865e9f4125b7..000000000000
--- a/pkgs/by-name/tr/tracker-miners/package.nix
+++ /dev/null
@@ -1,149 +0,0 @@
-{ stdenv
-, lib
-, fetchurl
-, asciidoc
-, docbook-xsl-nons
-, docbook_xml_dtd_45
-, gettext
-, itstool
-, libxslt
-, gexiv2
-, tracker
-, meson
-, mesonEmulatorHook
-, ninja
-, pkg-config
-, vala
-, wrapGAppsNoGuiHook
-, bzip2
-, dbus
-, exempi
-, giflib
-, glib
-, gobject-introspection
-, gnome
-, gst_all_1
-, icu
-, json-glib
-, libcue
-, libexif
-, libgsf
-, libgudev
-, libgxps
-, libiptcdata
-, libjpeg
-, libosinfo
-, libpng
-, libseccomp
-, libtiff
-, libuuid
-, libxml2
-, networkmanager
-, poppler
-, systemd
-, taglib
-, upower
-, totem-pl-parser
-, e2fsprogs
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "localsearch";
-  version = "3.8.beta";
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/localsearch/${lib.versions.majorMinor finalAttrs.version}/localsearch-${finalAttrs.version}.tar.xz";
-    hash = "sha256-KPolJ/pOty5MBj3Jk1ydPQzvxB3O7HP8knQz3E7SBqk=";
-  };
-
-  patches = [
-    ./tracker-landlock-nix-store-permission.patch
-  ];
-
-  nativeBuildInputs = [
-    asciidoc
-    docbook-xsl-nons
-    docbook_xml_dtd_45
-    gettext
-    glib
-    gobject-introspection
-    itstool
-    libxslt
-    meson
-    ninja
-    pkg-config
-    vala
-    wrapGAppsNoGuiHook
-  ] ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
-    mesonEmulatorHook
-  ];
-
-  # TODO: add libenca, libosinfo
-  buildInputs = [
-    bzip2
-    dbus
-    exempi
-    giflib
-    gexiv2
-    totem-pl-parser
-    tracker
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
-    gst_all_1.gst-plugins-bad
-    gst_all_1.gst-plugins-ugly
-    gst_all_1.gstreamer
-    gst_all_1.gst-libav
-    icu
-    json-glib
-    libcue
-    libexif
-    libgsf
-    libgudev
-    libgxps
-    libiptcdata
-    libjpeg
-    libosinfo
-    libpng
-    libtiff
-    libuuid
-    libxml2
-    poppler
-    taglib
-  ] ++ lib.optionals stdenv.hostPlatform.isLinux [
-    libseccomp
-    networkmanager
-    systemd
-    upower
-  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    e2fsprogs
-  ];
-
-  mesonFlags = [
-    # TODO: tests do not like our sandbox
-    "-Dfunctional_tests=false"
-  ] ++ lib.optionals (!stdenv.hostPlatform.isLinux) [
-    "-Dbattery_detection=none"
-    "-Dnetwork_manager=disabled"
-    "-Dsystemd_user_services=false"
-  ];
-
-  postInstall = ''
-    glib-compile-schemas "$out/share/glib-2.0/schemas"
-  '';
-
-  passthru = {
-    updateScript = gnome.updateScript {
-      packageName = "localsearch";
-      attrPath = "tracker-miners";
-    };
-  };
-
-  meta = {
-    homepage = "https://gitlab.gnome.org/GNOME/localsearch";
-    description = "Desktop-neutral user information store, search tool and indexer";
-    maintainers = lib.teams.gnome.members;
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.unix;
-    mainProgram = "localsearch";
-  };
-})
diff --git a/pkgs/by-name/tr/tracker-miners/tracker-landlock-nix-store-permission.patch b/pkgs/by-name/tr/tracker-miners/tracker-landlock-nix-store-permission.patch
deleted file mode 100644
index 4715241ee628..000000000000
--- a/pkgs/by-name/tr/tracker-miners/tracker-landlock-nix-store-permission.patch
+++ /dev/null
@@ -1,15 +0,0 @@
-diff --git a/src/libtracker-miners-common/tracker-landlock.c b/src/libtracker-miners-common/tracker-landlock.c
-index 6d4510be1..1de5d5a90 100644
---- a/src/libtracker-miners-common/tracker-landlock.c
-+++ b/src/libtracker-miners-common/tracker-landlock.c
-@@ -184,6 +184,10 @@ gboolean
- tracker_landlock_init (const gchar * const *indexed_folders)
- {
- 	TrackerLandlockRule stock_rules[] = {
-+		{ "/nix/store",
-+		 (LANDLOCK_ACCESS_FS_EXECUTE |
-+		  LANDLOCK_ACCESS_FS_READ_FILE |
-+		  LANDLOCK_ACCESS_FS_READ_DIR) },
- 		/* Allow access to the executable itself */
- 		{ LIBEXECDIR "/tracker-extract-3",
- 		 LANDLOCK_ACCESS_FS_READ_FILE |
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 3a78a94a5623..754dce675f90 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1612,6 +1612,7 @@ mapAliases {
   transmission-qt = lib.warn (transmission3Warning {suffix = "-qt";}) transmission_3-qt; # Added 2024-06-10
   treefmt = treefmt2; # 2024-06-28
   libtransmission = lib.warn (transmission3Warning {prefix = "lib";}) libtransmission_3; # Added 2024-06-10
+  tracker-miners = lib.warn "tracker-miners has been renamed to localsearch" localsearch; # Added 2024-09-30
   transfig = fig2dev; # Added 2022-02-15
   transifex-client = transifex-cli; # Added 2023-12-29
   trfl = throw "trfl has been removed, because it has not received an update for 3 years and was broken"; # Added 2024-07-25
