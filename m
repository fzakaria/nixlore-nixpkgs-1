From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/93] gnome-weather: Move from gnome scope to top-level
Date: Sun, 11 Aug 2024 14:13:55 +0000
Message-ID: <333917.patch.bb4d62ac72a3@nixpkgs.nixlore.dev>
In-Reply-To: <333917@nixpkgs.nixlore.dev>
References: <333917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333917/commits/bb4d62ac72a3c8256d46bc02f6b274ce519cfd73
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/x11/desktop-managers/gnome.nix   |  2 +-
 pkgs/by-name/gn/gnome-weather/package.nix     | 77 ++++++++++++++++++
 .../gnome/apps/gnome-weather/default.nix      | 80 -------------------
 pkgs/desktops/gnome/default.nix               |  3 +-
 4 files changed, 79 insertions(+), 83 deletions(-)
 create mode 100644 pkgs/by-name/gn/gnome-weather/package.nix
 delete mode 100644 pkgs/desktops/gnome/apps/gnome-weather/default.nix

diff --git a/nixos/modules/services/x11/desktop-managers/gnome.nix b/nixos/modules/services/x11/desktop-managers/gnome.nix
index 2cab8220b5e4..a41997b2fc5a 100644
--- a/nixos/modules/services/x11/desktop-managers/gnome.nix
+++ b/nixos/modules/services/x11/desktop-managers/gnome.nix
@@ -412,7 +412,7 @@ in
             pkgs.gnome-maps
             pkgs.gnome-music
             pkgs.gnome-system-monitor
-            gnome-weather
+            pkgs.gnome-weather
             pkgs.loupe
             pkgs.nautilus
             pkgs.gnome-connections
diff --git a/pkgs/by-name/gn/gnome-weather/package.nix b/pkgs/by-name/gn/gnome-weather/package.nix
new file mode 100644
index 000000000000..d593124ab7ed
--- /dev/null
+++ b/pkgs/by-name/gn/gnome-weather/package.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  desktop-file-utils,
+  pkg-config,
+  gnome,
+  adwaita-icon-theme,
+  gtk4,
+  libadwaita,
+  wrapGAppsHook4,
+  gjs,
+  gobject-introspection,
+  libgweather,
+  meson,
+  ninja,
+  geoclue2,
+  python3,
+  gsettings-desktop-schemas,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "gnome-weather";
+  version = "46.0";
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/gnome-weather/${lib.versions.major version}/gnome-weather-${version}.tar.xz";
+    hash = "sha256-FTgmcFzPZy4U8v5N/Hgvjom3xMvkqv6VpVMvveej1J0=";
+  };
+
+  nativeBuildInputs = [
+    desktop-file-utils
+    pkg-config
+    meson
+    ninja
+    wrapGAppsHook4
+    python3
+    gobject-introspection
+    gjs
+  ];
+
+  buildInputs = [
+    gtk4
+    libadwaita
+    gjs
+    libgweather
+    adwaita-icon-theme
+    geoclue2
+    gsettings-desktop-schemas
+  ];
+
+  postPatch = ''
+    # The .service file is not wrapped with the correct environment
+    # so misses GIR files when started. By re-pointing from the gjs
+    # entry point to the wrapped binary we get back to a wrapped
+    # binary.
+    substituteInPlace "data/org.gnome.Weather.service.in" \
+        --replace "Exec=@DATA_DIR@/@APP_ID@" \
+                  "Exec=$out/bin/gnome-weather"
+
+    chmod +x meson_post_install.py
+    patchShebangs meson_post_install.py
+  '';
+
+  passthru = {
+    updateScript = gnome.updateScript { packageName = "gnome-weather"; };
+  };
+
+  meta = with lib; {
+    homepage = "https://apps.gnome.org/Weather/";
+    description = "Access current weather conditions and forecasts";
+    mainProgram = "gnome-weather";
+    maintainers = teams.gnome.members;
+    license = licenses.gpl2Plus;
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/desktops/gnome/apps/gnome-weather/default.nix b/pkgs/desktops/gnome/apps/gnome-weather/default.nix
deleted file mode 100644
index c849b2db2ca7..000000000000
--- a/pkgs/desktops/gnome/apps/gnome-weather/default.nix
+++ /dev/null
@@ -1,80 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  desktop-file-utils,
-  pkg-config,
-  gnome,
-  adwaita-icon-theme,
-  gtk4,
-  libadwaita,
-  wrapGAppsHook4,
-  gjs,
-  gobject-introspection,
-  libgweather,
-  meson,
-  ninja,
-  geoclue2,
-  python3,
-  gsettings-desktop-schemas,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "gnome-weather";
-  version = "46.0";
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/gnome-weather/${lib.versions.major version}/gnome-weather-${version}.tar.xz";
-    hash = "sha256-FTgmcFzPZy4U8v5N/Hgvjom3xMvkqv6VpVMvveej1J0=";
-  };
-
-  nativeBuildInputs = [
-    desktop-file-utils
-    pkg-config
-    meson
-    ninja
-    wrapGAppsHook4
-    python3
-    gobject-introspection
-    gjs
-  ];
-
-  buildInputs = [
-    gtk4
-    libadwaita
-    gjs
-    libgweather
-    adwaita-icon-theme
-    geoclue2
-    gsettings-desktop-schemas
-  ];
-
-  postPatch = ''
-    # The .service file is not wrapped with the correct environment
-    # so misses GIR files when started. By re-pointing from the gjs
-    # entry point to the wrapped binary we get back to a wrapped
-    # binary.
-    substituteInPlace "data/org.gnome.Weather.service.in" \
-        --replace "Exec=@DATA_DIR@/@APP_ID@" \
-                  "Exec=$out/bin/gnome-weather"
-
-    chmod +x meson_post_install.py
-    patchShebangs meson_post_install.py
-  '';
-
-  passthru = {
-    updateScript = gnome.updateScript {
-      packageName = "gnome-weather";
-      attrPath = "gnome.gnome-weather";
-    };
-  };
-
-  meta = with lib; {
-    homepage = "https://apps.gnome.org/Weather/";
-    description = "Access current weather conditions and forecasts";
-    mainProgram = "gnome-weather";
-    maintainers = teams.gnome.members;
-    license = licenses.gpl2Plus;
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/desktops/gnome/default.nix b/pkgs/desktops/gnome/default.nix
index d8271d979c8f..16ef1a07b115 100644
--- a/pkgs/desktops/gnome/default.nix
+++ b/pkgs/desktops/gnome/default.nix
@@ -90,8 +90,6 @@ in
 
 #### Apps (http://ftp.acc.umu.se/pub/GNOME/apps/)
 
-  gnome-weather = callPackage ./apps/gnome-weather { };
-
   polari = callPackage ./apps/polari { };
 
   vinagre = callPackage ./apps/vinagre { };
@@ -196,6 +194,7 @@ in
   gnome-themes-extra = lib.warn "The ‘gnome.gnome-themes-extra’ was moved to top-level. Please use ‘pkgs.gnome-themes-extra’ directly." pkgs.gnome-themes-extra; # Added on 2024-06-22.
   gnome-tweaks = lib.warn "The ‘gnome.gnome-tweaks’ was moved to top-level. Please use ‘pkgs.gnome-tweaks’ directly." pkgs.gnome-tweaks; # Added on 2024-06-22.
   gnome-user-share = lib.warn "The ‘gnome.gnome-user-share’ was moved to top-level. Please use ‘pkgs.gnome-user-share’ directly." pkgs.gnome-user-share; # Added on 2024-06-13.
+  gnome-weather = lib.warn "The ‘gnome.gnome-weather’ was moved to top-level. Please use ‘pkgs.gnome-weather’ directly." pkgs.gnome-weather; # Added on 2024-08-11.
   gpaste = lib.warn "The ‘gnome.gpaste’ was moved to top-level. Please use ‘pkgs.gpaste’ directly." pkgs.gpaste; # Added on 2024-06-22.
   gucharmap = lib.warn "The ‘gnome.gucharmap’ was moved to top-level. Please use ‘pkgs.gucharmap’ directly." pkgs.gucharmap; # Added on 2024-06-22.
   nautilus = lib.warn "The ‘gnome.nautilus’ was moved to top-level. Please use ‘pkgs.nautilus’ directly." pkgs.nautilus; # Added on 2024-06-13.
