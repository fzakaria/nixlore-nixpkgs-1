From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gramps: move to pkgs/by-name
Date: Wed, 15 Jan 2025 15:51:04 +0000
Message-ID: <374090.patch.0431d8684e8f@nixpkgs.nixlore.dev>
In-Reply-To: <374090@nixpkgs.nixlore.dev>
References: <374090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374090/commits/0431d8684e8fb1c23ee75eb9cf24d9c16cf20c5d
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../check-locale-hasattr-textdomain.patch     |  19 ---
 pkgs/applications/misc/gramps/default.nix     | 122 ------------------
 .../gramps/disable-gtk-warning-dialog.patch   |  14 --
 .../check-locale-hasattr-textdomain.patch     |  19 +++
 .../gramps/disable-gtk-warning-dialog.patch   |  14 ++
 pkgs/by-name/gr/gramps/package.nix            | 122 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   4 -
 7 files changed, 155 insertions(+), 159 deletions(-)
 delete mode 100644 pkgs/applications/misc/gramps/check-locale-hasattr-textdomain.patch
 delete mode 100644 pkgs/applications/misc/gramps/default.nix
 delete mode 100644 pkgs/applications/misc/gramps/disable-gtk-warning-dialog.patch
 create mode 100644 pkgs/by-name/gr/gramps/check-locale-hasattr-textdomain.patch
 create mode 100644 pkgs/by-name/gr/gramps/disable-gtk-warning-dialog.patch
 create mode 100644 pkgs/by-name/gr/gramps/package.nix

diff --git a/pkgs/applications/misc/gramps/check-locale-hasattr-textdomain.patch b/pkgs/applications/misc/gramps/check-locale-hasattr-textdomain.patch
deleted file mode 100644
index e1573ba5de33..000000000000
--- a/pkgs/applications/misc/gramps/check-locale-hasattr-textdomain.patch
+++ /dev/null
@@ -1,19 +0,0 @@
-diff --git a/gramps/gen/utils/grampslocale.py b/gramps/gen/utils/grampslocale.py
-index f25030e..59c1c90 100644
---- a/gramps/gen/utils/grampslocale.py
-+++ b/gramps/gen/utils/grampslocale.py
-@@ -370,8 +370,12 @@ class GrampsLocale:
-                 )
-             else:
-                 # bug12278, _build_popup_ui() under linux and macOS
--                locale.textdomain(self.localedomain)
--                locale.bindtextdomain(self.localedomain, self.localedir)
-+                if hasattr(locale, 'textdomain'):
-+                    locale.textdomain(self.localedomain)
-+                    locale.bindtextdomain(self.localedomain, self.localedir)
-+                else:
-+                    gettext.textdomain(self.localedomain)
-+                    gettext.bindtextdomain(self.localedomain, self.localedir)
- 
-         self.rtl_locale = False
-         if self.language[0] in _RTL_LOCALES:
diff --git a/pkgs/applications/misc/gramps/default.nix b/pkgs/applications/misc/gramps/default.nix
deleted file mode 100644
index 91e1e5853cf8..000000000000
--- a/pkgs/applications/misc/gramps/default.nix
+++ /dev/null
@@ -1,122 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  gtk3,
-  pythonPackages,
-  glibcLocales,
-  intltool,
-  gexiv2,
-  pango,
-  gobject-introspection,
-  wrapGAppsHook3,
-  gettext,
-  # Optional packages:
-  enableOSM ? true,
-  osm-gps-map,
-  glib-networking,
-  enableGraphviz ? true,
-  graphviz,
-  enableGhostscript ? true,
-  ghostscript,
-}:
-
-let
-  inherit (pythonPackages) buildPythonApplication pythonOlder;
-in
-buildPythonApplication rec {
-  version = "5.2.3";
-  pname = "gramps";
-  pyproject = true;
-
-  disabled = pythonOlder "3.8";
-
-  src = fetchFromGitHub {
-    owner = "gramps-project";
-    repo = "gramps";
-    tag = "v${version}";
-    hash = "sha256-DfKKB+rgMGQ8HTqhCp11UTYLj3Fdd0B0v4a922GJ8L8=";
-  };
-
-  patches = [
-    # textdomain doesn't exist as a property on locale when running on Darwin
-    ./check-locale-hasattr-textdomain.patch
-    # disables the startup warning about bad GTK installation
-    ./disable-gtk-warning-dialog.patch
-  ];
-
-  nativeBuildInputs = [
-    wrapGAppsHook3
-    intltool
-    gettext
-    gobject-introspection
-    pythonPackages.setuptools
-  ];
-
-  nativeCheckInputs = [
-    glibcLocales
-    pythonPackages.unittestCheckHook
-    pythonPackages.jsonschema
-    pythonPackages.mock
-    pythonPackages.lxml
-  ];
-
-  buildInputs =
-    [
-      gtk3
-      pango
-      gexiv2
-    ]
-    # Map support
-    ++ lib.optionals enableOSM [
-      osm-gps-map
-      glib-networking
-    ]
-    # Graphviz support
-    ++ lib.optional enableGraphviz graphviz
-    # Ghostscript support
-    ++ lib.optional enableGhostscript ghostscript;
-
-  propagatedBuildInputs = with pythonPackages; [
-    berkeleydb
-    pyicu
-    pygobject3
-    pycairo
-  ];
-
-  preCheck = ''
-    export HOME=$(mktemp -d)
-    mkdir .git # Make gramps think that it's not in an installed state
-  '';
-
-  dontWrapGApps = true;
-
-  preFixup = ''
-    makeWrapperArgs+=(
-      "''${gappsWrapperArgs[@]}"
-    )
-  '';
-
-  # https://github.com/NixOS/nixpkgs/issues/149812
-  # https://nixos.org/manual/nixpkgs/stable/#ssec-gnome-hooks-gobject-introspection
-  strictDeps = false;
-
-  meta = with lib; {
-    description = "Genealogy software";
-    mainProgram = "gramps";
-    homepage = "https://gramps-project.org";
-    maintainers = with maintainers; [
-      jk
-      pinpox
-      tomasajt
-    ];
-    changelog = "https://github.com/gramps-project/gramps/blob/${src.rev}/ChangeLog";
-    longDescription = ''
-      Every person has their own story but they are also part of a collective
-      family history. Gramps gives you the ability to record the many details of
-      an individual's life as well as the complex relationships between various
-      people, places and events. All of your research is kept organized,
-      searchable and as precise as you need it to be.
-    '';
-    license = licenses.gpl2Plus;
-  };
-}
diff --git a/pkgs/applications/misc/gramps/disable-gtk-warning-dialog.patch b/pkgs/applications/misc/gramps/disable-gtk-warning-dialog.patch
deleted file mode 100644
index c97fe9dde9f4..000000000000
--- a/pkgs/applications/misc/gramps/disable-gtk-warning-dialog.patch
+++ /dev/null
@@ -1,14 +0,0 @@
-diff --git a/gramps/gui/grampsgui.py b/gramps/gui/grampsgui.py
-index 0c0d4c3..522f65a 100644
---- a/gramps/gui/grampsgui.py
-+++ b/gramps/gui/grampsgui.py
-@@ -573,9 +573,6 @@ class Gramps:
-         dbstate = DbState()
-         self._vm = ViewManager(app, dbstate, config.get("interface.view-categories"))
- 
--        if lin() and glocale.lang != "C" and not gettext.find(GTK_GETTEXT_DOMAIN):
--            _display_gtk_gettext_message(parent=self._vm.window)
--
-         _display_translator_message(parent=self._vm.window)
- 
-         self._vm.init_interface()
diff --git a/pkgs/by-name/gr/gramps/check-locale-hasattr-textdomain.patch b/pkgs/by-name/gr/gramps/check-locale-hasattr-textdomain.patch
new file mode 100644
index 000000000000..e1573ba5de33
--- /dev/null
+++ b/pkgs/by-name/gr/gramps/check-locale-hasattr-textdomain.patch
@@ -0,0 +1,19 @@
+diff --git a/gramps/gen/utils/grampslocale.py b/gramps/gen/utils/grampslocale.py
+index f25030e..59c1c90 100644
+--- a/gramps/gen/utils/grampslocale.py
++++ b/gramps/gen/utils/grampslocale.py
+@@ -370,8 +370,12 @@ class GrampsLocale:
+                 )
+             else:
+                 # bug12278, _build_popup_ui() under linux and macOS
+-                locale.textdomain(self.localedomain)
+-                locale.bindtextdomain(self.localedomain, self.localedir)
++                if hasattr(locale, 'textdomain'):
++                    locale.textdomain(self.localedomain)
++                    locale.bindtextdomain(self.localedomain, self.localedir)
++                else:
++                    gettext.textdomain(self.localedomain)
++                    gettext.bindtextdomain(self.localedomain, self.localedir)
+ 
+         self.rtl_locale = False
+         if self.language[0] in _RTL_LOCALES:
diff --git a/pkgs/by-name/gr/gramps/disable-gtk-warning-dialog.patch b/pkgs/by-name/gr/gramps/disable-gtk-warning-dialog.patch
new file mode 100644
index 000000000000..c97fe9dde9f4
--- /dev/null
+++ b/pkgs/by-name/gr/gramps/disable-gtk-warning-dialog.patch
@@ -0,0 +1,14 @@
+diff --git a/gramps/gui/grampsgui.py b/gramps/gui/grampsgui.py
+index 0c0d4c3..522f65a 100644
+--- a/gramps/gui/grampsgui.py
++++ b/gramps/gui/grampsgui.py
+@@ -573,9 +573,6 @@ class Gramps:
+         dbstate = DbState()
+         self._vm = ViewManager(app, dbstate, config.get("interface.view-categories"))
+ 
+-        if lin() and glocale.lang != "C" and not gettext.find(GTK_GETTEXT_DOMAIN):
+-            _display_gtk_gettext_message(parent=self._vm.window)
+-
+         _display_translator_message(parent=self._vm.window)
+ 
+         self._vm.init_interface()
diff --git a/pkgs/by-name/gr/gramps/package.nix b/pkgs/by-name/gr/gramps/package.nix
new file mode 100644
index 000000000000..5924ed67d4b8
--- /dev/null
+++ b/pkgs/by-name/gr/gramps/package.nix
@@ -0,0 +1,122 @@
+{
+  lib,
+  fetchFromGitHub,
+  gtk3,
+  python3Packages,
+  glibcLocales,
+  intltool,
+  gexiv2,
+  pango,
+  gobject-introspection,
+  wrapGAppsHook3,
+  gettext,
+  # Optional packages:
+  enableOSM ? true,
+  osm-gps-map,
+  glib-networking,
+  enableGraphviz ? true,
+  graphviz,
+  enableGhostscript ? true,
+  ghostscript,
+}:
+
+let
+  inherit (python3Packages) buildPythonApplication pythonOlder;
+in
+buildPythonApplication rec {
+  version = "5.2.3";
+  pname = "gramps";
+  pyproject = true;
+
+  disabled = pythonOlder "3.8";
+
+  src = fetchFromGitHub {
+    owner = "gramps-project";
+    repo = "gramps";
+    tag = "v${version}";
+    hash = "sha256-DfKKB+rgMGQ8HTqhCp11UTYLj3Fdd0B0v4a922GJ8L8=";
+  };
+
+  patches = [
+    # textdomain doesn't exist as a property on locale when running on Darwin
+    ./check-locale-hasattr-textdomain.patch
+    # disables the startup warning about bad GTK installation
+    ./disable-gtk-warning-dialog.patch
+  ];
+
+  nativeBuildInputs = [
+    wrapGAppsHook3
+    intltool
+    gettext
+    gobject-introspection
+    python3Packages.setuptools
+  ];
+
+  nativeCheckInputs = [
+    glibcLocales
+    python3Packages.unittestCheckHook
+    python3Packages.jsonschema
+    python3Packages.mock
+    python3Packages.lxml
+  ];
+
+  buildInputs =
+    [
+      gtk3
+      pango
+      gexiv2
+    ]
+    # Map support
+    ++ lib.optionals enableOSM [
+      osm-gps-map
+      glib-networking
+    ]
+    # Graphviz support
+    ++ lib.optional enableGraphviz graphviz
+    # Ghostscript support
+    ++ lib.optional enableGhostscript ghostscript;
+
+  propagatedBuildInputs = with python3Packages; [
+    berkeleydb
+    pyicu
+    pygobject3
+    pycairo
+  ];
+
+  preCheck = ''
+    export HOME=$(mktemp -d)
+    mkdir .git # Make gramps think that it's not in an installed state
+  '';
+
+  dontWrapGApps = true;
+
+  preFixup = ''
+    makeWrapperArgs+=(
+      "''${gappsWrapperArgs[@]}"
+    )
+  '';
+
+  # https://github.com/NixOS/nixpkgs/issues/149812
+  # https://nixos.org/manual/nixpkgs/stable/#ssec-gnome-hooks-gobject-introspection
+  strictDeps = false;
+
+  meta = with lib; {
+    description = "Genealogy software";
+    mainProgram = "gramps";
+    homepage = "https://gramps-project.org";
+    maintainers = with maintainers; [
+      jk
+      pinpox
+      tomasajt
+    ];
+    changelog = "https://github.com/gramps-project/gramps/blob/${src.rev}/ChangeLog";
+    longDescription = ''
+      Every person has their own story but they are also part of a collective
+      family history. Gramps gives you the ability to record the many details of
+      an individual's life as well as the complex relationships between various
+      people, places and events. All of your research is kept organized,
+      searchable and as precise as you need it to be.
+    '';
+    license = licenses.gpl2Plus;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1c7e14fba420..a657777af877 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13726,10 +13726,6 @@ with pkgs;
 
   gphoto2fs = callPackage ../applications/misc/gphoto2/gphotofs.nix { };
 
-  gramps = callPackage ../applications/misc/gramps {
-        pythonPackages = python3Packages;
-  };
-
   graphicsmagick_q16 = graphicsmagick.override { quantumdepth = 16; };
   graphicsmagick-imagemagick-compat = graphicsmagick.imagemagick-compat;
 
