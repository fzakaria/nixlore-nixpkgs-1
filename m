From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/19] nemo: Move from cinnamon scope to top-level
Date: Mon, 22 Jul 2024 16:45:53 +0000
Message-ID: <329199.patch.925db507a80e@nixpkgs.nixlore.dev>
In-Reply-To: <329199@nixpkgs.nixlore.dev>
References: <329199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329199/commits/925db507a80ee4a5a791511a4ca5ffdfacc6a566
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/x11/desktop-managers/budgie.nix  |   2 +-
 .../ne/nemo/load-extensions-from-env.patch    |  40 +++++++
 pkgs/by-name/ne/nemo/package.nix              | 101 ++++++++++++++++++
 pkgs/desktops/cinnamon/default.nix            |   2 +-
 pkgs/desktops/cinnamon/nemo/default.nix       | 101 ------------------
 .../nemo/load-extensions-from-env.patch       |  40 -------
 6 files changed, 143 insertions(+), 143 deletions(-)
 create mode 100644 pkgs/by-name/ne/nemo/load-extensions-from-env.patch
 create mode 100644 pkgs/by-name/ne/nemo/package.nix
 delete mode 100644 pkgs/desktops/cinnamon/nemo/default.nix
 delete mode 100644 pkgs/desktops/cinnamon/nemo/load-extensions-from-env.patch

diff --git a/nixos/modules/services/x11/desktop-managers/budgie.nix b/nixos/modules/services/x11/desktop-managers/budgie.nix
index e94a9e015935..987f114ec5e1 100644
--- a/nixos/modules/services/x11/desktop-managers/budgie.nix
+++ b/nixos/modules/services/x11/desktop-managers/budgie.nix
@@ -142,7 +142,7 @@ in {
       ]
       ++ lib.optional config.networking.networkmanager.enable pkgs.networkmanagerapplet
       ++ (utils.removePackagesByName [
-          cinnamon.nemo
+          nemo
           mate.eom
           mate.pluma
           mate.atril
diff --git a/pkgs/by-name/ne/nemo/load-extensions-from-env.patch b/pkgs/by-name/ne/nemo/load-extensions-from-env.patch
new file mode 100644
index 000000000000..610b3490cac3
--- /dev/null
+++ b/pkgs/by-name/ne/nemo/load-extensions-from-env.patch
@@ -0,0 +1,40 @@
+diff --git a/libnemo-private/nemo-module.c b/libnemo-private/nemo-module.c
+index 92bcff5..ecadcd8 100644
+--- a/libnemo-private/nemo-module.c
++++ b/libnemo-private/nemo-module.c
+@@ -209,11 +209,16 @@ void
+ nemo_module_setup (void)
+ {
+ 	static gboolean initialized = FALSE;
++	const gchar *extensiondir = NULL;
+ 
+ 	if (!initialized) {
+ 		initialized = TRUE;
+ 		
+-		load_module_dir (NEMO_EXTENSIONDIR);
++		extensiondir = g_getenv ("NEMO_EXTENSION_DIR");
++		if (extensiondir == NULL) {
++			extensiondir = NEMO_EXTENSIONDIR;
++		}
++		load_module_dir (extensiondir);
+ 
+ 		eel_debug_call_at_shutdown (free_module_objects);
+ 	}
+diff --git a/src/nemo-extensions-list.c b/src/nemo-extensions-list.c
+index 944fc5f..983c396 100644
+--- a/src/nemo-extensions-list.c
++++ b/src/nemo-extensions-list.c
+@@ -129,7 +129,12 @@ module_get_extensions_for_type (GType type)
+ int
+ main (int argc, char *argv[])
+ {
+-    populate_from_directory (NEMO_EXTENSIONDIR);
++    const gchar *extensiondir = NULL;
++    extensiondir = g_getenv ("NEMO_EXTENSION_DIR");
++    if (extensiondir == NULL) {
++        extensiondir = NEMO_EXTENSIONDIR;
++    }
++    populate_from_directory (extensiondir);
+ 
+     GList *nd_providers;
+     GList *l;
diff --git a/pkgs/by-name/ne/nemo/package.nix b/pkgs/by-name/ne/nemo/package.nix
new file mode 100644
index 000000000000..ba5c3fda7d58
--- /dev/null
+++ b/pkgs/by-name/ne/nemo/package.nix
@@ -0,0 +1,101 @@
+{ fetchFromGitHub
+, glib
+, gobject-introspection
+, meson
+, ninja
+, pkg-config
+, lib
+, stdenv
+, wrapGAppsHook3
+, libxml2
+, gtk3
+, gvfs
+, cinnamon-desktop
+, xapp
+, libexif
+, json-glib
+, gtk-layer-shell
+, exempi
+, intltool
+, shared-mime-info
+, cinnamon-translations
+, libgsf
+}:
+
+stdenv.mkDerivation rec {
+  pname = "nemo";
+  version = "6.2.6";
+
+  src = fetchFromGitHub {
+    owner = "linuxmint";
+    repo = pname;
+    rev = version;
+    sha256 = "sha256-2gUIdAKpdL2obfK5lmlwRgyeeIkiFLO8LBdem1hBzkU=";
+  };
+
+  patches = [
+    # Load extensions from NEMO_EXTENSION_DIR environment variable
+    # https://github.com/NixOS/nixpkgs/issues/78327
+    ./load-extensions-from-env.patch
+  ];
+
+  outputs = [ "out" "dev" ];
+
+  buildInputs = [
+    glib
+    gtk3
+    cinnamon-desktop
+    libxml2
+    xapp
+    libexif
+    exempi
+    gvfs
+    libgsf
+    json-glib
+    gtk-layer-shell
+  ];
+
+  nativeBuildInputs = [
+    meson
+    pkg-config
+    ninja
+    wrapGAppsHook3
+    intltool
+    shared-mime-info
+    gobject-introspection
+  ];
+
+  mesonFlags = [
+    # use locales from cinnamon-translations
+    "--localedir=${cinnamon-translations}/share/locale"
+    # enabled by default in Mint packaging (see debian/rules)
+    "-Dgtk_layer_shell=true"
+  ];
+
+  postInstall = ''
+    # This fixes open as root and handles nemo-with-extensions well.
+    # https://github.com/NixOS/nixpkgs/issues/297570
+    substituteInPlace $out/share/polkit-1/actions/org.nemo.root.policy \
+      --replace-fail "$out/bin/nemo" "/run/current-system/sw/bin/nemo"
+  '';
+
+  preFixup = ''
+    # Used for some non-fd.o icons (e.g. xapp-text-case-symbolic)
+    gappsWrapperArgs+=(
+      --prefix XDG_DATA_DIRS : "${xapp}/share"
+    )
+  '';
+
+  # Taken from libnemo-extension.pc.
+  passthru.extensiondir = "lib/nemo/extensions-3.0";
+
+  meta = with lib; {
+    homepage = "https://github.com/linuxmint/nemo";
+    description = "File browser for Cinnamon";
+    license = [ licenses.gpl2 licenses.lgpl2 ];
+    platforms = platforms.linux;
+    maintainers = teams.cinnamon.members;
+    mainProgram = "nemo";
+  };
+}
+
diff --git a/pkgs/desktops/cinnamon/default.nix b/pkgs/desktops/cinnamon/default.nix
index ffab563f7f5b..e5233484bcbe 100644
--- a/pkgs/desktops/cinnamon/default.nix
+++ b/pkgs/desktops/cinnamon/default.nix
@@ -6,7 +6,6 @@ lib.makeScope pkgs.newScope (self: with self; {
   cinnamon-gsettings-overrides = callPackage ./cinnamon-gsettings-overrides { };
   cinnamon-screensaver = callPackage ./cinnamon-screensaver { };
   cinnamon-session = callPackage ./cinnamon-session { };
-  nemo = callPackage ./nemo { };
   nemo-emblems = callPackage ./nemo-extensions/nemo-emblems { };
   nemo-fileroller = callPackage ./nemo-extensions/nemo-fileroller { };
   nemo-python = callPackage ./nemo-extensions/nemo-python { };
@@ -30,6 +29,7 @@ lib.makeScope pkgs.newScope (self: with self; {
   mint-themes = lib.warn "cinnamon.mint-themes was moved to top-level. Please use pkgs.mint-themes directly." pkgs.mint-themes; # Added on 2024-07-14
   mint-x-icons = lib.warn "cinnamon.mint-x-icons was moved to top-level. Please use pkgs.mint-x-icons directly." pkgs.mint-x-icons; # Added on 2024-07-14
   mint-y-icons = lib.warn "cinnamon.mint-y-icons was moved to top-level. Please use pkgs.mint-y-icons directly." pkgs.mint-y-icons; # Added on 2024-07-14
+  nemo = lib.warn "cinnamon.nemo was moved to top-level. Please use pkgs.nemo directly." pkgs.nemo; # Added on 2024-07-22
   nemoExtensions = throw "cinnamon.nemoExtensions is no longer exposed. To modify list of selected nemo extensions please override cinnamon.nemo-with-extensions."; # Added on 2024-07-14
   pix = lib.warn "cinnamon.pix was moved to top-level. Please use pkgs.pix directly." pkgs.pix; # Added on 2024-07-14
   warpinator = lib.warn "cinnamon.warpinator was moved to top-level. Please use pkgs.warpinator directly." pkgs.warpinator; # Added on 2024-07-14
diff --git a/pkgs/desktops/cinnamon/nemo/default.nix b/pkgs/desktops/cinnamon/nemo/default.nix
deleted file mode 100644
index ba5c3fda7d58..000000000000
--- a/pkgs/desktops/cinnamon/nemo/default.nix
+++ /dev/null
@@ -1,101 +0,0 @@
-{ fetchFromGitHub
-, glib
-, gobject-introspection
-, meson
-, ninja
-, pkg-config
-, lib
-, stdenv
-, wrapGAppsHook3
-, libxml2
-, gtk3
-, gvfs
-, cinnamon-desktop
-, xapp
-, libexif
-, json-glib
-, gtk-layer-shell
-, exempi
-, intltool
-, shared-mime-info
-, cinnamon-translations
-, libgsf
-}:
-
-stdenv.mkDerivation rec {
-  pname = "nemo";
-  version = "6.2.6";
-
-  src = fetchFromGitHub {
-    owner = "linuxmint";
-    repo = pname;
-    rev = version;
-    sha256 = "sha256-2gUIdAKpdL2obfK5lmlwRgyeeIkiFLO8LBdem1hBzkU=";
-  };
-
-  patches = [
-    # Load extensions from NEMO_EXTENSION_DIR environment variable
-    # https://github.com/NixOS/nixpkgs/issues/78327
-    ./load-extensions-from-env.patch
-  ];
-
-  outputs = [ "out" "dev" ];
-
-  buildInputs = [
-    glib
-    gtk3
-    cinnamon-desktop
-    libxml2
-    xapp
-    libexif
-    exempi
-    gvfs
-    libgsf
-    json-glib
-    gtk-layer-shell
-  ];
-
-  nativeBuildInputs = [
-    meson
-    pkg-config
-    ninja
-    wrapGAppsHook3
-    intltool
-    shared-mime-info
-    gobject-introspection
-  ];
-
-  mesonFlags = [
-    # use locales from cinnamon-translations
-    "--localedir=${cinnamon-translations}/share/locale"
-    # enabled by default in Mint packaging (see debian/rules)
-    "-Dgtk_layer_shell=true"
-  ];
-
-  postInstall = ''
-    # This fixes open as root and handles nemo-with-extensions well.
-    # https://github.com/NixOS/nixpkgs/issues/297570
-    substituteInPlace $out/share/polkit-1/actions/org.nemo.root.policy \
-      --replace-fail "$out/bin/nemo" "/run/current-system/sw/bin/nemo"
-  '';
-
-  preFixup = ''
-    # Used for some non-fd.o icons (e.g. xapp-text-case-symbolic)
-    gappsWrapperArgs+=(
-      --prefix XDG_DATA_DIRS : "${xapp}/share"
-    )
-  '';
-
-  # Taken from libnemo-extension.pc.
-  passthru.extensiondir = "lib/nemo/extensions-3.0";
-
-  meta = with lib; {
-    homepage = "https://github.com/linuxmint/nemo";
-    description = "File browser for Cinnamon";
-    license = [ licenses.gpl2 licenses.lgpl2 ];
-    platforms = platforms.linux;
-    maintainers = teams.cinnamon.members;
-    mainProgram = "nemo";
-  };
-}
-
diff --git a/pkgs/desktops/cinnamon/nemo/load-extensions-from-env.patch b/pkgs/desktops/cinnamon/nemo/load-extensions-from-env.patch
deleted file mode 100644
index 610b3490cac3..000000000000
--- a/pkgs/desktops/cinnamon/nemo/load-extensions-from-env.patch
+++ /dev/null
@@ -1,40 +0,0 @@
-diff --git a/libnemo-private/nemo-module.c b/libnemo-private/nemo-module.c
-index 92bcff5..ecadcd8 100644
---- a/libnemo-private/nemo-module.c
-+++ b/libnemo-private/nemo-module.c
-@@ -209,11 +209,16 @@ void
- nemo_module_setup (void)
- {
- 	static gboolean initialized = FALSE;
-+	const gchar *extensiondir = NULL;
- 
- 	if (!initialized) {
- 		initialized = TRUE;
- 		
--		load_module_dir (NEMO_EXTENSIONDIR);
-+		extensiondir = g_getenv ("NEMO_EXTENSION_DIR");
-+		if (extensiondir == NULL) {
-+			extensiondir = NEMO_EXTENSIONDIR;
-+		}
-+		load_module_dir (extensiondir);
- 
- 		eel_debug_call_at_shutdown (free_module_objects);
- 	}
-diff --git a/src/nemo-extensions-list.c b/src/nemo-extensions-list.c
-index 944fc5f..983c396 100644
---- a/src/nemo-extensions-list.c
-+++ b/src/nemo-extensions-list.c
-@@ -129,7 +129,12 @@ module_get_extensions_for_type (GType type)
- int
- main (int argc, char *argv[])
- {
--    populate_from_directory (NEMO_EXTENSIONDIR);
-+    const gchar *extensiondir = NULL;
-+    extensiondir = g_getenv ("NEMO_EXTENSION_DIR");
-+    if (extensiondir == NULL) {
-+        extensiondir = NEMO_EXTENSIONDIR;
-+    }
-+    populate_from_directory (extensiondir);
- 
-     GList *nd_providers;
-     GList *l;
