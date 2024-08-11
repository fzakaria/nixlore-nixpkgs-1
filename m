From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/93] gnome-maps: Move from gnome scope to top-level
Date: Sun, 11 Aug 2024 14:13:43 +0000
Message-ID: <333917.patch.a6cc36c2354c@nixpkgs.nixlore.dev>
In-Reply-To: <333917@nixpkgs.nixlore.dev>
References: <333917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333917/commits/a6cc36c2354cb8a2109812983ee25d54dc2e34ba
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/x11/desktop-managers/gnome.nix   |   2 +-
 pkgs/by-name/gn/gnome-maps/package.nix        | 112 +++++++++++++++++
 .../gnome/apps/gnome-maps/default.nix         | 115 ------------------
 pkgs/desktops/gnome/default.nix               |   3 +-
 4 files changed, 114 insertions(+), 118 deletions(-)
 create mode 100644 pkgs/by-name/gn/gnome-maps/package.nix
 delete mode 100644 pkgs/desktops/gnome/apps/gnome-maps/default.nix

diff --git a/nixos/modules/services/x11/desktop-managers/gnome.nix b/nixos/modules/services/x11/desktop-managers/gnome.nix
index 2bea020d6c95..88b34a1ba571 100644
--- a/nixos/modules/services/x11/desktop-managers/gnome.nix
+++ b/nixos/modules/services/x11/desktop-managers/gnome.nix
@@ -409,7 +409,7 @@ in
             gnome-contacts
             pkgs.gnome-font-viewer
             pkgs.gnome-logs
-            gnome-maps
+            pkgs.gnome-maps
             gnome-music
             pkgs.gnome-system-monitor
             gnome-weather
diff --git a/pkgs/by-name/gn/gnome-maps/package.nix b/pkgs/by-name/gn/gnome-maps/package.nix
new file mode 100644
index 000000000000..85515a19ad70
--- /dev/null
+++ b/pkgs/by-name/gn/gnome-maps/package.nix
@@ -0,0 +1,112 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  meson,
+  ninja,
+  gettext,
+  python3,
+  pkg-config,
+  gnome,
+  glib,
+  gtk4,
+  gobject-introspection,
+  gdk-pixbuf,
+  librest_1_0,
+  libgweather,
+  geoclue2,
+  wrapGAppsHook4,
+  desktop-file-utils,
+  libportal,
+  libshumate,
+  libsecret,
+  libsoup_3,
+  gsettings-desktop-schemas,
+  gjs,
+  libadwaita,
+  geocode-glib_2,
+  tzdata,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gnome-maps";
+  version = "46.11";
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/gnome-maps/${lib.versions.major finalAttrs.version}/gnome-maps-${finalAttrs.version}.tar.xz";
+    hash = "sha256-lAtBuXQLCBMyXjkWdYcWz4+g7k4MkZHyYM7AbZITWDU=";
+  };
+
+  doCheck = !stdenv.isDarwin;
+
+  nativeBuildInputs = [
+    gettext
+    meson
+    ninja
+    pkg-config
+    wrapGAppsHook4
+    gobject-introspection
+    # For post install script
+    desktop-file-utils
+    glib
+    gtk4
+  ];
+
+  buildInputs = [
+    gdk-pixbuf
+    glib
+    geoclue2
+    geocode-glib_2
+    gjs
+    gsettings-desktop-schemas
+    gtk4
+    libportal
+    libshumate
+    libgweather
+    libadwaita
+    librest_1_0
+    libsecret
+    libsoup_3
+  ];
+
+  postPatch = ''
+    # The .service file isn't wrapped with the correct environment
+    # so misses GIR files when started. By re-pointing from the gjs
+    # entry point to the wrapped binary we get back to a wrapped
+    # binary.
+    substituteInPlace "data/org.gnome.Maps.service.in" \
+        --replace "Exec=@pkgdatadir@/@app-id@" \
+                  "Exec=$out/bin/gnome-maps"
+  '';
+
+  preCheck = ''
+    # “time.js” included by “timeTest” and “translationsTest” depends on “org.gnome.desktop.interface” schema.
+    export XDG_DATA_DIRS="${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}:$XDG_DATA_DIRS"
+    export HOME=$(mktemp -d)
+    export TZDIR=${tzdata}/share/zoneinfo
+
+    # Our gobject-introspection patches make the shared library paths absolute
+    # in the GIR files. When running tests, the library is not yet installed,
+    # though, so we need to replace the absolute path with a local one during build.
+    # We are using a symlink that we will delete before installation.
+    mkdir -p $out/lib/gnome-maps
+    ln -s $PWD/lib/libgnome-maps.so.0 $out/lib/gnome-maps/libgnome-maps.so.0
+  '';
+
+  postCheck = ''
+    rm $out/lib/gnome-maps/libgnome-maps.so.0
+  '';
+
+  passthru = {
+    updateScript = gnome.updateScript { packageName = "gnome-maps"; };
+  };
+
+  meta = with lib; {
+    homepage = "https://apps.gnome.org/Maps/";
+    description = "Map application for GNOME 3";
+    mainProgram = "gnome-maps";
+    maintainers = teams.gnome.members;
+    license = licenses.gpl2Plus;
+    platforms = platforms.unix;
+  };
+})
diff --git a/pkgs/desktops/gnome/apps/gnome-maps/default.nix b/pkgs/desktops/gnome/apps/gnome-maps/default.nix
deleted file mode 100644
index b51a1661d609..000000000000
--- a/pkgs/desktops/gnome/apps/gnome-maps/default.nix
+++ /dev/null
@@ -1,115 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchurl,
-  meson,
-  ninja,
-  gettext,
-  python3,
-  pkg-config,
-  gnome,
-  glib,
-  gtk4,
-  gobject-introspection,
-  gdk-pixbuf,
-  librest_1_0,
-  libgweather,
-  geoclue2,
-  wrapGAppsHook4,
-  desktop-file-utils,
-  libportal,
-  libshumate,
-  libsecret,
-  libsoup_3,
-  gsettings-desktop-schemas,
-  gjs,
-  libadwaita,
-  geocode-glib_2,
-  tzdata,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "gnome-maps";
-  version = "46.11";
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/gnome-maps/${lib.versions.major finalAttrs.version}/gnome-maps-${finalAttrs.version}.tar.xz";
-    hash = "sha256-lAtBuXQLCBMyXjkWdYcWz4+g7k4MkZHyYM7AbZITWDU=";
-  };
-
-  doCheck = !stdenv.isDarwin;
-
-  nativeBuildInputs = [
-    gettext
-    meson
-    ninja
-    pkg-config
-    wrapGAppsHook4
-    gobject-introspection
-    # For post install script
-    desktop-file-utils
-    glib
-    gtk4
-  ];
-
-  buildInputs = [
-    gdk-pixbuf
-    glib
-    geoclue2
-    geocode-glib_2
-    gjs
-    gsettings-desktop-schemas
-    gtk4
-    libportal
-    libshumate
-    libgweather
-    libadwaita
-    librest_1_0
-    libsecret
-    libsoup_3
-  ];
-
-  postPatch = ''
-    # The .service file isn't wrapped with the correct environment
-    # so misses GIR files when started. By re-pointing from the gjs
-    # entry point to the wrapped binary we get back to a wrapped
-    # binary.
-    substituteInPlace "data/org.gnome.Maps.service.in" \
-        --replace "Exec=@pkgdatadir@/@app-id@" \
-                  "Exec=$out/bin/gnome-maps"
-  '';
-
-  preCheck = ''
-    # “time.js” included by “timeTest” and “translationsTest” depends on “org.gnome.desktop.interface” schema.
-    export XDG_DATA_DIRS="${gsettings-desktop-schemas}/share/gsettings-schemas/${gsettings-desktop-schemas.name}:$XDG_DATA_DIRS"
-    export HOME=$(mktemp -d)
-    export TZDIR=${tzdata}/share/zoneinfo
-
-    # Our gobject-introspection patches make the shared library paths absolute
-    # in the GIR files. When running tests, the library is not yet installed,
-    # though, so we need to replace the absolute path with a local one during build.
-    # We are using a symlink that we will delete before installation.
-    mkdir -p $out/lib/gnome-maps
-    ln -s $PWD/lib/libgnome-maps.so.0 $out/lib/gnome-maps/libgnome-maps.so.0
-  '';
-
-  postCheck = ''
-    rm $out/lib/gnome-maps/libgnome-maps.so.0
-  '';
-
-  passthru = {
-    updateScript = gnome.updateScript {
-      packageName = "gnome-maps";
-      attrPath = "gnome.gnome-maps";
-    };
-  };
-
-  meta = with lib; {
-    homepage = "https://apps.gnome.org/Maps/";
-    description = "Map application for GNOME 3";
-    mainProgram = "gnome-maps";
-    maintainers = teams.gnome.members;
-    license = licenses.gpl2Plus;
-    platforms = platforms.unix;
-  };
-})
diff --git a/pkgs/desktops/gnome/default.nix b/pkgs/desktops/gnome/default.nix
index cfbe02144593..42952c21efa5 100644
--- a/pkgs/desktops/gnome/default.nix
+++ b/pkgs/desktops/gnome/default.nix
@@ -90,8 +90,6 @@ in
 
 #### Apps (http://ftp.acc.umu.se/pub/GNOME/apps/)
 
-  gnome-maps = callPackage ./apps/gnome-maps { };
-
   gnome-music = callPackage ./apps/gnome-music { };
 
   gnome-nettool = callPackage ./apps/gnome-nettool { };
@@ -195,6 +193,7 @@ in
   gnome-font-viewer = lib.warn "The ‘gnome.gnome-font-viewer’ was moved to top-level. Please use ‘pkgs.gnome-font-viewer’ directly." pkgs.gnome-font-viewer; # Added on 2024-06-22.
   gnome-keyring = lib.warn "The ‘gnome.gnome-keyring’ was moved to top-level. Please use ‘pkgs.gnome-keyring’ directly." pkgs.gnome-keyring; # Added on 2024-06-22.
   gnome-logs = lib.warn "The ‘gnome.gnome-logs’ was moved to top-level. Please use ‘pkgs.gnome-logs’ directly." pkgs.gnome-logs; # Added on 2024-08-11.
+  gnome-maps = lib.warn "The ‘gnome.gnome-maps’ was moved to top-level. Please use ‘pkgs.gnome-maps’ directly." pkgs.gnome-maps; # Added on 2024-08-11.
   gnome-packagekit = lib.warn "The ‘gnome.gnome-packagekit’ was moved to top-level. Please use ‘pkgs.gnome-packagekit’ directly." pkgs.gnome-packagekit; # Added on 2024-06-22.
   gnome-screenshot = lib.warn "The ‘gnome.gnome-screenshot’ was moved to top-level. Please use ‘pkgs.gnome-screenshot’ directly." pkgs.gnome-screenshot; # Added on 2024-06-22.
   gnome-system-monitor = lib.warn "The ‘gnome.gnome-system-monitor’ was moved to top-level. Please use ‘pkgs.gnome-system-monitor’ directly." pkgs.gnome-system-monitor; # Added on 2024-06-22.
