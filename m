From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/93] gnome-clocks: Move from gnome scope to top-level
Date: Sun, 11 Aug 2024 14:13:39 +0000
Message-ID: <333917.patch.dcfb124855c8@nixpkgs.nixlore.dev>
In-Reply-To: <333917@nixpkgs.nixlore.dev>
References: <333917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333917/commits/dcfb124855c8e0dc1316b675c4c36d1251867125
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/x11/desktop-managers/gnome.nix   |  2 +-
 pkgs/by-name/gn/gnome-clocks/package.nix      | 90 ++++++++++++++++++
 .../gnome/apps/gnome-clocks/default.nix       | 93 -------------------
 pkgs/desktops/gnome/default.nix               |  3 +-
 4 files changed, 92 insertions(+), 96 deletions(-)
 create mode 100644 pkgs/by-name/gn/gnome-clocks/package.nix
 delete mode 100644 pkgs/desktops/gnome/apps/gnome-clocks/default.nix

diff --git a/nixos/modules/services/x11/desktop-managers/gnome.nix b/nixos/modules/services/x11/desktop-managers/gnome.nix
index 3dddb260263a..e43adf9d8ab8 100644
--- a/nixos/modules/services/x11/desktop-managers/gnome.nix
+++ b/nixos/modules/services/x11/desktop-managers/gnome.nix
@@ -404,7 +404,7 @@ in
             pkgs.gnome-calculator
             pkgs.gnome-calendar
             pkgs.gnome-characters
-            gnome-clocks
+            pkgs.gnome-clocks
             pkgs.gnome-console
             gnome-contacts
             pkgs.gnome-font-viewer
diff --git a/pkgs/by-name/gn/gnome-clocks/package.nix b/pkgs/by-name/gn/gnome-clocks/package.nix
new file mode 100644
index 000000000000..5828a26a149a
--- /dev/null
+++ b/pkgs/by-name/gn/gnome-clocks/package.nix
@@ -0,0 +1,90 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  meson,
+  ninja,
+  gettext,
+  pkg-config,
+  wrapGAppsHook4,
+  itstool,
+  desktop-file-utils,
+  vala,
+  libxml2,
+  gtk4,
+  glib,
+  gsettings-desktop-schemas,
+  gnome-desktop,
+  geocode-glib_2,
+  gnome,
+  gdk-pixbuf,
+  geoclue2,
+  gst_all_1,
+  libgweather,
+  libadwaita,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gnome-clocks";
+  version = "46.0";
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/gnome-clocks/${lib.versions.major finalAttrs.version}/gnome-clocks-${finalAttrs.version}.tar.xz";
+    hash = "sha256-6qPFeM3O+XVOZotWJnCbc/NSZxAjX0tyB20v9JpPmcc=";
+  };
+
+  nativeBuildInputs = [
+    vala
+    meson
+    ninja
+    pkg-config
+    gettext
+    itstool
+    wrapGAppsHook4
+    desktop-file-utils
+    libxml2
+  ];
+
+  buildInputs =
+    [
+      gtk4
+      glib
+      gsettings-desktop-schemas
+      gdk-pixbuf
+      gnome-desktop
+      geocode-glib_2
+      geoclue2
+      libgweather
+      libadwaita
+    ]
+    ++ (with gst_all_1; [
+      # GStreamer plugins needed for Alarms
+      gstreamer
+      gst-plugins-base
+      gst-plugins-good
+    ]);
+
+  doCheck = true;
+
+  passthru = {
+    updateScript = gnome.updateScript { packageName = "gnome-clocks"; };
+  };
+
+  meta = {
+    homepage = "https://apps.gnome.org/Clocks/";
+    description = "A simple and elegant clock application for GNOME";
+    longDescription = ''
+      A simple and elegant clock application. It includes world clocks, alarms,
+      a stopwatch, and timers.
+
+      - Show the time in different cities around the world
+      - Set alarms to wake you up
+      - Measure elapsed time with an accurate stopwatch
+      - Set timers to properly cook your food
+    '';
+    mainProgram = "gnome-clocks";
+    maintainers = lib.teams.gnome.members;
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/desktops/gnome/apps/gnome-clocks/default.nix b/pkgs/desktops/gnome/apps/gnome-clocks/default.nix
deleted file mode 100644
index 6a9eb730ec41..000000000000
--- a/pkgs/desktops/gnome/apps/gnome-clocks/default.nix
+++ /dev/null
@@ -1,93 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchurl,
-  meson,
-  ninja,
-  gettext,
-  pkg-config,
-  wrapGAppsHook4,
-  itstool,
-  desktop-file-utils,
-  vala,
-  libxml2,
-  gtk4,
-  glib,
-  gsettings-desktop-schemas,
-  gnome-desktop,
-  geocode-glib_2,
-  gnome,
-  gdk-pixbuf,
-  geoclue2,
-  gst_all_1,
-  libgweather,
-  libadwaita,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "gnome-clocks";
-  version = "46.0";
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/gnome-clocks/${lib.versions.major finalAttrs.version}/gnome-clocks-${finalAttrs.version}.tar.xz";
-    hash = "sha256-6qPFeM3O+XVOZotWJnCbc/NSZxAjX0tyB20v9JpPmcc=";
-  };
-
-  nativeBuildInputs = [
-    vala
-    meson
-    ninja
-    pkg-config
-    gettext
-    itstool
-    wrapGAppsHook4
-    desktop-file-utils
-    libxml2
-  ];
-
-  buildInputs =
-    [
-      gtk4
-      glib
-      gsettings-desktop-schemas
-      gdk-pixbuf
-      gnome-desktop
-      geocode-glib_2
-      geoclue2
-      libgweather
-      libadwaita
-    ]
-    ++ (with gst_all_1; [
-      # GStreamer plugins needed for Alarms
-      gstreamer
-      gst-plugins-base
-      gst-plugins-good
-    ]);
-
-  doCheck = true;
-
-  passthru = {
-    updateScript = gnome.updateScript {
-      packageName = "gnome-clocks";
-      attrPath = "gnome.gnome-clocks";
-    };
-  };
-
-  meta = {
-    homepage = "https://apps.gnome.org/Clocks/";
-    description = "A simple and elegant clock application for GNOME";
-    longDescription = ''
-      A simple and elegant clock application. It includes world clocks, alarms,
-      a stopwatch, and timers.
-
-      - Show the time in different cities around the world
-      - Set alarms to wake you up
-      - Measure elapsed time with an accurate stopwatch
-      - Set timers to properly cook your food
-    '';
-    mainProgram = "gnome-clocks";
-    maintainers = lib.teams.gnome.members;
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/desktops/gnome/default.nix b/pkgs/desktops/gnome/default.nix
index a645a44f373b..f1f12a9f9183 100644
--- a/pkgs/desktops/gnome/default.nix
+++ b/pkgs/desktops/gnome/default.nix
@@ -90,8 +90,6 @@ in
 
 #### Apps (http://ftp.acc.umu.se/pub/GNOME/apps/)
 
-  gnome-clocks = callPackage ./apps/gnome-clocks { };
-
   gnome-logs = callPackage ./apps/gnome-logs { };
 
   gnome-maps = callPackage ./apps/gnome-maps { };
@@ -190,6 +188,7 @@ in
   gnome-autoar = lib.warn "The ‘gnome.gnome-autoar’ was moved to top-level. Please use ‘pkgs.gnome-autoar’ directly." pkgs.gnome-autoar; # Added on 2024-06-13.
   gnome-boxes = lib.warn "The ‘gnome.gnome-boxes’ was moved to top-level. Please use ‘pkgs.gnome-boxes’ directly." pkgs.gnome-boxes; # Added on 2024-08-11.
   gnome-characters = lib.warn "The ‘gnome.gnome-characters’ was moved to top-level. Please use ‘pkgs.gnome-characters’ directly." pkgs.gnome-characters; # Added on 2024-08-11.
+  gnome-clocks = lib.warn "The ‘gnome.gnome-clocks’ was moved to top-level. Please use ‘pkgs.gnome-clocks’ directly." pkgs.gnome-clocks; # Added on 2024-08-11.
   gnome-common = lib.warn "The ‘gnome.gnome-common’ was moved to top-level. Please use ‘pkgs.gnome-common’ directly." pkgs.gnome-common; # Added on 2024-06-22.
   gnome-calculator = lib.warn "The ‘gnome.gnome-calculator’ was moved to top-level. Please use ‘pkgs.gnome-calculator’ directly." pkgs.gnome-calculator; # Added on 2024-06-22.
   gnome-calendar = lib.warn "The ‘gnome.gnome-calendar’ was moved to top-level. Please use ‘pkgs.gnome-calendar’ directly." pkgs.gnome-calendar; # Added on 2024-06-22.
