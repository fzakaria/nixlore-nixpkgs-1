From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/19] cinnamon-control-center: Move from cinnamon scope to top-level
Date: Mon, 22 Jul 2024 16:46:00 +0000
Message-ID: <329199.patch.6fd4a53e3e76@nixpkgs.nixlore.dev>
In-Reply-To: <329199@nixpkgs.nixlore.dev>
References: <329199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329199/commits/6fd4a53e3e7644d1d10b9838db84ca6941c1de66
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../x11/desktop-managers/cinnamon.nix         |   2 +-
 .../ci/cinnamon-control-center/package.nix    | 105 ++++++++++++++++++
 .../cinnamon-control-center/default.nix       | 105 ------------------
 pkgs/desktops/cinnamon/default.nix            |   2 +-
 4 files changed, 107 insertions(+), 107 deletions(-)
 create mode 100644 pkgs/by-name/ci/cinnamon-control-center/package.nix
 delete mode 100644 pkgs/desktops/cinnamon/cinnamon-control-center/default.nix

diff --git a/nixos/modules/services/x11/desktop-managers/cinnamon.nix b/nixos/modules/services/x11/desktop-managers/cinnamon.nix
index cb84ece8f821..6d36ba6ec1ed 100644
--- a/nixos/modules/services/x11/desktop-managers/cinnamon.nix
+++ b/nixos/modules/services/x11/desktop-managers/cinnamon.nix
@@ -158,7 +158,7 @@ in
         # packages
         nemo-with-extensions
         gnome-online-accounts-gtk
-        cinnamon.cinnamon-control-center
+        cinnamon-control-center
         cinnamon-settings-daemon
         libgnomekbd
 
diff --git a/pkgs/by-name/ci/cinnamon-control-center/package.nix b/pkgs/by-name/ci/cinnamon-control-center/package.nix
new file mode 100644
index 000000000000..b5a98a9090b9
--- /dev/null
+++ b/pkgs/by-name/ci/cinnamon-control-center/package.nix
@@ -0,0 +1,105 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, pkg-config
+, glib
+, glib-networking
+, gettext
+, cinnamon-desktop
+, gtk3
+, libnotify
+, libxml2
+, colord
+, polkit
+, libxkbfile
+, cinnamon-menus
+, libgnomekbd
+, libxklavier
+, networkmanager
+, libgudev
+, libwacom
+, gnome
+, wrapGAppsHook3
+, tzdata
+, glibc
+, libnma
+, modemmanager
+, xorg
+, gdk-pixbuf
+, meson
+, ninja
+, cinnamon-translations
+, python3
+, upower
+}:
+
+stdenv.mkDerivation rec {
+  pname = "cinnamon-control-center";
+  version = "6.2.0";
+
+  src = fetchFromGitHub {
+    owner = "linuxmint";
+    repo = pname;
+    rev = version;
+    hash = "sha256-Blod69RzPTE3DztRo0PK0MKCE+vq0HWrcJcC/1e8eRI=";
+  };
+
+  buildInputs = [
+    gtk3
+    glib
+    glib-networking
+    cinnamon-desktop
+    libnotify
+    cinnamon-menus
+    libxml2
+    polkit
+    libgnomekbd
+    libxklavier
+    colord
+    libgudev
+    libwacom
+    tzdata
+    networkmanager
+    libnma
+    modemmanager
+    xorg.libXxf86misc
+    xorg.libxkbfile
+    gdk-pixbuf
+    upower
+  ];
+
+  /* ./panels/datetime/test-timezone.c:4:#define TZ_DIR "/usr/share/zoneinfo/"
+    ./panels/datetime/tz.h:32:#  define TZ_DATA_FILE "/usr/share/zoneinfo/zone.tab"
+    ./panels/datetime/tz.h:34:#  define TZ_DATA_FILE "/usr/share/lib/zoneinfo/tab/zone_sun.tab" */
+
+  postPatch = ''
+    sed 's|TZ_DIR "/usr/share/zoneinfo/"|TZ_DIR "${tzdata}/share/zoneinfo/"|g' -i ./panels/datetime/test-timezone.c
+    sed 's|TZ_DATA_FILE "/usr/share/zoneinfo/zone.tab"|TZ_DATA_FILE "${tzdata}/share/zoneinfo/zone.tab"|g' -i ./panels/datetime/tz.h
+    sed 's|"/usr/share/i18n/locales/"|"${glibc}/share/i18n/locales/"|g' -i panels/datetime/test-endianess.c
+
+    patchShebangs meson_install_schemas.py
+  '';
+
+  mesonFlags = [
+    # use locales from cinnamon-translations
+    "--localedir=${cinnamon-translations}/share/locale"
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+    meson
+    ninja
+    wrapGAppsHook3
+    gettext
+    python3
+  ];
+
+  meta = with lib; {
+    homepage = "https://github.com/linuxmint/cinnamon-control-center";
+    description = "Collection of configuration plugins used in cinnamon-settings";
+    mainProgram = "cinnamon-control-center";
+    license = licenses.gpl2;
+    platforms = platforms.linux;
+    maintainers = teams.cinnamon.members;
+  };
+}
diff --git a/pkgs/desktops/cinnamon/cinnamon-control-center/default.nix b/pkgs/desktops/cinnamon/cinnamon-control-center/default.nix
deleted file mode 100644
index b5a98a9090b9..000000000000
--- a/pkgs/desktops/cinnamon/cinnamon-control-center/default.nix
+++ /dev/null
@@ -1,105 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, pkg-config
-, glib
-, glib-networking
-, gettext
-, cinnamon-desktop
-, gtk3
-, libnotify
-, libxml2
-, colord
-, polkit
-, libxkbfile
-, cinnamon-menus
-, libgnomekbd
-, libxklavier
-, networkmanager
-, libgudev
-, libwacom
-, gnome
-, wrapGAppsHook3
-, tzdata
-, glibc
-, libnma
-, modemmanager
-, xorg
-, gdk-pixbuf
-, meson
-, ninja
-, cinnamon-translations
-, python3
-, upower
-}:
-
-stdenv.mkDerivation rec {
-  pname = "cinnamon-control-center";
-  version = "6.2.0";
-
-  src = fetchFromGitHub {
-    owner = "linuxmint";
-    repo = pname;
-    rev = version;
-    hash = "sha256-Blod69RzPTE3DztRo0PK0MKCE+vq0HWrcJcC/1e8eRI=";
-  };
-
-  buildInputs = [
-    gtk3
-    glib
-    glib-networking
-    cinnamon-desktop
-    libnotify
-    cinnamon-menus
-    libxml2
-    polkit
-    libgnomekbd
-    libxklavier
-    colord
-    libgudev
-    libwacom
-    tzdata
-    networkmanager
-    libnma
-    modemmanager
-    xorg.libXxf86misc
-    xorg.libxkbfile
-    gdk-pixbuf
-    upower
-  ];
-
-  /* ./panels/datetime/test-timezone.c:4:#define TZ_DIR "/usr/share/zoneinfo/"
-    ./panels/datetime/tz.h:32:#  define TZ_DATA_FILE "/usr/share/zoneinfo/zone.tab"
-    ./panels/datetime/tz.h:34:#  define TZ_DATA_FILE "/usr/share/lib/zoneinfo/tab/zone_sun.tab" */
-
-  postPatch = ''
-    sed 's|TZ_DIR "/usr/share/zoneinfo/"|TZ_DIR "${tzdata}/share/zoneinfo/"|g' -i ./panels/datetime/test-timezone.c
-    sed 's|TZ_DATA_FILE "/usr/share/zoneinfo/zone.tab"|TZ_DATA_FILE "${tzdata}/share/zoneinfo/zone.tab"|g' -i ./panels/datetime/tz.h
-    sed 's|"/usr/share/i18n/locales/"|"${glibc}/share/i18n/locales/"|g' -i panels/datetime/test-endianess.c
-
-    patchShebangs meson_install_schemas.py
-  '';
-
-  mesonFlags = [
-    # use locales from cinnamon-translations
-    "--localedir=${cinnamon-translations}/share/locale"
-  ];
-
-  nativeBuildInputs = [
-    pkg-config
-    meson
-    ninja
-    wrapGAppsHook3
-    gettext
-    python3
-  ];
-
-  meta = with lib; {
-    homepage = "https://github.com/linuxmint/cinnamon-control-center";
-    description = "Collection of configuration plugins used in cinnamon-settings";
-    mainProgram = "cinnamon-control-center";
-    license = licenses.gpl2;
-    platforms = platforms.linux;
-    maintainers = teams.cinnamon.members;
-  };
-}
diff --git a/pkgs/desktops/cinnamon/default.nix b/pkgs/desktops/cinnamon/default.nix
index 325e12fd59fb..ea7810ce907a 100644
--- a/pkgs/desktops/cinnamon/default.nix
+++ b/pkgs/desktops/cinnamon/default.nix
@@ -2,12 +2,12 @@
 
 lib.makeScope pkgs.newScope (self: with self; {
   cinnamon-common = callPackage ./cinnamon-common { };
-  cinnamon-control-center = callPackage ./cinnamon-control-center { };
   cinnamon-gsettings-overrides = callPackage ./cinnamon-gsettings-overrides { };
   cinnamon-screensaver = callPackage ./cinnamon-screensaver { };
 }) // lib.optionalAttrs config.allowAliases {
   # Aliases need to be outside the scope or they will shadow the attributes from parent scope.
   bulky = lib.warn "cinnamon.bulky was moved to top-level. Please use pkgs.bulky directly." pkgs.bulky; # Added on 2024-07-14
+  cinnamon-control-center = lib.warn "cinnamon.cinnamon-control-center was moved to top-level. Please use pkgs.cinnamon-control-center directly." pkgs.cinnamon-control-center; # Added on 2024-07-22
   cinnamon-desktop = lib.warn "cinnamon.cinnamon-desktop was moved to top-level. Please use pkgs.cinnamon-desktop directly." pkgs.cinnamon-desktop; # Added on 2024-07-22
   cinnamon-menus = lib.warn "cinnamon.cinnamon-menus was moved to top-level. Please use pkgs.cinnamon-menus directly." pkgs.cinnamon-menus; # Added on 2024-07-22
   cinnamon-session = lib.warn "cinnamon.cinnamon-session was moved to top-level. Please use pkgs.cinnamon-session directly." pkgs.cinnamon-session; # Added on 2024-07-22
