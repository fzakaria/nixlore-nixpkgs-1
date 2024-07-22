From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/19] nemo-python: Move from cinnamon scope to top-level
Date: Mon, 22 Jul 2024 16:45:56 +0000
Message-ID: <329199.patch.0dbc48ae7025@nixpkgs.nixlore.dev>
In-Reply-To: <329199@nixpkgs.nixlore.dev>
References: <329199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329199/commits/0dbc48ae702514ff46ceccca496173e546db500e
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../load-extensions-from-env.patch            | 27 ++++++++
 pkgs/by-name/ne/nemo-python/package.nix       | 66 +++++++++++++++++++
 pkgs/by-name/ne/nemo-python/python-path.patch | 13 ++++
 pkgs/desktops/cinnamon/default.nix            |  2 +-
 .../nemo-extensions/nemo-python/default.nix   | 62 -----------------
 .../load-extensions-from-env.patch            | 27 --------
 .../nemo-python/python-path.patch             | 13 ----
 .../cinnamon/nemo-extensions/srcs.nix         | 15 -----
 8 files changed, 107 insertions(+), 118 deletions(-)
 create mode 100644 pkgs/by-name/ne/nemo-python/load-extensions-from-env.patch
 create mode 100644 pkgs/by-name/ne/nemo-python/package.nix
 create mode 100644 pkgs/by-name/ne/nemo-python/python-path.patch
 delete mode 100644 pkgs/desktops/cinnamon/nemo-extensions/nemo-python/default.nix
 delete mode 100644 pkgs/desktops/cinnamon/nemo-extensions/nemo-python/load-extensions-from-env.patch
 delete mode 100644 pkgs/desktops/cinnamon/nemo-extensions/nemo-python/python-path.patch
 delete mode 100644 pkgs/desktops/cinnamon/nemo-extensions/srcs.nix

diff --git a/pkgs/by-name/ne/nemo-python/load-extensions-from-env.patch b/pkgs/by-name/ne/nemo-python/load-extensions-from-env.patch
new file mode 100644
index 000000000000..ad9a4abdc387
--- /dev/null
+++ b/pkgs/by-name/ne/nemo-python/load-extensions-from-env.patch
@@ -0,0 +1,27 @@
+diff --git a/src/nemo-python.c b/src/nemo-python.c
+index 8d2acdb..900811b 100644
+--- a/src/nemo-python.c
++++ b/src/nemo-python.c
+@@ -255,6 +255,7 @@ nemo_module_initialize(GTypeModule *module)
+ {
+ 	gchar *user_extensions_dir;
+ 	const gchar *env_string;
++	const gchar *python_extensiondir;
+ 
+ 	env_string = g_getenv("NEMO_PYTHON_DEBUG");
+ 	if (env_string != NULL)
+@@ -269,8 +270,12 @@ nemo_module_initialize(GTypeModule *module)
+ 
+ 	all_types = g_array_new(FALSE, FALSE, sizeof(GType));
+ 
+-	// Look in the new global path, $DATADIR/nemo-python/extensions
+-	nemo_python_load_dir(module, PYTHON_EXTENSION_DIR);
++	// Look in NEMO_PYTHON_EXTENSION_DIR
++	python_extensiondir = g_getenv("NEMO_PYTHON_EXTENSION_DIR");
++	if (python_extensiondir == NULL) {
++		python_extensiondir = PYTHON_EXTENSION_DIR;
++	}
++	nemo_python_load_dir(module, python_extensiondir);
+ 
+ 	// Look in XDG_DATA_DIR, ~/.local/share/nemo-python/extensions
+ 	user_extensions_dir = g_build_filename(g_get_user_data_dir(), 
diff --git a/pkgs/by-name/ne/nemo-python/package.nix b/pkgs/by-name/ne/nemo-python/package.nix
new file mode 100644
index 000000000000..867000c8d71d
--- /dev/null
+++ b/pkgs/by-name/ne/nemo-python/package.nix
@@ -0,0 +1,66 @@
+{ stdenv
+, lib
+, fetchFromGitHub
+, meson
+, pkg-config
+, ninja
+, glib
+, gtk3
+, nemo
+, python3
+}:
+
+stdenv.mkDerivation rec {
+  pname = "nemo-python";
+  version = "6.2.0";
+
+  src = fetchFromGitHub {
+    owner = "linuxmint";
+    repo = "nemo-extensions";
+    rev = version;
+    sha256 = "sha256-qghGgd+OWYiXvcGUfgiQT6rR4mJPAOfOtYB3lWLg4iA=";
+  };
+
+  sourceRoot = "${src.name}/nemo-python";
+
+  patches = [
+    # Load extensions from NEMO_PYTHON_EXTENSION_DIR environment variable
+    # https://github.com/NixOS/nixpkgs/issues/78327
+    ./load-extensions-from-env.patch
+
+    # Pick up all passthru.nemoPythonExtensionDeps via nemo-with-extensions wrapper
+    ./python-path.patch
+  ];
+
+  nativeBuildInputs = [
+    meson
+    pkg-config
+    ninja
+  ];
+
+  buildInputs = [
+    glib
+    gtk3
+    nemo
+    python3
+    python3.pkgs.pygobject3
+  ];
+
+  postPatch = ''
+    # Tries to load libpython3.so via g_module_open ().
+    substituteInPlace meson.build \
+      --replace "get_option('prefix'), get_option('libdir')" "'${python3}/lib'"
+  '';
+
+  PKG_CONFIG_LIBNEMO_EXTENSION_EXTENSIONDIR = "${placeholder "out"}/${nemo.extensiondir}";
+
+  passthru.nemoPythonExtensionDeps = [ python3.pkgs.pygobject3 ];
+
+  meta = with lib; {
+    homepage = "https://github.com/linuxmint/nemo-extensions/tree/master/nemo-python";
+    description = "Python bindings for the Nemo extension library";
+    license = licenses.gpl2Plus;
+    platforms = platforms.linux;
+    maintainers = teams.cinnamon.members;
+  };
+}
diff --git a/pkgs/by-name/ne/nemo-python/python-path.patch b/pkgs/by-name/ne/nemo-python/python-path.patch
new file mode 100644
index 000000000000..62a6a7043076
--- /dev/null
+++ b/pkgs/by-name/ne/nemo-python/python-path.patch
@@ -0,0 +1,13 @@
+diff --git a/src/nemo-python.c b/src/nemo-python.c
+index 8d2acdb..ee24143 100644
+--- a/src/nemo-python.c
++++ b/src/nemo-python.c
+@@ -197,7 +197,7 @@ nemo_python_init_python (void)
+ 	}
+ 	
+ 	debug("Sanitize the python search path");
+-	PyRun_SimpleString("import sys; sys.path = [path for path in sys.path if path]");
++	PyRun_SimpleString("import sys; import os; sys.path = [path for path in sys.path if path]; sys.path += os.getenv(\"NEMO_PYTHON_SEARCH_PATH\").split(os.pathsep)");
+ 	if (PyErr_Occurred())
+ 	{
+ 		PyErr_Print();
diff --git a/pkgs/desktops/cinnamon/default.nix b/pkgs/desktops/cinnamon/default.nix
index 91383d68fb37..72ebc54624f5 100644
--- a/pkgs/desktops/cinnamon/default.nix
+++ b/pkgs/desktops/cinnamon/default.nix
@@ -6,7 +6,6 @@ lib.makeScope pkgs.newScope (self: with self; {
   cinnamon-gsettings-overrides = callPackage ./cinnamon-gsettings-overrides { };
   cinnamon-screensaver = callPackage ./cinnamon-screensaver { };
   cinnamon-session = callPackage ./cinnamon-session { };
-  nemo-python = callPackage ./nemo-extensions/nemo-python { };
   nemo-with-extensions = callPackage ./nemo/wrapper.nix { };
   muffin = callPackage ./muffin { };
 }) // lib.optionalAttrs config.allowAliases {
@@ -30,6 +29,7 @@ lib.makeScope pkgs.newScope (self: with self; {
   nemo = lib.warn "cinnamon.nemo was moved to top-level. Please use pkgs.nemo directly." pkgs.nemo; # Added on 2024-07-22
   nemo-emblems = lib.warn "cinnamon.nemo-emblems was moved to top-level. Please use pkgs.nemo-emblems directly." pkgs.nemo-emblems; # Added on 2024-07-22
   nemo-fileroller = lib.warn "cinnamon.nemo-fileroller was moved to top-level. Please use pkgs.nemo-fileroller directly." pkgs.nemo-fileroller; # Added on 2024-07-22
+  nemo-python = lib.warn "cinnamon.nemo-python was moved to top-level. Please use pkgs.nemo-python directly." pkgs.nemo-python; # Added on 2024-07-22
   nemoExtensions = throw "cinnamon.nemoExtensions is no longer exposed. To modify list of selected nemo extensions please override cinnamon.nemo-with-extensions."; # Added on 2024-07-14
   pix = lib.warn "cinnamon.pix was moved to top-level. Please use pkgs.pix directly." pkgs.pix; # Added on 2024-07-14
   warpinator = lib.warn "cinnamon.warpinator was moved to top-level. Please use pkgs.warpinator directly." pkgs.warpinator; # Added on 2024-07-14
diff --git a/pkgs/desktops/cinnamon/nemo-extensions/nemo-python/default.nix b/pkgs/desktops/cinnamon/nemo-extensions/nemo-python/default.nix
deleted file mode 100644
index f2a872b71e96..000000000000
--- a/pkgs/desktops/cinnamon/nemo-extensions/nemo-python/default.nix
+++ /dev/null
@@ -1,62 +0,0 @@
-{ stdenv
-, lib
-, fetchFromGitHub
-, meson
-, pkg-config
-, ninja
-, glib
-, gtk3
-, nemo
-, python3
-}:
-
-let
-  srcs = import ../srcs.nix { inherit fetchFromGitHub; };
-in
-stdenv.mkDerivation rec {
-  pname = "nemo-python";
-  inherit (srcs) version src;
-
-  sourceRoot = "${src.name}/nemo-python";
-
-  patches = [
-    # Load extensions from NEMO_PYTHON_EXTENSION_DIR environment variable
-    # https://github.com/NixOS/nixpkgs/issues/78327
-    ./load-extensions-from-env.patch
-
-    # Pick up all passthru.nemoPythonExtensionDeps via nemo-with-extensions wrapper
-    ./python-path.patch
-  ];
-
-  nativeBuildInputs = [
-    meson
-    pkg-config
-    ninja
-  ];
-
-  buildInputs = [
-    glib
-    gtk3
-    nemo
-    python3
-    python3.pkgs.pygobject3
-  ];
-
-  postPatch = ''
-    # Tries to load libpython3.so via g_module_open ().
-    substituteInPlace meson.build \
-      --replace "get_option('prefix'), get_option('libdir')" "'${python3}/lib'"
-  '';
-
-  PKG_CONFIG_LIBNEMO_EXTENSION_EXTENSIONDIR = "${placeholder "out"}/${nemo.extensiondir}";
-
-  passthru.nemoPythonExtensionDeps = [ python3.pkgs.pygobject3 ];
-
-  meta = with lib; {
-    homepage = "https://github.com/linuxmint/nemo-extensions/tree/master/nemo-python";
-    description = "Python bindings for the Nemo extension library";
-    license = licenses.gpl2Plus;
-    platforms = platforms.linux;
-    maintainers = teams.cinnamon.members;
-  };
-}
diff --git a/pkgs/desktops/cinnamon/nemo-extensions/nemo-python/load-extensions-from-env.patch b/pkgs/desktops/cinnamon/nemo-extensions/nemo-python/load-extensions-from-env.patch
deleted file mode 100644
index ad9a4abdc387..000000000000
--- a/pkgs/desktops/cinnamon/nemo-extensions/nemo-python/load-extensions-from-env.patch
+++ /dev/null
@@ -1,27 +0,0 @@
-diff --git a/src/nemo-python.c b/src/nemo-python.c
-index 8d2acdb..900811b 100644
---- a/src/nemo-python.c
-+++ b/src/nemo-python.c
-@@ -255,6 +255,7 @@ nemo_module_initialize(GTypeModule *module)
- {
- 	gchar *user_extensions_dir;
- 	const gchar *env_string;
-+	const gchar *python_extensiondir;
- 
- 	env_string = g_getenv("NEMO_PYTHON_DEBUG");
- 	if (env_string != NULL)
-@@ -269,8 +270,12 @@ nemo_module_initialize(GTypeModule *module)
- 
- 	all_types = g_array_new(FALSE, FALSE, sizeof(GType));
- 
--	// Look in the new global path, $DATADIR/nemo-python/extensions
--	nemo_python_load_dir(module, PYTHON_EXTENSION_DIR);
-+	// Look in NEMO_PYTHON_EXTENSION_DIR
-+	python_extensiondir = g_getenv("NEMO_PYTHON_EXTENSION_DIR");
-+	if (python_extensiondir == NULL) {
-+		python_extensiondir = PYTHON_EXTENSION_DIR;
-+	}
-+	nemo_python_load_dir(module, python_extensiondir);
- 
- 	// Look in XDG_DATA_DIR, ~/.local/share/nemo-python/extensions
- 	user_extensions_dir = g_build_filename(g_get_user_data_dir(), 
diff --git a/pkgs/desktops/cinnamon/nemo-extensions/nemo-python/python-path.patch b/pkgs/desktops/cinnamon/nemo-extensions/nemo-python/python-path.patch
deleted file mode 100644
index 62a6a7043076..000000000000
--- a/pkgs/desktops/cinnamon/nemo-extensions/nemo-python/python-path.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/src/nemo-python.c b/src/nemo-python.c
-index 8d2acdb..ee24143 100644
---- a/src/nemo-python.c
-+++ b/src/nemo-python.c
-@@ -197,7 +197,7 @@ nemo_python_init_python (void)
- 	}
- 	
- 	debug("Sanitize the python search path");
--	PyRun_SimpleString("import sys; sys.path = [path for path in sys.path if path]");
-+	PyRun_SimpleString("import sys; import os; sys.path = [path for path in sys.path if path]; sys.path += os.getenv(\"NEMO_PYTHON_SEARCH_PATH\").split(os.pathsep)");
- 	if (PyErr_Occurred())
- 	{
- 		PyErr_Print();
diff --git a/pkgs/desktops/cinnamon/nemo-extensions/srcs.nix b/pkgs/desktops/cinnamon/nemo-extensions/srcs.nix
deleted file mode 100644
index 3629b84b4a59..000000000000
--- a/pkgs/desktops/cinnamon/nemo-extensions/srcs.nix
+++ /dev/null
@@ -1,15 +0,0 @@
-{ fetchFromGitHub }:
-
-rec {
-  # When you bump this, you should make sure all nemo-extensions
-  # are actually using this file since we try to deal with tags
-  # like nemo-fileroller-5.6.1 according to upstream's wishes.
-  version = "6.2.0";
-
-  src = fetchFromGitHub {
-    owner = "linuxmint";
-    repo = "nemo-extensions";
-    rev = version;
-    sha256 = "sha256-qghGgd+OWYiXvcGUfgiQT6rR4mJPAOfOtYB3lWLg4iA=";
-  };
-}
