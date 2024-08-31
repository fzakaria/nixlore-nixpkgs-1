From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/17] gnome-applets: Move from gnome scope to top-level
Date: Sat, 31 Aug 2024 09:29:59 +0000
Message-ID: <338583.patch.05a27105852e@nixpkgs.nixlore.dev>
In-Reply-To: <338583@nixpkgs.nixlore.dev>
References: <338583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338583/commits/05a27105852ee14591a702dcffd20b6f4c1671e2
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/x11/desktop-managers/gnome.nix   |  4 +-
 pkgs/by-name/gn/gnome-applets/package.nix     | 82 ++++++++++++++++++
 pkgs/desktops/gnome/default.nix               |  3 +-
 .../gnome/misc/gnome-applets/default.nix      | 83 -------------------
 4 files changed, 85 insertions(+), 87 deletions(-)
 create mode 100644 pkgs/by-name/gn/gnome-applets/package.nix
 delete mode 100644 pkgs/desktops/gnome/misc/gnome-applets/default.nix

diff --git a/nixos/modules/services/x11/desktop-managers/gnome.nix b/nixos/modules/services/x11/desktop-managers/gnome.nix
index 48f11b779534..283cfe1726d7 100644
--- a/nixos/modules/services/x11/desktop-managers/gnome.nix
+++ b/nixos/modules/services/x11/desktop-managers/gnome.nix
@@ -162,8 +162,8 @@ in
         };
 
         panelModulePackages = mkOption {
-          default = [ pkgs.gnome.gnome-applets ];
-          defaultText = literalExpression "[ pkgs.gnome.gnome-applets ]";
+          default = [ pkgs.gnome-applets ];
+          defaultText = literalExpression "[ pkgs.gnome-applets ]";
           type = types.listOf types.package;
           description = ''
             Packages containing modules that should be made available to `pkgs.gnome-panel` (usually for applets).
diff --git a/pkgs/by-name/gn/gnome-applets/package.nix b/pkgs/by-name/gn/gnome-applets/package.nix
new file mode 100644
index 000000000000..65edba55cb08
--- /dev/null
+++ b/pkgs/by-name/gn/gnome-applets/package.nix
@@ -0,0 +1,82 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  gettext,
+  itstool,
+  libxml2,
+  pkg-config,
+  gnome-panel,
+  gtk3,
+  glib,
+  libwnck,
+  libgtop,
+  libnotify,
+  upower,
+  wirelesstools,
+  linuxPackages,
+  adwaita-icon-theme,
+  libgweather,
+  gucharmap,
+  tracker,
+  polkit,
+  gnome,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gnome-applets";
+  version = "3.52.0";
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/gnome-applets/${lib.versions.majorMinor finalAttrs.version}/gnome-applets-${finalAttrs.version}.tar.xz";
+    hash = "sha256-bz07QoZW/21bHT7lzLfs49Kxi1S/BFes9DtxHlXi1iw=";
+  };
+
+  nativeBuildInputs = [
+    gettext
+    itstool
+    pkg-config
+    libxml2
+  ];
+
+  buildInputs = [
+    gnome-panel
+    gtk3
+    glib
+    libxml2
+    libwnck
+    libgtop
+    libnotify
+    upower
+    adwaita-icon-theme
+    libgweather
+    gucharmap
+    tracker
+    polkit
+    wirelesstools
+    linuxPackages.cpupower
+  ];
+
+  enableParallelBuilding = true;
+
+  doCheck = true;
+
+  # Don't try to install modules to gnome panel's directory, as it's read only
+  PKG_CONFIG_LIBGNOME_PANEL_MODULESDIR = "${placeholder "out"}/lib/gnome-panel/modules";
+
+  passthru = {
+    updateScript = gnome.updateScript {
+      packageName = "gnome-applets";
+      versionPolicy = "odd-unstable";
+    };
+  };
+
+  meta = with lib; {
+    description = "Applets for use with the GNOME panel";
+    mainProgram = "cpufreq-selector";
+    homepage = "https://gitlab.gnome.org/GNOME/gnome-applets";
+    license = licenses.gpl2Plus;
+    maintainers = teams.gnome.members;
+    platforms = platforms.linux;
+  };
+})
diff --git a/pkgs/desktops/gnome/default.nix b/pkgs/desktops/gnome/default.nix
index fe540be7325e..f9ebf1a074d9 100644
--- a/pkgs/desktops/gnome/default.nix
+++ b/pkgs/desktops/gnome/default.nix
@@ -47,8 +47,6 @@ in
 
 #### Misc -- other packages on http://ftp.gnome.org/pub/GNOME/sources/
 
-  gnome-applets = callPackage ./misc/gnome-applets { };
-
   gnome-flashback = callPackage ./misc/gnome-flashback { };
 
 }) // lib.optionalAttrs config.allowAliases {
@@ -81,6 +79,7 @@ in
   geary = lib.warn "The ‘gnome.geary’ was moved to top-level. Please use ‘pkgs.geary’ directly." pkgs.geary; # Added on 2024-06-22.
   ghex = lib.warn "The ‘gnome.ghex’ was moved to top-level. Please use ‘pkgs.ghex’ directly." pkgs.ghex; # Added on 2024-06-22.
   gitg = lib.warn "The ‘gnome.gitg’ was moved to top-level. Please use ‘pkgs.gitg’ directly." pkgs.gitg; # Added on 2024-06-22.
+  gnome-applets = lib.warn "The ‘gnome.gnome-applets’ was moved to top-level. Please use ‘pkgs.gnome-applets’ directly." pkgs.gnome-applets; # Added on 2024-08-31.
   gnome-autoar = lib.warn "The ‘gnome.gnome-autoar’ was moved to top-level. Please use ‘pkgs.gnome-autoar’ directly." pkgs.gnome-autoar; # Added on 2024-06-13.
   gnome-backgrounds = lib.warn "The ‘gnome.gnome-backgrounds’ was moved to top-level. Please use ‘pkgs.gnome-backgrounds’ directly." pkgs.gnome-backgrounds; # Added on 2024-08-11.
   gnome-bluetooth = lib.warn "The ‘gnome.gnome-bluetooth’ was moved to top-level. Please use ‘pkgs.gnome-bluetooth’ directly." pkgs.gnome-bluetooth; # Added on 2024-08-28.
diff --git a/pkgs/desktops/gnome/misc/gnome-applets/default.nix b/pkgs/desktops/gnome/misc/gnome-applets/default.nix
deleted file mode 100644
index 179e9a0d6d74..000000000000
--- a/pkgs/desktops/gnome/misc/gnome-applets/default.nix
+++ /dev/null
@@ -1,83 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  gettext,
-  itstool,
-  libxml2,
-  pkg-config,
-  gnome-panel,
-  gtk3,
-  glib,
-  libwnck,
-  libgtop,
-  libnotify,
-  upower,
-  wirelesstools,
-  linuxPackages,
-  adwaita-icon-theme,
-  libgweather,
-  gucharmap,
-  tracker,
-  polkit,
-  gnome,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "gnome-applets";
-  version = "3.52.0";
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/gnome-applets/${lib.versions.majorMinor finalAttrs.version}/gnome-applets-${finalAttrs.version}.tar.xz";
-    hash = "sha256-bz07QoZW/21bHT7lzLfs49Kxi1S/BFes9DtxHlXi1iw=";
-  };
-
-  nativeBuildInputs = [
-    gettext
-    itstool
-    pkg-config
-    libxml2
-  ];
-
-  buildInputs = [
-    gnome-panel
-    gtk3
-    glib
-    libxml2
-    libwnck
-    libgtop
-    libnotify
-    upower
-    adwaita-icon-theme
-    libgweather
-    gucharmap
-    tracker
-    polkit
-    wirelesstools
-    linuxPackages.cpupower
-  ];
-
-  enableParallelBuilding = true;
-
-  doCheck = true;
-
-  # Don't try to install modules to gnome panel's directory, as it's read only
-  PKG_CONFIG_LIBGNOME_PANEL_MODULESDIR = "${placeholder "out"}/lib/gnome-panel/modules";
-
-  passthru = {
-    updateScript = gnome.updateScript {
-      packageName = "gnome-applets";
-      attrPath = "gnome.gnome-applets";
-      versionPolicy = "odd-unstable";
-    };
-  };
-
-  meta = with lib; {
-    description = "Applets for use with the GNOME panel";
-    mainProgram = "cpufreq-selector";
-    homepage = "https://gitlab.gnome.org/GNOME/gnome-applets";
-    license = licenses.gpl2Plus;
-    maintainers = teams.gnome.members;
-    platforms = platforms.linux;
-  };
-})
