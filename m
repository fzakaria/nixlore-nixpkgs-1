From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] gramps: move to python3Packages
Date: Wed, 18 Jun 2025 11:18:23 +0000
Message-ID: <417806.patch.844a78baac37@nixpkgs.nixlore.dev>
In-Reply-To: <417806@nixpkgs.nixlore.dev>
References: <417806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417806/commits/844a78baac3759104e806663ed96f22487636bb4
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../check-locale-hasattr-textdomain.patch     |  19 ---
 .../gramps/disable-gtk-warning-dialog.patch   |  13 --
 pkgs/by-name/gr/gramps/package.nix            | 126 ----------------
 .../check-locale-hasattr-textdomain.patch     |  19 +++
 .../python-modules/gramps/default.nix         | 138 ++++++++++++++++++
 .../gramps/disable-gtk-warning-dialog.patch   |  13 ++
 pkgs/top-level/all-packages.nix               |   2 +
 pkgs/top-level/python-packages.nix            |   2 +
 8 files changed, 174 insertions(+), 158 deletions(-)
 delete mode 100644 pkgs/by-name/gr/gramps/check-locale-hasattr-textdomain.patch
 delete mode 100644 pkgs/by-name/gr/gramps/disable-gtk-warning-dialog.patch
 delete mode 100644 pkgs/by-name/gr/gramps/package.nix
 create mode 100644 pkgs/development/python-modules/gramps/check-locale-hasattr-textdomain.patch
 create mode 100644 pkgs/development/python-modules/gramps/default.nix
 create mode 100644 pkgs/development/python-modules/gramps/disable-gtk-warning-dialog.patch

diff --git a/pkgs/by-name/gr/gramps/check-locale-hasattr-textdomain.patch b/pkgs/by-name/gr/gramps/check-locale-hasattr-textdomain.patch
deleted file mode 100644
index e1573ba5de33..000000000000
--- a/pkgs/by-name/gr/gramps/check-locale-hasattr-textdomain.patch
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
diff --git a/pkgs/by-name/gr/gramps/disable-gtk-warning-dialog.patch b/pkgs/by-name/gr/gramps/disable-gtk-warning-dialog.patch
deleted file mode 100644
index 5d07253de264..000000000000
--- a/pkgs/by-name/gr/gramps/disable-gtk-warning-dialog.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/gramps/gui/grampsgui.py b/gramps/gui/grampsgui.py
-index 26ef1a2..217e2a6 100644
---- a/gramps/gui/grampsgui.py
-+++ b/gramps/gui/grampsgui.py
-@@ -575,7 +575,7 @@ class Gramps:
- 
-         if (
-             lin()
--            and "SNAP" not in os.environ
-+            and False
-             and glocale.lang != "C"
-             and not gettext.find(GTK_GETTEXT_DOMAIN)
-         ):
diff --git a/pkgs/by-name/gr/gramps/package.nix b/pkgs/by-name/gr/gramps/package.nix
deleted file mode 100644
index 970e84a93218..000000000000
--- a/pkgs/by-name/gr/gramps/package.nix
+++ /dev/null
@@ -1,126 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  gtk3,
-  python3Packages,
-  glibcLocales,
-  intltool,
-  gexiv2,
-  pango,
-  gobject-introspection,
-  wrapGAppsHook3,
-  gettext,
-  desktopToDarwinBundle,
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
-python3Packages.buildPythonApplication rec {
-  version = "6.0.3";
-  pname = "gramps";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "gramps-project";
-    repo = "gramps";
-    tag = "v${version}";
-    hash = "sha256-dmokrAN6ZC7guMYHifNifL9rXqZPW+Z5LudQhIUxMs8=";
-  };
-
-  patches = [
-    # textdomain doesn't exist as a property on locale when running on Darwin
-    ./check-locale-hasattr-textdomain.patch
-    # disables the startup warning about bad GTK installation
-    ./disable-gtk-warning-dialog.patch
-  ];
-
-  build-system = [
-    python3Packages.setuptools
-  ];
-
-  dependencies = with python3Packages; [
-    berkeleydb
-    orjson
-    pyicu
-    pygobject3
-    pycairo
-  ];
-
-  nativeBuildInputs = [
-    wrapGAppsHook3
-    intltool
-    gettext
-    gobject-introspection
-  ];
-
-  nativeCheckInputs = [
-    glibcLocales
-    python3Packages.unittestCheckHook
-    python3Packages.jsonschema
-    python3Packages.mock
-    python3Packages.lxml
-  ]
-  # TODO: use JHBuild to build the Gramps' bundle
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    desktopToDarwinBundle
-  ];
-
-  buildInputs = [
-    gtk3
-    pango
-    gexiv2
-  ]
-  # Map support
-  ++ lib.optionals enableOSM [
-    osm-gps-map
-    glib-networking
-  ]
-  # Graphviz support
-  ++ lib.optional enableGraphviz graphviz
-  # Ghostscript support
-  ++ lib.optional enableGhostscript ghostscript;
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
diff --git a/pkgs/development/python-modules/gramps/check-locale-hasattr-textdomain.patch b/pkgs/development/python-modules/gramps/check-locale-hasattr-textdomain.patch
new file mode 100644
index 000000000000..e1573ba5de33
--- /dev/null
+++ b/pkgs/development/python-modules/gramps/check-locale-hasattr-textdomain.patch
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
diff --git a/pkgs/development/python-modules/gramps/default.nix b/pkgs/development/python-modules/gramps/default.nix
new file mode 100644
index 000000000000..e8959226d37e
--- /dev/null
+++ b/pkgs/development/python-modules/gramps/default.nix
@@ -0,0 +1,138 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  gtk3,
+  buildPythonPackage,
+  glibcLocales,
+  intltool,
+  gexiv2,
+  pango,
+  gobject-introspection,
+  wrapGAppsHook3,
+  gettext,
+  desktopToDarwinBundle,
+  # Optional packages:
+  enableOSM ? true,
+  osm-gps-map,
+  glib-networking,
+  enableGraphviz ? true,
+  graphviz,
+  enableGhostscript ? true,
+  ghostscript,
+
+  setuptools,
+  berkeleydb,
+  orjson,
+  pyicu,
+  pygobject3,
+  pycairo,
+
+  unittestCheckHook,
+  jsonschema,
+  mock,
+  lxml,
+}:
+
+buildPythonPackage rec {
+  version = "6.0.3";
+  pname = "gramps";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "gramps-project";
+    repo = "gramps";
+    tag = "v${version}";
+    hash = "sha256-dmokrAN6ZC7guMYHifNifL9rXqZPW+Z5LudQhIUxMs8=";
+  };
+
+  patches = [
+    # textdomain doesn't exist as a property on locale when running on Darwin
+    ./check-locale-hasattr-textdomain.patch
+    # disables the startup warning about bad GTK installation
+    ./disable-gtk-warning-dialog.patch
+  ];
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    berkeleydb
+    orjson
+    pyicu
+    pygobject3
+    pycairo
+  ];
+
+  nativeBuildInputs = [
+    wrapGAppsHook3
+    intltool
+    gettext
+    gobject-introspection
+  ]
+  # TODO: use JHBuild to build the Gramps' bundle
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    desktopToDarwinBundle
+  ];
+
+  nativeCheckInputs = [
+    glibcLocales
+    unittestCheckHook
+    jsonschema
+    mock
+    lxml
+  ];
+
+  buildInputs = [
+    gtk3
+    pango
+    gexiv2
+  ]
+  # Map support
+  ++ lib.optionals enableOSM [
+    osm-gps-map
+    glib-networking
+  ]
+  # Graphviz support
+  ++ lib.optional enableGraphviz graphviz
+  # Ghostscript support
+  ++ lib.optional enableGhostscript ghostscript;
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
diff --git a/pkgs/development/python-modules/gramps/disable-gtk-warning-dialog.patch b/pkgs/development/python-modules/gramps/disable-gtk-warning-dialog.patch
new file mode 100644
index 000000000000..5d07253de264
--- /dev/null
+++ b/pkgs/development/python-modules/gramps/disable-gtk-warning-dialog.patch
@@ -0,0 +1,13 @@
+diff --git a/gramps/gui/grampsgui.py b/gramps/gui/grampsgui.py
+index 26ef1a2..217e2a6 100644
+--- a/gramps/gui/grampsgui.py
++++ b/gramps/gui/grampsgui.py
+@@ -575,7 +575,7 @@ class Gramps:
+ 
+         if (
+             lin()
+-            and "SNAP" not in os.environ
++            and False
+             and glocale.lang != "C"
+             and not gettext.find(GTK_GETTEXT_DOMAIN)
+         ):
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f1f178de9235..2851ac129a3a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3109,6 +3109,8 @@ with pkgs;
 
   grails = callPackage ../development/web/grails { jdk = null; };
 
+  gramps = python3Packages.toPythonApplication python3Packages.gramps;
+
   graylog-6_0 = callPackage ../tools/misc/graylog/6.0.nix { };
 
   inherit
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7457cb63d539..285582c66298 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6191,6 +6191,8 @@ self: super: with self; {
 
   grammalecte = callPackage ../development/python-modules/grammalecte { };
 
+  gramps = callPackage ../development/python-modules/gramps { };
+
   grandalf = callPackage ../development/python-modules/grandalf { };
 
   granian = callPackage ../development/python-modules/granian { };
