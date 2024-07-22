From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/19] cinnamon-menus: Move from cinnamon scope to top-level
Date: Mon, 22 Jul 2024 16:45:49 +0000
Message-ID: <329199.patch.6f102799e712@nixpkgs.nixlore.dev>
In-Reply-To: <329199@nixpkgs.nixlore.dev>
References: <329199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329199/commits/6f102799e71220ed7ca40c4d8c8768439c59f4e8
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../x11/desktop-managers/cinnamon.nix         |  2 +-
 pkgs/by-name/ci/cinnamon-menus/package.nix    | 42 +++++++++++++++++++
 .../cinnamon/cinnamon-menus/default.nix       | 42 -------------------
 pkgs/desktops/cinnamon/default.nix            |  2 +-
 4 files changed, 44 insertions(+), 44 deletions(-)
 create mode 100644 pkgs/by-name/ci/cinnamon-menus/package.nix
 delete mode 100644 pkgs/desktops/cinnamon/cinnamon-menus/default.nix

diff --git a/nixos/modules/services/x11/desktop-managers/cinnamon.nix b/nixos/modules/services/x11/desktop-managers/cinnamon.nix
index d5d801c7461d..0e2b25a0132d 100644
--- a/nixos/modules/services/x11/desktop-managers/cinnamon.nix
+++ b/nixos/modules/services/x11/desktop-managers/cinnamon.nix
@@ -141,7 +141,7 @@ in
         cinnamon.cinnamon-common
         cinnamon.cinnamon-session
         cinnamon-desktop
-        cinnamon.cinnamon-menus
+        cinnamon-menus
         cinnamon.cinnamon-translations
 
         # utils needed by some scripts
diff --git a/pkgs/by-name/ci/cinnamon-menus/package.nix b/pkgs/by-name/ci/cinnamon-menus/package.nix
new file mode 100644
index 000000000000..62066ff8dade
--- /dev/null
+++ b/pkgs/by-name/ci/cinnamon-menus/package.nix
@@ -0,0 +1,42 @@
+{ fetchFromGitHub
+, glib
+, gobject-introspection
+, meson
+, ninja
+, pkg-config
+, lib
+, stdenv
+, wrapGAppsHook3
+}:
+
+stdenv.mkDerivation rec {
+  pname = "cinnamon-menus";
+  version = "6.2.0";
+
+  src = fetchFromGitHub {
+    owner = "linuxmint";
+    repo = pname;
+    rev = version;
+    hash = "sha256-HOipeUV9daPSsJ+SHPlsyEAg2SwKQkZBm1JUoNtDZAY=";
+  };
+
+  buildInputs = [
+    glib
+  ];
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    wrapGAppsHook3
+    pkg-config
+    gobject-introspection
+  ];
+
+  meta = with lib; {
+    homepage = "https://github.com/linuxmint/cinnamon-menus";
+    description = "Menu system for the Cinnamon project";
+    license = [ licenses.gpl2 licenses.lgpl2 ];
+    platforms = platforms.linux;
+    maintainers = teams.cinnamon.members;
+  };
+}
diff --git a/pkgs/desktops/cinnamon/cinnamon-menus/default.nix b/pkgs/desktops/cinnamon/cinnamon-menus/default.nix
deleted file mode 100644
index 62066ff8dade..000000000000
--- a/pkgs/desktops/cinnamon/cinnamon-menus/default.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{ fetchFromGitHub
-, glib
-, gobject-introspection
-, meson
-, ninja
-, pkg-config
-, lib
-, stdenv
-, wrapGAppsHook3
-}:
-
-stdenv.mkDerivation rec {
-  pname = "cinnamon-menus";
-  version = "6.2.0";
-
-  src = fetchFromGitHub {
-    owner = "linuxmint";
-    repo = pname;
-    rev = version;
-    hash = "sha256-HOipeUV9daPSsJ+SHPlsyEAg2SwKQkZBm1JUoNtDZAY=";
-  };
-
-  buildInputs = [
-    glib
-  ];
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    wrapGAppsHook3
-    pkg-config
-    gobject-introspection
-  ];
-
-  meta = with lib; {
-    homepage = "https://github.com/linuxmint/cinnamon-menus";
-    description = "Menu system for the Cinnamon project";
-    license = [ licenses.gpl2 licenses.lgpl2 ];
-    platforms = platforms.linux;
-    maintainers = teams.cinnamon.members;
-  };
-}
diff --git a/pkgs/desktops/cinnamon/default.nix b/pkgs/desktops/cinnamon/default.nix
index cd08384a5dec..65754dfcb6fb 100644
--- a/pkgs/desktops/cinnamon/default.nix
+++ b/pkgs/desktops/cinnamon/default.nix
@@ -4,7 +4,6 @@ lib.makeScope pkgs.newScope (self: with self; {
   cinnamon-common = callPackage ./cinnamon-common { };
   cinnamon-control-center = callPackage ./cinnamon-control-center { };
   cinnamon-gsettings-overrides = callPackage ./cinnamon-gsettings-overrides { };
-  cinnamon-menus = callPackage ./cinnamon-menus { };
   cinnamon-translations = callPackage ./cinnamon-translations { };
   cinnamon-screensaver = callPackage ./cinnamon-screensaver { };
   cinnamon-session = callPackage ./cinnamon-session { };
@@ -20,6 +19,7 @@ lib.makeScope pkgs.newScope (self: with self; {
   # Aliases need to be outside the scope or they will shadow the attributes from parent scope.
   bulky = lib.warn "cinnamon.bulky was moved to top-level. Please use pkgs.bulky directly." pkgs.bulky; # Added on 2024-07-14
   cinnamon-desktop = lib.warn "cinnamon.cinnamon-desktop was moved to top-level. Please use pkgs.cinnamon-desktop directly." pkgs.cinnamon-desktop; # Added on 2024-07-22
+  cinnamon-menus = lib.warn "cinnamon.cinnamon-menus was moved to top-level. Please use pkgs.cinnamon-menus directly." pkgs.cinnamon-menus; # Added on 2024-07-22
   iso-flags-png-320x420 = lib.warn "cinnamon.iso-flags-png-320x420 was moved to top-level and renamed to pkgs.iso-flags-png-320x240." pkgs.iso-flags-png-320x240; # Added on 2024-07-14
   iso-flags-svg = throw "cinnamon.iso-flags-svg was removed because this is not used in Cinnamon. You can directly obtain the images from \"\${pkgs.iso-flags.src}/svg\"."; # Added on 2024-07-14
   folder-color-switcher = lib.warn "cinnamon.folder-color-switcher was moved to top-level. Please use pkgs.folder-color-switcher directly." pkgs.folder-color-switcher; # Added on 2024-07-14
