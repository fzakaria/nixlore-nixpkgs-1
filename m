From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/19] muffin: Move from cinnamon scope to top-level
Date: Mon, 22 Jul 2024 16:45:58 +0000
Message-ID: <329199.patch.07afe74768d6@nixpkgs.nixlore.dev>
In-Reply-To: <329199@nixpkgs.nixlore.dev>
References: <329199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329199/commits/07afe74768d63091d61f6aed524a60558001f4b3
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/muffin/fix-paths.patch        |  13 ++
 pkgs/by-name/mu/muffin/package.nix            | 123 ++++++++++++++++++
 pkgs/desktops/cinnamon/default.nix            |   2 +-
 pkgs/desktops/cinnamon/muffin/default.nix     | 123 ------------------
 pkgs/desktops/cinnamon/muffin/fix-paths.patch |  13 --
 5 files changed, 137 insertions(+), 137 deletions(-)
 create mode 100644 pkgs/by-name/mu/muffin/fix-paths.patch
 create mode 100644 pkgs/by-name/mu/muffin/package.nix
 delete mode 100644 pkgs/desktops/cinnamon/muffin/default.nix
 delete mode 100644 pkgs/desktops/cinnamon/muffin/fix-paths.patch

diff --git a/pkgs/by-name/mu/muffin/fix-paths.patch b/pkgs/by-name/mu/muffin/fix-paths.patch
new file mode 100644
index 000000000000..6ac0a431f61f
--- /dev/null
+++ b/pkgs/by-name/mu/muffin/fix-paths.patch
@@ -0,0 +1,13 @@
+diff --git a/src/core/util.c b/src/core/util.c
+index 57b73747d..f424cc81c 100644
+--- a/src/core/util.c
++++ b/src/core/util.c
+@@ -636,7 +636,7 @@ meta_show_dialog (const char *type,
+ 
+   args = g_ptr_array_new ();
+ 
+-  append_argument (args, "zenity");
++  append_argument (args, "@zenity@/bin/zenity");
+   append_argument (args, type);
+ 
+   if (display)
diff --git a/pkgs/by-name/mu/muffin/package.nix b/pkgs/by-name/mu/muffin/package.nix
new file mode 100644
index 000000000000..328fe440cde1
--- /dev/null
+++ b/pkgs/by-name/mu/muffin/package.nix
@@ -0,0 +1,123 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, substituteAll
+, cairo
+, cinnamon-desktop
+, dbus
+, desktop-file-utils
+, egl-wayland
+, glib
+, gobject-introspection
+, graphene
+, gtk3
+, json-glib
+, libcanberra
+, libdrm
+, libgnomekbd
+, libgudev
+, libinput
+, libstartup_notification
+, libwacom
+, libxcvt
+, libXdamage
+, libxkbcommon
+, libXtst
+, mesa
+, meson
+, ninja
+, pipewire
+, pkg-config
+, python3
+, udev
+, wayland
+, wayland-protocols
+, wrapGAppsHook3
+, xorgserver
+, xwayland
+, zenity
+}:
+
+stdenv.mkDerivation rec {
+  pname = "muffin";
+  version = "6.2.0";
+
+  outputs = [ "out" "dev" "man" ];
+
+  src = fetchFromGitHub {
+    owner = "linuxmint";
+    repo = pname;
+    rev = version;
+    hash = "sha256-k8hUYA4/OzL2TB8s5DJpa2nFXV2U9eY09TLkqBDq9WE=";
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
+    desktop-file-utils
+    mesa # needed for gbm
+    meson
+    ninja
+    pkg-config
+    python3
+    wrapGAppsHook3
+    xorgserver # for cvt command
+    gobject-introspection
+  ];
+
+  buildInputs = [
+    cairo
+    cinnamon-desktop
+    dbus
+    egl-wayland
+    glib
+    gtk3
+    libcanberra
+    libdrm
+    libgnomekbd
+    libgudev
+    libinput
+    libstartup_notification
+    libwacom
+    libxcvt
+    libXdamage
+    libxkbcommon
+    pipewire
+    udev
+    wayland
+    wayland-protocols
+    xwayland
+  ];
+
+  propagatedBuildInputs = [
+    # required for pkg-config to detect muffin-clutter
+    json-glib
+    libXtst
+    graphene
+  ];
+
+  mesonFlags = [
+    # Based on Mint's debian/rules.
+    "-Degl_device=true"
+    "-Dwayland_eglstream=true"
+    "-Dxwayland_path=${lib.getExe xwayland}"
+  ];
+
+  postPatch = ''
+    patchShebangs src/backends/native/gen-default-modes.py
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/linuxmint/muffin";
+    description = "Window management library for the Cinnamon desktop (libmuffin) and its sample WM binary (muffin)";
+    mainProgram = "muffin";
+    license = licenses.gpl2Plus;
+    platforms = platforms.linux;
+    maintainers = teams.cinnamon.members;
+  };
+}
diff --git a/pkgs/desktops/cinnamon/default.nix b/pkgs/desktops/cinnamon/default.nix
index 69193426f29b..13eae69e640a 100644
--- a/pkgs/desktops/cinnamon/default.nix
+++ b/pkgs/desktops/cinnamon/default.nix
@@ -6,7 +6,6 @@ lib.makeScope pkgs.newScope (self: with self; {
   cinnamon-gsettings-overrides = callPackage ./cinnamon-gsettings-overrides { };
   cinnamon-screensaver = callPackage ./cinnamon-screensaver { };
   cinnamon-session = callPackage ./cinnamon-session { };
-  muffin = callPackage ./muffin { };
 }) // lib.optionalAttrs config.allowAliases {
   # Aliases need to be outside the scope or they will shadow the attributes from parent scope.
   bulky = lib.warn "cinnamon.bulky was moved to top-level. Please use pkgs.bulky directly." pkgs.bulky; # Added on 2024-07-14
@@ -25,6 +24,7 @@ lib.makeScope pkgs.newScope (self: with self; {
   mint-themes = lib.warn "cinnamon.mint-themes was moved to top-level. Please use pkgs.mint-themes directly." pkgs.mint-themes; # Added on 2024-07-14
   mint-x-icons = lib.warn "cinnamon.mint-x-icons was moved to top-level. Please use pkgs.mint-x-icons directly." pkgs.mint-x-icons; # Added on 2024-07-14
   mint-y-icons = lib.warn "cinnamon.mint-y-icons was moved to top-level. Please use pkgs.mint-y-icons directly." pkgs.mint-y-icons; # Added on 2024-07-14
+  muffin = lib.warn "cinnamon.muffin was moved to top-level. Please use pkgs.muffin directly." pkgs.muffin; # Added on 2024-07-22
   nemo = lib.warn "cinnamon.nemo was moved to top-level. Please use pkgs.nemo directly." pkgs.nemo; # Added on 2024-07-22
   nemo-emblems = lib.warn "cinnamon.nemo-emblems was moved to top-level. Please use pkgs.nemo-emblems directly." pkgs.nemo-emblems; # Added on 2024-07-22
   nemo-fileroller = lib.warn "cinnamon.nemo-fileroller was moved to top-level. Please use pkgs.nemo-fileroller directly." pkgs.nemo-fileroller; # Added on 2024-07-22
diff --git a/pkgs/desktops/cinnamon/muffin/default.nix b/pkgs/desktops/cinnamon/muffin/default.nix
deleted file mode 100644
index 328fe440cde1..000000000000
--- a/pkgs/desktops/cinnamon/muffin/default.nix
+++ /dev/null
@@ -1,123 +0,0 @@
-{ stdenv
-, lib
-, fetchFromGitHub
-, substituteAll
-, cairo
-, cinnamon-desktop
-, dbus
-, desktop-file-utils
-, egl-wayland
-, glib
-, gobject-introspection
-, graphene
-, gtk3
-, json-glib
-, libcanberra
-, libdrm
-, libgnomekbd
-, libgudev
-, libinput
-, libstartup_notification
-, libwacom
-, libxcvt
-, libXdamage
-, libxkbcommon
-, libXtst
-, mesa
-, meson
-, ninja
-, pipewire
-, pkg-config
-, python3
-, udev
-, wayland
-, wayland-protocols
-, wrapGAppsHook3
-, xorgserver
-, xwayland
-, zenity
-}:
-
-stdenv.mkDerivation rec {
-  pname = "muffin";
-  version = "6.2.0";
-
-  outputs = [ "out" "dev" "man" ];
-
-  src = fetchFromGitHub {
-    owner = "linuxmint";
-    repo = pname;
-    rev = version;
-    hash = "sha256-k8hUYA4/OzL2TB8s5DJpa2nFXV2U9eY09TLkqBDq9WE=";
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
-    desktop-file-utils
-    mesa # needed for gbm
-    meson
-    ninja
-    pkg-config
-    python3
-    wrapGAppsHook3
-    xorgserver # for cvt command
-    gobject-introspection
-  ];
-
-  buildInputs = [
-    cairo
-    cinnamon-desktop
-    dbus
-    egl-wayland
-    glib
-    gtk3
-    libcanberra
-    libdrm
-    libgnomekbd
-    libgudev
-    libinput
-    libstartup_notification
-    libwacom
-    libxcvt
-    libXdamage
-    libxkbcommon
-    pipewire
-    udev
-    wayland
-    wayland-protocols
-    xwayland
-  ];
-
-  propagatedBuildInputs = [
-    # required for pkg-config to detect muffin-clutter
-    json-glib
-    libXtst
-    graphene
-  ];
-
-  mesonFlags = [
-    # Based on Mint's debian/rules.
-    "-Degl_device=true"
-    "-Dwayland_eglstream=true"
-    "-Dxwayland_path=${lib.getExe xwayland}"
-  ];
-
-  postPatch = ''
-    patchShebangs src/backends/native/gen-default-modes.py
-  '';
-
-  meta = with lib; {
-    homepage = "https://github.com/linuxmint/muffin";
-    description = "Window management library for the Cinnamon desktop (libmuffin) and its sample WM binary (muffin)";
-    mainProgram = "muffin";
-    license = licenses.gpl2Plus;
-    platforms = platforms.linux;
-    maintainers = teams.cinnamon.members;
-  };
-}
diff --git a/pkgs/desktops/cinnamon/muffin/fix-paths.patch b/pkgs/desktops/cinnamon/muffin/fix-paths.patch
deleted file mode 100644
index 6ac0a431f61f..000000000000
--- a/pkgs/desktops/cinnamon/muffin/fix-paths.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/src/core/util.c b/src/core/util.c
-index 57b73747d..f424cc81c 100644
---- a/src/core/util.c
-+++ b/src/core/util.c
-@@ -636,7 +636,7 @@ meta_show_dialog (const char *type,
- 
-   args = g_ptr_array_new ();
- 
--  append_argument (args, "zenity");
-+  append_argument (args, "@zenity@/bin/zenity");
-   append_argument (args, type);
- 
-   if (display)
