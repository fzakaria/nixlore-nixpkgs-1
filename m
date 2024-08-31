From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/17] gnome-panel: Move from gnome scope to top-level
Date: Sat, 31 Aug 2024 09:29:58 +0000
Message-ID: <338583.patch.7c02181c9c90@nixpkgs.nixlore.dev>
In-Reply-To: <338583@nixpkgs.nixlore.dev>
References: <338583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338583/commits/7c02181c9c9053d33a6d024780228f3d6fd5bdde
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/x11/desktop-managers/gnome.nix   |   4 +-
 .../xmonad/log-applet/default.nix             |   4 +-
 .../gn/gnome-panel/modulesdir-env-var.patch   |  31 +++++
 pkgs/by-name/gn/gnome-panel/package.nix       | 112 +++++++++++++++++
 pkgs/by-name/gn/gnome-panel/wrapper.nix       |  75 ++++++++++++
 pkgs/desktops/gnome/default.nix               |   6 +-
 .../gnome/misc/gnome-panel/default.nix        | 113 ------------------
 .../misc/gnome-panel/modulesdir-env-var.patch |  31 -----
 .../gnome/misc/gnome-panel/wrapper.nix        |  74 ------------
 pkgs/top-level/all-packages.nix               |   2 +
 10 files changed, 226 insertions(+), 226 deletions(-)
 create mode 100644 pkgs/by-name/gn/gnome-panel/modulesdir-env-var.patch
 create mode 100644 pkgs/by-name/gn/gnome-panel/package.nix
 create mode 100644 pkgs/by-name/gn/gnome-panel/wrapper.nix
 delete mode 100644 pkgs/desktops/gnome/misc/gnome-panel/default.nix
 delete mode 100644 pkgs/desktops/gnome/misc/gnome-panel/modulesdir-env-var.patch
 delete mode 100644 pkgs/desktops/gnome/misc/gnome-panel/wrapper.nix

diff --git a/nixos/modules/services/x11/desktop-managers/gnome.nix b/nixos/modules/services/x11/desktop-managers/gnome.nix
index 0371b24a82c2..48f11b779534 100644
--- a/nixos/modules/services/x11/desktop-managers/gnome.nix
+++ b/nixos/modules/services/x11/desktop-managers/gnome.nix
@@ -166,7 +166,7 @@ in
           defaultText = literalExpression "[ pkgs.gnome.gnome-applets ]";
           type = types.listOf types.package;
           description = ''
-            Packages containing modules that should be made available to `gnome-panel` (usually for applets).
+            Packages containing modules that should be made available to `pkgs.gnome-panel` (usually for applets).
 
             If you're packaging something to use here, please install the modules in `$out/lib/gnome-panel/modules`.
           '';
@@ -243,7 +243,7 @@ in
 
       environment.systemPackages = with pkgs.gnome; [
         gnome-flashback
-        (gnome-panel-with-modules.override {
+        (pkgs.gnome-panel-with-modules.override {
           panelModulePackages = cfg.flashback.panelModulePackages;
         })
       ]
diff --git a/pkgs/applications/window-managers/xmonad/log-applet/default.nix b/pkgs/applications/window-managers/xmonad/log-applet/default.nix
index c31b3c80b8d4..2e6d72b91071 100644
--- a/pkgs/applications/window-managers/xmonad/log-applet/default.nix
+++ b/pkgs/applications/window-managers/xmonad/log-applet/default.nix
@@ -1,7 +1,7 @@
 { lib, stdenv, fetchFromGitHub, pkg-config, autoreconfHook, glib, dbus-glib
 , desktopSupport ? "gnomeflashback", xorg
 , gtk2
-, gtk3, gnome, mate
+, gtk3, gnome-panel, mate
 , libxfce4util, xfce4-panel
 }:
 
@@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
   };
 
   buildInputs = [ glib dbus-glib xorg.xcbutilwm ]
-    ++ lib.optionals (desktopSupport == "gnomeflashback") [ gtk3 gnome.gnome-panel ]
+    ++ lib.optionals (desktopSupport == "gnomeflashback") [ gtk3 gnome-panel ]
     ++ lib.optionals (desktopSupport == "mate") [ gtk3 mate.mate-panel ]
     ++ lib.optionals (desktopSupport == "xfce4") [ gtk2 libxfce4util xfce4-panel ]
   ;
diff --git a/pkgs/by-name/gn/gnome-panel/modulesdir-env-var.patch b/pkgs/by-name/gn/gnome-panel/modulesdir-env-var.patch
new file mode 100644
index 000000000000..40638bf123d2
--- /dev/null
+++ b/pkgs/by-name/gn/gnome-panel/modulesdir-env-var.patch
@@ -0,0 +1,31 @@
+diff --git a/gnome-panel/gp-module-manager.c b/gnome-panel/gp-module-manager.c
+index 58447fd84..7af99de7d 100644
+--- a/gnome-panel/gp-module-manager.c
++++ b/gnome-panel/gp-module-manager.c
+@@ -49,8 +49,16 @@ load_modules (GpModuleManager *self)
+ {
+   GDir *dir;
+   const gchar *name;
++  const gchar *modules_dir;
+ 
+-  dir = g_dir_open (MODULESDIR, 0, NULL);
++  modules_dir = g_getenv ("NIX_GNOME_PANEL_MODULESDIR");
++
++  if (!modules_dir) {
++    g_warning ("The NIX_GNOME_PANEL_MODULESDIR environment variable was not set, modules will not be loaded.");
++    return;
++  }
++
++  dir = g_dir_open (modules_dir, 0, NULL);
+   if (!dir)
+     return;
+ 
+@@ -63,7 +71,7 @@ load_modules (GpModuleManager *self)
+       if (!g_str_has_suffix (name, ".so"))
+         continue;
+ 
+-      path = g_build_filename (MODULESDIR, name, NULL);
++      path = g_build_filename (modules_dir, name, NULL);
+       module = gp_module_new_from_path (path);
+       g_free (path);
+ 
diff --git a/pkgs/by-name/gn/gnome-panel/package.nix b/pkgs/by-name/gn/gnome-panel/package.nix
new file mode 100644
index 000000000000..fa1fe224c235
--- /dev/null
+++ b/pkgs/by-name/gn/gnome-panel/package.nix
@@ -0,0 +1,112 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  autoreconfHook,
+  dconf,
+  evolution-data-server,
+  gdm,
+  geocode-glib_2,
+  gettext,
+  glib,
+  gnome-desktop,
+  gnome-menus,
+  gnome,
+  gtk3,
+  itstool,
+  libgweather,
+  libwnck,
+  libxml2,
+  pkg-config,
+  polkit,
+  systemd,
+  wrapGAppsHook3,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gnome-panel";
+  version = "3.52.0";
+
+  outputs = [
+    "out"
+    "dev"
+    "man"
+  ];
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/gnome-panel/${lib.versions.majorMinor finalAttrs.version}/gnome-panel-${finalAttrs.version}.tar.xz";
+    hash = "sha256-nim6iHPN5A1AwpNKRk+PQ7ousbUisZFEfKon3XhTxdQ=";
+  };
+
+  patches = [
+    # Load modules from path in `NIX_GNOME_PANEL_MODULESDIR` environment variable
+    # instead of gnome-panel’s libdir so that the NixOS module can make gnome-panel
+    # load modules from other packages as well.
+    ./modulesdir-env-var.patch
+  ];
+
+  # make .desktop Exec absolute
+  postPatch = ''
+    patch -p0 <<END_PATCH
+    +++ gnome-panel/gnome-panel.desktop.in
+    @@ -7 +7 @@
+    -Exec=gnome-panel
+    +Exec=$out/bin/gnome-panel
+    END_PATCH
+  '';
+
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --prefix XDG_DATA_DIRS : "${gnome-menus}/share"
+      --prefix XDG_CONFIG_DIRS : "${gnome-menus}/etc/xdg"
+    )
+  '';
+
+  nativeBuildInputs = [
+    autoreconfHook
+    gettext
+    itstool
+    libxml2
+    pkg-config
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    dconf
+    evolution-data-server
+    gdm
+    geocode-glib_2
+    glib
+    gnome-desktop
+    gnome-menus
+    gtk3
+    libgweather
+    libwnck
+    polkit
+    systemd
+  ];
+
+  configureFlags = [
+    "--enable-eds"
+  ];
+
+  enableParallelBuilding = true;
+
+  doCheck = true;
+
+  passthru = {
+    updateScript = gnome.updateScript {
+      packageName = "gnome-panel";
+      versionPolicy = "odd-unstable";
+    };
+  };
+
+  meta = with lib; {
+    description = "Component of Gnome Flashback that provides panels and default applets for the desktop";
+    mainProgram = "gnome-panel";
+    homepage = "https://gitlab.gnome.org/GNOME/gnome-panel";
+    license = licenses.gpl2Plus;
+    maintainers = teams.gnome.members;
+    platforms = platforms.linux;
+  };
+})
diff --git a/pkgs/by-name/gn/gnome-panel/wrapper.nix b/pkgs/by-name/gn/gnome-panel/wrapper.nix
new file mode 100644
index 000000000000..d191953fe38c
--- /dev/null
+++ b/pkgs/by-name/gn/gnome-panel/wrapper.nix
@@ -0,0 +1,75 @@
+{
+  stdenv,
+  lib,
+  buildEnv,
+  gnome,
+  gnome-panel,
+  xorg,
+  glib,
+  wrapGAppsHook3,
+  panelModulePackages ? [ ],
+}:
+
+let
+  inherit (gnome) gnome-flashback;
+
+  # We always want to find the built-in panel applets.
+  selectedPanelModulePackages = [
+    gnome-panel
+    gnome-flashback
+  ] ++ panelModulePackages;
+
+  panelModulesEnv = buildEnv {
+    name = "gnome-panel-modules-env";
+    paths = selectedPanelModulePackages;
+    pathsToLink = [ "/lib/gnome-panel/modules" ];
+  };
+in
+stdenv.mkDerivation {
+  pname = "${gnome-panel.pname}-with-modules";
+  inherit (gnome-panel) version;
+
+  nativeBuildInputs = [
+    glib
+    wrapGAppsHook3
+  ];
+
+  buildInputs =
+    selectedPanelModulePackages
+    ++ lib.forEach selectedPanelModulePackages (x: x.buildInputs or [ ]);
+
+  dontUnpack = true;
+  dontConfigure = true;
+  dontBuild = true;
+
+  preferLocalBuild = true;
+  allowSubstitutes = false;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out
+    ${xorg.lndir}/bin/lndir -silent ${gnome-panel} $out
+
+    rm -r $out/lib/gnome-panel/modules
+    ${xorg.lndir}/bin/lndir -silent ${panelModulesEnv} $out
+
+    rm $out/share/applications/gnome-panel.desktop
+
+    substitute ${gnome-panel}/share/applications/gnome-panel.desktop \
+      $out/share/applications/gnome-panel.desktop --replace \
+      "Exec=${gnome-panel}/bin/gnome-panel" "Exec=$out/bin/gnome-panel"
+
+    runHook postInstall
+  '';
+
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --set NIX_GNOME_PANEL_MODULESDIR "$out/lib/gnome-panel/modules"
+    )
+  '';
+
+  meta = gnome-panel.meta // {
+    outputsToInstall = [ "out" ];
+  };
+}
diff --git a/pkgs/desktops/gnome/default.nix b/pkgs/desktops/gnome/default.nix
index 10f48ccc606d..fe540be7325e 100644
--- a/pkgs/desktops/gnome/default.nix
+++ b/pkgs/desktops/gnome/default.nix
@@ -51,10 +51,6 @@ in
 
   gnome-flashback = callPackage ./misc/gnome-flashback { };
 
-  gnome-panel = callPackage ./misc/gnome-panel { };
-
-  gnome-panel-with-modules = callPackage ./misc/gnome-panel/wrapper.nix { };
-
 }) // lib.optionalAttrs config.allowAliases {
 #### Legacy aliases. They need to be outside the scope or they will shadow the attributes from parent scope.
   libgnome-keyring = lib.warn "The ‘gnome.libgnome-keyring’ was moved to top-level. Please use ‘pkgs.libgnome-keyring’ directly." pkgs.libgnome-keyring; # Added on 2024-06-22.
@@ -114,6 +110,8 @@ in
   gnome-nibbles = lib.warn "The ‘gnome.gnome-nibbles’ was moved to top-level. Please use ‘pkgs.gnome-nibbles’ directly." pkgs.gnome-nibbles; # Added on 2024-08-11.
   gnome-notes = lib.warn "The ‘gnome.gnome-notes’ was moved to top-level. Please use ‘pkgs.gnome-notes’ directly." pkgs.gnome-notes; # Added on 2024-08-11.
   gnome-packagekit = lib.warn "The ‘gnome.gnome-packagekit’ was moved to top-level. Please use ‘pkgs.gnome-packagekit’ directly." pkgs.gnome-packagekit; # Added on 2024-06-22.
+  gnome-panel = lib.warn "The ‘gnome.gnome-panel’ was moved to top-level. Please use ‘pkgs.gnome-panel’ directly." pkgs.gnome-panel; # Added on 2024-08-31.
+  gnome-panel-with-modules = lib.warn "The ‘gnome.gnome-panel-with-modules’ was moved to top-level. Please use ‘pkgs.gnome-panel-with-modules’ directly." pkgs.gnome-panel-with-modules; # Added on 2024-08-31.
   gnome-power-manager = lib.warn "The ‘gnome.gnome-power-manager’ was moved to top-level. Please use ‘pkgs.gnome-power-manager’ directly." pkgs.gnome-power-manager; # Added on 2024-08-11.
   gnome-remote-desktop = lib.warn "The ‘gnome.gnome-remote-desktop’ was moved to top-level. Please use ‘pkgs.gnome-remote-desktop’ directly." pkgs.gnome-remote-desktop; # Added on 2024-08-11.
   gnome-robots = lib.warn "The ‘gnome.gnome-robots’ was moved to top-level. Please use ‘pkgs.gnome-robots’ directly." pkgs.gnome-robots; # Added on 2024-08-11.
diff --git a/pkgs/desktops/gnome/misc/gnome-panel/default.nix b/pkgs/desktops/gnome/misc/gnome-panel/default.nix
deleted file mode 100644
index 17ecae10933c..000000000000
--- a/pkgs/desktops/gnome/misc/gnome-panel/default.nix
+++ /dev/null
@@ -1,113 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchurl,
-  autoreconfHook,
-  dconf,
-  evolution-data-server,
-  gdm,
-  geocode-glib_2,
-  gettext,
-  glib,
-  gnome-desktop,
-  gnome-menus,
-  gnome,
-  gtk3,
-  itstool,
-  libgweather,
-  libwnck,
-  libxml2,
-  pkg-config,
-  polkit,
-  systemd,
-  wrapGAppsHook3,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "gnome-panel";
-  version = "3.52.0";
-
-  outputs = [
-    "out"
-    "dev"
-    "man"
-  ];
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/gnome-panel/${lib.versions.majorMinor finalAttrs.version}/gnome-panel-${finalAttrs.version}.tar.xz";
-    hash = "sha256-nim6iHPN5A1AwpNKRk+PQ7ousbUisZFEfKon3XhTxdQ=";
-  };
-
-  patches = [
-    # Load modules from path in `NIX_GNOME_PANEL_MODULESDIR` environment variable
-    # instead of gnome-panel’s libdir so that the NixOS module can make gnome-panel
-    # load modules from other packages as well.
-    ./modulesdir-env-var.patch
-  ];
-
-  # make .desktop Exec absolute
-  postPatch = ''
-    patch -p0 <<END_PATCH
-    +++ gnome-panel/gnome-panel.desktop.in
-    @@ -7 +7 @@
-    -Exec=gnome-panel
-    +Exec=$out/bin/gnome-panel
-    END_PATCH
-  '';
-
-  preFixup = ''
-    gappsWrapperArgs+=(
-      --prefix XDG_DATA_DIRS : "${gnome-menus}/share"
-      --prefix XDG_CONFIG_DIRS : "${gnome-menus}/etc/xdg"
-    )
-  '';
-
-  nativeBuildInputs = [
-    autoreconfHook
-    gettext
-    itstool
-    libxml2
-    pkg-config
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    dconf
-    evolution-data-server
-    gdm
-    geocode-glib_2
-    glib
-    gnome-desktop
-    gnome-menus
-    gtk3
-    libgweather
-    libwnck
-    polkit
-    systemd
-  ];
-
-  configureFlags = [
-    "--enable-eds"
-  ];
-
-  enableParallelBuilding = true;
-
-  doCheck = true;
-
-  passthru = {
-    updateScript = gnome.updateScript {
-      packageName = "gnome-panel";
-      attrPath = "gnome.gnome-panel";
-      versionPolicy = "odd-unstable";
-    };
-  };
-
-  meta = with lib; {
-    description = "Component of Gnome Flashback that provides panels and default applets for the desktop";
-    mainProgram = "gnome-panel";
-    homepage = "https://gitlab.gnome.org/GNOME/gnome-panel";
-    license = licenses.gpl2Plus;
-    maintainers = teams.gnome.members;
-    platforms = platforms.linux;
-  };
-})
diff --git a/pkgs/desktops/gnome/misc/gnome-panel/modulesdir-env-var.patch b/pkgs/desktops/gnome/misc/gnome-panel/modulesdir-env-var.patch
deleted file mode 100644
index 40638bf123d2..000000000000
--- a/pkgs/desktops/gnome/misc/gnome-panel/modulesdir-env-var.patch
+++ /dev/null
@@ -1,31 +0,0 @@
-diff --git a/gnome-panel/gp-module-manager.c b/gnome-panel/gp-module-manager.c
-index 58447fd84..7af99de7d 100644
---- a/gnome-panel/gp-module-manager.c
-+++ b/gnome-panel/gp-module-manager.c
-@@ -49,8 +49,16 @@ load_modules (GpModuleManager *self)
- {
-   GDir *dir;
-   const gchar *name;
-+  const gchar *modules_dir;
- 
--  dir = g_dir_open (MODULESDIR, 0, NULL);
-+  modules_dir = g_getenv ("NIX_GNOME_PANEL_MODULESDIR");
-+
-+  if (!modules_dir) {
-+    g_warning ("The NIX_GNOME_PANEL_MODULESDIR environment variable was not set, modules will not be loaded.");
-+    return;
-+  }
-+
-+  dir = g_dir_open (modules_dir, 0, NULL);
-   if (!dir)
-     return;
- 
-@@ -63,7 +71,7 @@ load_modules (GpModuleManager *self)
-       if (!g_str_has_suffix (name, ".so"))
-         continue;
- 
--      path = g_build_filename (MODULESDIR, name, NULL);
-+      path = g_build_filename (modules_dir, name, NULL);
-       module = gp_module_new_from_path (path);
-       g_free (path);
- 
diff --git a/pkgs/desktops/gnome/misc/gnome-panel/wrapper.nix b/pkgs/desktops/gnome/misc/gnome-panel/wrapper.nix
deleted file mode 100644
index a1c0dc0c0320..000000000000
--- a/pkgs/desktops/gnome/misc/gnome-panel/wrapper.nix
+++ /dev/null
@@ -1,74 +0,0 @@
-{
-  stdenv,
-  lib,
-  buildEnv,
-  gnome,
-  xorg,
-  glib,
-  wrapGAppsHook3,
-  panelModulePackages ? [ ],
-}:
-
-let
-  inherit (gnome) gnome-panel gnome-flashback;
-
-  # We always want to find the built-in panel applets.
-  selectedPanelModulePackages = [
-    gnome-panel
-    gnome-flashback
-  ] ++ panelModulePackages;
-
-  panelModulesEnv = buildEnv {
-    name = "gnome-panel-modules-env";
-    paths = selectedPanelModulePackages;
-    pathsToLink = [ "/lib/gnome-panel/modules" ];
-  };
-in
-stdenv.mkDerivation {
-  pname = "${gnome-panel.pname}-with-modules";
-  inherit (gnome-panel) version;
-
-  nativeBuildInputs = [
-    glib
-    wrapGAppsHook3
-  ];
-
-  buildInputs =
-    selectedPanelModulePackages
-    ++ lib.forEach selectedPanelModulePackages (x: x.buildInputs or [ ]);
-
-  dontUnpack = true;
-  dontConfigure = true;
-  dontBuild = true;
-
-  preferLocalBuild = true;
-  allowSubstitutes = false;
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out
-    ${xorg.lndir}/bin/lndir -silent ${gnome-panel} $out
-
-    rm -r $out/lib/gnome-panel/modules
-    ${xorg.lndir}/bin/lndir -silent ${panelModulesEnv} $out
-
-    rm $out/share/applications/gnome-panel.desktop
-
-    substitute ${gnome-panel}/share/applications/gnome-panel.desktop \
-      $out/share/applications/gnome-panel.desktop --replace \
-      "Exec=${gnome-panel}/bin/gnome-panel" "Exec=$out/bin/gnome-panel"
-
-    runHook postInstall
-  '';
-
-  preFixup = ''
-    gappsWrapperArgs+=(
-      --set NIX_GNOME_PANEL_MODULESDIR "$out/lib/gnome-panel/modules"
-    )
-  '';
-
-  meta = gnome-panel.meta // {
-    outputsToInstall = [ "out" ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fc1f218d244b..5b5c44797c9c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8151,6 +8151,8 @@ with pkgs;
 
   gnome-solanum = callPackage ../applications/misc/gnome-solanum { };
 
+  gnome-panel-with-modules = callPackage ../by-name/gn/gnome-panel/wrapper.nix { };
+
   gnome-podcasts = callPackage ../applications/audio/gnome-podcasts { };
 
   gnome-photos = callPackage ../applications/graphics/gnome-photos { };
