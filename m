From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/93] gnome-music: Move from gnome scope to top-level
Date: Sun, 11 Aug 2024 14:13:45 +0000
Message-ID: <333917.patch.9ec24b9c32b2@nixpkgs.nixlore.dev>
In-Reply-To: <333917@nixpkgs.nixlore.dev>
References: <333917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333917/commits/9ec24b9c32b29465ce9bb9a82bbeeda86987f393
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/x11/desktop-managers/gnome.nix   |   2 +-
 pkgs/by-name/gn/gnome-music/package.nix       | 112 +++++++++++++++++
 .../gnome/apps/gnome-music/default.nix        | 115 ------------------
 pkgs/desktops/gnome/default.nix               |   3 +-
 4 files changed, 114 insertions(+), 118 deletions(-)
 create mode 100644 pkgs/by-name/gn/gnome-music/package.nix
 delete mode 100644 pkgs/desktops/gnome/apps/gnome-music/default.nix

diff --git a/nixos/modules/services/x11/desktop-managers/gnome.nix b/nixos/modules/services/x11/desktop-managers/gnome.nix
index 88b34a1ba571..2cab8220b5e4 100644
--- a/nixos/modules/services/x11/desktop-managers/gnome.nix
+++ b/nixos/modules/services/x11/desktop-managers/gnome.nix
@@ -410,7 +410,7 @@ in
             pkgs.gnome-font-viewer
             pkgs.gnome-logs
             pkgs.gnome-maps
-            gnome-music
+            pkgs.gnome-music
             pkgs.gnome-system-monitor
             gnome-weather
             pkgs.loupe
diff --git a/pkgs/by-name/gn/gnome-music/package.nix b/pkgs/by-name/gn/gnome-music/package.nix
new file mode 100644
index 000000000000..4452a9cc8ada
--- /dev/null
+++ b/pkgs/by-name/gn/gnome-music/package.nix
@@ -0,0 +1,112 @@
+{
+  lib,
+  meson,
+  ninja,
+  gettext,
+  fetchurl,
+  gdk-pixbuf,
+  tracker,
+  libxml2,
+  python3,
+  libnotify,
+  wrapGAppsHook4,
+  libmediaart,
+  gobject-introspection,
+  gnome-online-accounts,
+  grilo,
+  grilo-plugins,
+  pkg-config,
+  gtk4,
+  pango,
+  glib,
+  desktop-file-utils,
+  appstream-glib,
+  itstool,
+  gnome,
+  gst_all_1,
+  libsoup_3,
+  libadwaita,
+  gsettings-desktop-schemas,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "gnome-music";
+  version = "46.1";
+
+  format = "other";
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/gnome-music/${lib.versions.major version}/gnome-music-${version}.tar.xz";
+    hash = "sha256-Eb4tbCib5NxDOwxPtZo9rDvtAcf1oorualRBl6NTv/0=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    gettext
+    itstool
+    pkg-config
+    libxml2
+    wrapGAppsHook4
+    desktop-file-utils
+    appstream-glib
+    gobject-introspection
+  ];
+
+  buildInputs =
+    [
+      gtk4
+      pango
+      glib
+      libmediaart
+      gnome-online-accounts
+      gdk-pixbuf
+      python3
+      grilo
+      grilo-plugins
+      libnotify
+      libsoup_3
+      libadwaita
+      gsettings-desktop-schemas
+      tracker
+    ]
+    ++ (with gst_all_1; [
+      gstreamer
+      gst-plugins-base
+      gst-plugins-good
+      gst-plugins-bad
+      gst-plugins-ugly
+      gst-libav
+    ]);
+
+  pythonPath = with python3.pkgs; [
+    pycairo
+    dbus-python
+    pygobject3
+  ];
+
+  # Prevent double wrapping, let the Python wrapper use the args in preFixup.
+  dontWrapGApps = true;
+
+  preFixup = ''
+    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
+
+  doCheck = false;
+
+  # handle setup hooks better
+  strictDeps = false;
+
+  passthru = {
+    updateScript = gnome.updateScript { packageName = "gnome-music"; };
+  };
+
+  meta = with lib; {
+    homepage = "https://apps.gnome.org/Music/";
+    description = "Music player and management application for the GNOME desktop environment";
+    mainProgram = "gnome-music";
+    maintainers = teams.gnome.members;
+    license = licenses.gpl2Plus;
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/desktops/gnome/apps/gnome-music/default.nix b/pkgs/desktops/gnome/apps/gnome-music/default.nix
deleted file mode 100644
index 7e29c199bef3..000000000000
--- a/pkgs/desktops/gnome/apps/gnome-music/default.nix
+++ /dev/null
@@ -1,115 +0,0 @@
-{
-  lib,
-  meson,
-  ninja,
-  gettext,
-  fetchurl,
-  gdk-pixbuf,
-  tracker,
-  libxml2,
-  python3,
-  libnotify,
-  wrapGAppsHook4,
-  libmediaart,
-  gobject-introspection,
-  gnome-online-accounts,
-  grilo,
-  grilo-plugins,
-  pkg-config,
-  gtk4,
-  pango,
-  glib,
-  desktop-file-utils,
-  appstream-glib,
-  itstool,
-  gnome,
-  gst_all_1,
-  libsoup_3,
-  libadwaita,
-  gsettings-desktop-schemas,
-}:
-
-python3.pkgs.buildPythonApplication rec {
-  pname = "gnome-music";
-  version = "46.1";
-
-  format = "other";
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/gnome-music/${lib.versions.major version}/gnome-music-${version}.tar.xz";
-    hash = "sha256-Eb4tbCib5NxDOwxPtZo9rDvtAcf1oorualRBl6NTv/0=";
-  };
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    gettext
-    itstool
-    pkg-config
-    libxml2
-    wrapGAppsHook4
-    desktop-file-utils
-    appstream-glib
-    gobject-introspection
-  ];
-
-  buildInputs =
-    [
-      gtk4
-      pango
-      glib
-      libmediaart
-      gnome-online-accounts
-      gdk-pixbuf
-      python3
-      grilo
-      grilo-plugins
-      libnotify
-      libsoup_3
-      libadwaita
-      gsettings-desktop-schemas
-      tracker
-    ]
-    ++ (with gst_all_1; [
-      gstreamer
-      gst-plugins-base
-      gst-plugins-good
-      gst-plugins-bad
-      gst-plugins-ugly
-      gst-libav
-    ]);
-
-  pythonPath = with python3.pkgs; [
-    pycairo
-    dbus-python
-    pygobject3
-  ];
-
-  # Prevent double wrapping, let the Python wrapper use the args in preFixup.
-  dontWrapGApps = true;
-
-  preFixup = ''
-    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
-  '';
-
-  doCheck = false;
-
-  # handle setup hooks better
-  strictDeps = false;
-
-  passthru = {
-    updateScript = gnome.updateScript {
-      packageName = "gnome-music";
-      attrPath = "gnome.gnome-music";
-    };
-  };
-
-  meta = with lib; {
-    homepage = "https://apps.gnome.org/Music/";
-    description = "Music player and management application for the GNOME desktop environment";
-    mainProgram = "gnome-music";
-    maintainers = teams.gnome.members;
-    license = licenses.gpl2Plus;
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/desktops/gnome/default.nix b/pkgs/desktops/gnome/default.nix
index 42952c21efa5..20863877d3d4 100644
--- a/pkgs/desktops/gnome/default.nix
+++ b/pkgs/desktops/gnome/default.nix
@@ -90,8 +90,6 @@ in
 
 #### Apps (http://ftp.acc.umu.se/pub/GNOME/apps/)
 
-  gnome-music = callPackage ./apps/gnome-music { };
-
   gnome-nettool = callPackage ./apps/gnome-nettool { };
 
   gnome-notes = callPackage ./apps/gnome-notes { };
@@ -194,6 +192,7 @@ in
   gnome-keyring = lib.warn "The ‘gnome.gnome-keyring’ was moved to top-level. Please use ‘pkgs.gnome-keyring’ directly." pkgs.gnome-keyring; # Added on 2024-06-22.
   gnome-logs = lib.warn "The ‘gnome.gnome-logs’ was moved to top-level. Please use ‘pkgs.gnome-logs’ directly." pkgs.gnome-logs; # Added on 2024-08-11.
   gnome-maps = lib.warn "The ‘gnome.gnome-maps’ was moved to top-level. Please use ‘pkgs.gnome-maps’ directly." pkgs.gnome-maps; # Added on 2024-08-11.
+  gnome-music = lib.warn "The ‘gnome.gnome-music’ was moved to top-level. Please use ‘pkgs.gnome-music’ directly." pkgs.gnome-music; # Added on 2024-08-11.
   gnome-packagekit = lib.warn "The ‘gnome.gnome-packagekit’ was moved to top-level. Please use ‘pkgs.gnome-packagekit’ directly." pkgs.gnome-packagekit; # Added on 2024-06-22.
   gnome-screenshot = lib.warn "The ‘gnome.gnome-screenshot’ was moved to top-level. Please use ‘pkgs.gnome-screenshot’ directly." pkgs.gnome-screenshot; # Added on 2024-06-22.
   gnome-system-monitor = lib.warn "The ‘gnome.gnome-system-monitor’ was moved to top-level. Please use ‘pkgs.gnome-system-monitor’ directly." pkgs.gnome-system-monitor; # Added on 2024-06-22.
