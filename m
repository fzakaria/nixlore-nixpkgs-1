From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 89/93] metacity: Move from gnome scope to top-level
Date: Sun, 11 Aug 2024 14:14:59 +0000
Message-ID: <333917.patch.f192bd9e5cc9@nixpkgs.nixlore.dev>
In-Reply-To: <333917@nixpkgs.nixlore.dev>
References: <333917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333917/commits/f192bd9e5cc9bd42783c1b5e7f8b8538c1285cd6
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/x11/desktop-managers/gnome.nix   |  4 +-
 .../services/x11/window-managers/metacity.nix |  6 +-
 pkgs/by-name/me/metacity/fix-paths.patch      | 11 +++
 pkgs/by-name/me/metacity/package.nix          | 75 ++++++++++++++++++
 pkgs/desktops/gnome/default.nix               |  3 +-
 pkgs/desktops/gnome/misc/metacity/default.nix | 76 -------------------
 .../gnome/misc/metacity/fix-paths.patch       | 11 ---
 7 files changed, 92 insertions(+), 94 deletions(-)
 create mode 100644 pkgs/by-name/me/metacity/fix-paths.patch
 create mode 100644 pkgs/by-name/me/metacity/package.nix
 delete mode 100644 pkgs/desktops/gnome/misc/metacity/default.nix
 delete mode 100644 pkgs/desktops/gnome/misc/metacity/fix-paths.patch

diff --git a/nixos/modules/services/x11/desktop-managers/gnome.nix b/nixos/modules/services/x11/desktop-managers/gnome.nix
index 49c94760780e..8b57dfe686d4 100644
--- a/nixos/modules/services/x11/desktop-managers/gnome.nix
+++ b/nixos/modules/services/x11/desktop-managers/gnome.nix
@@ -52,9 +52,9 @@ let
 
   flashbackEnabled = cfg.flashback.enableMetacity || lib.length cfg.flashback.customSessions > 0;
   flashbackWms = lib.optional cfg.flashback.enableMetacity {
-    wmName = "metacity";
+    wmName = "pkgs.metacity";
     wmLabel = "Metacity";
-    wmCommand = "${pkgs.gnome.metacity}/bin/metacity";
+    wmCommand = "${pkgs.metacity}/bin/metacity";
     enableGnomePanel = true;
   } ++ cfg.flashback.customSessions;
 
diff --git a/nixos/modules/services/x11/window-managers/metacity.nix b/nixos/modules/services/x11/window-managers/metacity.nix
index 600afe759b2c..6fd9f00374ad 100644
--- a/nixos/modules/services/x11/window-managers/metacity.nix
+++ b/nixos/modules/services/x11/window-managers/metacity.nix
@@ -5,7 +5,7 @@ with lib;
 let
 
   cfg = config.services.xserver.windowManager.metacity;
-  inherit (pkgs) gnome;
+  inherit (pkgs) metacity;
 in
 
 {
@@ -18,12 +18,12 @@ in
     services.xserver.windowManager.session = singleton
       { name = "metacity";
         start = ''
-          ${gnome.metacity}/bin/metacity &
+          ${metacity}/bin/metacity &
           waitPID=$!
         '';
       };
 
-    environment.systemPackages = [ gnome.metacity ];
+    environment.systemPackages = [ metacity ];
 
   };
 
diff --git a/pkgs/by-name/me/metacity/fix-paths.patch b/pkgs/by-name/me/metacity/fix-paths.patch
new file mode 100644
index 000000000000..ff3a244e67d9
--- /dev/null
+++ b/pkgs/by-name/me/metacity/fix-paths.patch
@@ -0,0 +1,11 @@
+--- a/src/core/util.c
++++ b/src/core/util.c
+@@ -424,7 +424,7 @@
+                                  g_slist_length (columns)*2 +
+                                  g_slist_length (entries)));
+ 
+-  argvl[i++] = "zenity";
++  argvl[i++] = "@zenity@/bin/zenity";
+   argvl[i++] = type;
+   argvl[i++] = "--display";
+   argvl[i++] = display;
diff --git a/pkgs/by-name/me/metacity/package.nix b/pkgs/by-name/me/metacity/package.nix
new file mode 100644
index 000000000000..3904fb25edb2
--- /dev/null
+++ b/pkgs/by-name/me/metacity/package.nix
@@ -0,0 +1,75 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  gettext,
+  glib,
+  gnome,
+  gsettings-desktop-schemas,
+  gtk3,
+  xorg,
+  libcanberra-gtk3,
+  libgtop,
+  libstartup_notification,
+  libxml2,
+  pkg-config,
+  substituteAll,
+  wrapGAppsHook3,
+  zenity,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "metacity";
+  version = "3.52.0";
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/metacity/${lib.versions.majorMinor version}/metacity-${version}.tar.xz";
+    hash = "sha256-pyQ4rObVkDrnkzjGCYsbNauRyKl8QyNwHTvvHz7rGRw=";
+  };
+
+  patches = [
+    (substituteAll {
+      src = ./fix-paths.patch;
+      inherit zenity;
+    })
+  ];
+
+  nativeBuildInputs = [
+    gettext
+    libxml2
+    pkg-config
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    xorg.libXres
+    xorg.libXpresent
+    xorg.libXdamage
+    glib
+    gsettings-desktop-schemas
+    gtk3
+    libcanberra-gtk3
+    libgtop
+    libstartup_notification
+    zenity
+  ];
+
+  enableParallelBuilding = true;
+
+  passthru = {
+    updateScript = gnome.updateScript {
+      packageName = "metacity";
+      versionPolicy = "odd-unstable";
+    };
+  };
+
+  doCheck = true;
+
+  meta = with lib; {
+    description = "Window manager used in Gnome Flashback";
+    homepage = "https://gitlab.gnome.org/GNOME/metacity";
+    license = licenses.gpl2;
+    maintainers = teams.gnome.members;
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/desktops/gnome/default.nix b/pkgs/desktops/gnome/default.nix
index b4de1637de15..9e371d26f64f 100644
--- a/pkgs/desktops/gnome/default.nix
+++ b/pkgs/desktops/gnome/default.nix
@@ -77,8 +77,6 @@ in
 
   gnome-panel-with-modules = callPackage ./misc/gnome-panel/wrapper.nix { };
 
-  metacity = callPackage ./misc/metacity { };
-
   gtkhtml = callPackage ./misc/gtkhtml { enchant = pkgs.enchant2; };
 }) // lib.optionalAttrs config.allowAliases {
 #### Legacy aliases. They need to be outside the scope or they will shadow the attributes from parent scope.
@@ -157,6 +155,7 @@ in
   hitori = lib.warn "The ‘gnome.hitori’ was moved to top-level. Please use ‘pkgs.hitori’ directly." pkgs.hitori; # Added on 2024-08-11.
   iagno = lib.warn "The ‘gnome.iagno’ was moved to top-level. Please use ‘pkgs.iagno’ directly." pkgs.iagno; # Added on 2024-08-11.
   lightsoff = lib.warn "The ‘gnome.lightsoff’ was moved to top-level. Please use ‘pkgs.lightsoff’ directly." pkgs.lightsoff; # Added on 2024-08-11.
+  metacity = lib.warn "The ‘gnome.metacity’ was moved to top-level. Please use ‘pkgs.metacity’ directly." pkgs.metacity; # Added on 2024-08-11.
   nautilus = lib.warn "The ‘gnome.nautilus’ was moved to top-level. Please use ‘pkgs.nautilus’ directly." pkgs.nautilus; # Added on 2024-06-13.
   nautilus-python = lib.warn "The ‘gnome.nautilus-python’ was moved to top-level. Please use ‘pkgs.nautilus-python’ directly." pkgs.nautilus-python; # Added on 2024-06-13.
   polari = lib.warn "The ‘gnome.polari’ was moved to top-level. Please use ‘pkgs.polari’ directly." pkgs.polari; # Added on 2024-08-11.
diff --git a/pkgs/desktops/gnome/misc/metacity/default.nix b/pkgs/desktops/gnome/misc/metacity/default.nix
deleted file mode 100644
index ba14a9a7cdb1..000000000000
--- a/pkgs/desktops/gnome/misc/metacity/default.nix
+++ /dev/null
@@ -1,76 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  gettext,
-  glib,
-  gnome,
-  gsettings-desktop-schemas,
-  gtk3,
-  xorg,
-  libcanberra-gtk3,
-  libgtop,
-  libstartup_notification,
-  libxml2,
-  pkg-config,
-  substituteAll,
-  wrapGAppsHook3,
-  zenity,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "metacity";
-  version = "3.52.0";
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/metacity/${lib.versions.majorMinor version}/metacity-${version}.tar.xz";
-    hash = "sha256-pyQ4rObVkDrnkzjGCYsbNauRyKl8QyNwHTvvHz7rGRw=";
-  };
-
-  patches = [
-    (substituteAll {
-      src = ./fix-paths.patch;
-      inherit zenity;
-    })
-  ];
-
-  nativeBuildInputs = [
-    gettext
-    libxml2
-    pkg-config
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    xorg.libXres
-    xorg.libXpresent
-    xorg.libXdamage
-    glib
-    gsettings-desktop-schemas
-    gtk3
-    libcanberra-gtk3
-    libgtop
-    libstartup_notification
-    zenity
-  ];
-
-  enableParallelBuilding = true;
-
-  passthru = {
-    updateScript = gnome.updateScript {
-      packageName = "metacity";
-      attrPath = "gnome.metacity";
-      versionPolicy = "odd-unstable";
-    };
-  };
-
-  doCheck = true;
-
-  meta = with lib; {
-    description = "Window manager used in Gnome Flashback";
-    homepage = "https://gitlab.gnome.org/GNOME/metacity";
-    license = licenses.gpl2;
-    maintainers = teams.gnome.members;
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/desktops/gnome/misc/metacity/fix-paths.patch b/pkgs/desktops/gnome/misc/metacity/fix-paths.patch
deleted file mode 100644
index ff3a244e67d9..000000000000
--- a/pkgs/desktops/gnome/misc/metacity/fix-paths.patch
+++ /dev/null
@@ -1,11 +0,0 @@
---- a/src/core/util.c
-+++ b/src/core/util.c
-@@ -424,7 +424,7 @@
-                                  g_slist_length (columns)*2 +
-                                  g_slist_length (entries)));
- 
--  argvl[i++] = "zenity";
-+  argvl[i++] = "@zenity@/bin/zenity";
-   argvl[i++] = type;
-   argvl[i++] = "--display";
-   argvl[i++] = display;
