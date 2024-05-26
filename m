From: "Johannes Rosenberger" <johannes@jorsn.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openlp: 2.4.6 -> 3.1.2
Date: Sun, 26 May 2024 16:15:50 +0000
Message-ID: <314882.patch.aa093aff1385@nixpkgs.nixlore.dev>
In-Reply-To: <314882@nixpkgs.nixlore.dev>
References: <314882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314882/commits/aa093aff13857da28ed45b32682d75978deb2134
X-GitHub-Login: jorsn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/openlp/default.nix | 37 +++++------
 pkgs/applications/misc/openlp/lib.nix     | 79 +++++++++++++++--------
 pkgs/top-level/all-packages.nix           |  1 -
 3 files changed, 68 insertions(+), 49 deletions(-)

diff --git a/pkgs/applications/misc/openlp/default.nix b/pkgs/applications/misc/openlp/default.nix
index c77b494f08ca..de263efc6983 100644
--- a/pkgs/applications/misc/openlp/default.nix
+++ b/pkgs/applications/misc/openlp/default.nix
@@ -3,29 +3,17 @@
 { lib, mkDerivation, wrapGAppsHook3, python3Packages
 
 # qt deps
-, qtbase, qtmultimedia
+, qtbase
 
 # optional deps
-, pdfSupport ? false, mupdf  # alternatively could use ghostscript
+, pdfSupport ? false
 , presentationSupport ? false, libreoffice-unwrapped
 , vlcSupport ? false
-, gstreamerSupport ? false, gst_all_1, gstPlugins ? (gst: [
-    gst.gst-plugins-base
-    gst.gst-plugins-good
-    gst.gst-plugins-bad
-    gst.gst-plugins-ugly
-  ])
-
 #, enableMySql ? false      # Untested. If interested, contact maintainer.
 #, enablePostgreSql ? false # Untested. If interested, contact maintainer.
 #, enableJenkinsApi ? false # Untested. If interested, contact maintainer.
 }:
 
-let p = gstPlugins gst_all_1;
-# If gstreamer is activated but no plugins are given, it will at runtime
-# create the false illusion of being usable.
-in assert gstreamerSupport -> (builtins.isList p && builtins.length p > 0);
-
 let
   # optional packages
   libreofficePath = "${libreoffice-unwrapped}/lib/libreoffice/program";
@@ -34,18 +22,22 @@ let
   inherit (lib.lists) optional optionals;
   wrapSetVar = var: ''--set ${var} "''$${var}"'';
 
+  pythonPackages = python3Packages.overrideScope (final: prev: {
+    pyqt5 = prev.pyqt5.override { withMultimedia = true; };
+    pyqt5-multimedia = final.pyqt5;
+  });
+
   # base pkg/lib
-  baseLib = python3Packages.callPackage ./lib.nix { };
+  baseLib = pythonPackages.callPackage ./lib.nix { };
 in mkDerivation {
-  pname = baseLib.pname + lib.optionalString (pdfSupport && presentationSupport && vlcSupport && gstreamerSupport) "-full";
+  pname = baseLib.pname + lib.optionalString (pdfSupport && presentationSupport && vlcSupport) "-full";
   inherit (baseLib) version src;
 
   nativeBuildInputs = [ python3Packages.wrapPython wrapGAppsHook3 ];
-  buildInputs = [ qtbase ] ++ optionals gstreamerSupport
-    ([ qtmultimedia.bin gst_all_1.gstreamer ] ++ gstPlugins gst_all_1);
-  propagatedBuildInputs = optional pdfSupport mupdf
+  buildInputs = [ qtbase ];
+  propagatedBuildInputs = optional pdfSupport pythonPackages.pymupdf
     ++ optional presentationSupport libreoffice-unwrapped;
-  pythonPath = [ baseLib ] ++ optional vlcSupport python3Packages.python-vlc;
+  pythonPath = [ baseLib ] ++ optional vlcSupport pythonPackages.python-vlc;
     # ++ optional enableMySql mysql-connector  # Untested. If interested, contact maintainer.
     # ++ optional enablePostgreSql psycopg2    # Untested. If interested, contact maintainer.
     # ++ optional enableJenkinsApi jenkinsapi  # Untested. If interested, contact maintainer.
@@ -64,13 +56,16 @@ in mkDerivation {
     [ "PYTHONPATH" "LD_LIBRARY_PATH" "JAVA_HOME" ];
   makeWrapperArgs = [
     "\${gappsWrapperArgs[@]}"
+    # Force the app to use QT_PLUGIN_PATH values from wrapper
+    "--unset QT_PLUGIN_PATH"
     "\${qtWrapperArgs[@]}"
+    #--set QTWEBENGINE_RESOURCES_PATH "${qtwebengine}/resources"
   ] ++ optionals presentationSupport
     ([ "--prefix PATH : ${libreoffice-unwrapped}/bin" ]
       ++ map wrapSetVar [ "URE_BOOTSTRAP" "UNO_PATH" ]);
 
   installPhase = ''
-    install -D openlp.py $out/bin/openlp
+    install -D run_openlp.py $out/bin/openlp
   '';
 
   preFixup = ''
diff --git a/pkgs/applications/misc/openlp/lib.nix b/pkgs/applications/misc/openlp/lib.nix
index ea22f54ac022..87a5192362a1 100644
--- a/pkgs/applications/misc/openlp/lib.nix
+++ b/pkgs/applications/misc/openlp/lib.nix
@@ -1,20 +1,43 @@
 # This file contains the base package, some of which is compiled.
 # Runtime glue to optinal runtime dependencies is in 'default.nix'.
-{ fetchurl, lib, qt5
+{ fetchFromGitLab, lib, qt5
 
 # python deps
-, python, buildPythonPackage
-, alembic, beautifulsoup4, chardet, lxml, mako, pyenchant
-, pyqt5-webkit, pyxdg, sip4, sqlalchemy, sqlalchemy-migrate
+, python, pythonPackages, buildPythonPackage
+, alembic
+, beautifulsoup4
+, chardet
+, dbus-python
+, distro
+, flask
+, flask-cors
+, lxml
+, mako
+, packaging
+, platformdirs
+, pyicu
+, pymediainfo
+, pyenchant
+, pytest-runner
+, pyqt5
+, pyqtwebengine
+, qtawesome
+, qrcode
+, requests
+, sqlalchemy
+, waitress
+, websockets
 }:
 
 buildPythonPackage rec {
   pname = "openlp";
-  version = "2.4.6";
+  version = "3.1.2";
 
-  src = fetchurl {
-    url = "https://get.openlp.org/${version}/OpenLP-${version}.tar.gz";
-    sha256 = "f63dcf5f1f8a8199bf55e806b44066ad920d26c9cf67ae432eb8cdd1e761fc30";
+  src = fetchFromGitLab {
+    owner = "openlp";
+    repo = pname;
+    rev = version;
+    hash = "sha256-SdLdgFXTEl1E9zPktnGTzH+qZj7bVZ4QTy1nZuvWc08=";
   };
 
   doCheck = false;
@@ -31,25 +54,32 @@ buildPythonPackage rec {
   # See also https://discourse.nixos.org/t/qt-plugin-path-unset-in-test-phase/
 
   #nativeCheckInputs = [ mock nose ];
-  nativeBuildInputs = [ qt5.qttools ];
+  nativeBuildInputs = [ qt5.qttools pytest-runner ];
   propagatedBuildInputs = [
     alembic
     beautifulsoup4
     chardet
+    dbus-python
+    distro
+    flask
+    flask-cors
     lxml
     mako
+    packaging
+    platformdirs
+    pyicu
+    pymediainfo
     pyenchant
-    pyqt5-webkit
-    pyxdg
-    sip4
+    pyqt5
+    pyqtwebengine
+    qtawesome
+    qrcode
+    requests
     sqlalchemy
-    sqlalchemy-migrate
+    waitress
+    websockets
   ];
 
-  prePatch = ''
-    echo 'from vlc import *' > openlp/core/ui/media/vendor/vlc.py
-  '';
-
   dontWrapQtApps = true;
   dontWrapGApps = true;
   postInstall = ''
@@ -64,7 +94,6 @@ buildPythonPackage rec {
   '';
 
   preFixup = ''
-    rm -r $out/${python.sitePackages}/tests
     rm -r $out/bin
   '';
 
@@ -87,17 +116,13 @@ buildPythonPackage rec {
       * Quickly and easily import songs from other popular presentation packages
       * Easy enough to use to get up and running in less than 10 minutes
 
-      Remark: This pkg only supports sqlite dbs. If you wish to have support for
-            mysql or postgresql dbs, or Jenkins, please contact the maintainer.
+      Remarks:
 
-      Bugs which affect this software packaged in Nixpkgs:
+      1. The web remote is not installed by Nix. It must be installed by OpenLP,
+         as described here: https://manual.openlp.org/configure.html#web-remote
 
-      1. The package must disable checks, because they are lacking the qt env.
-         (see pkg source and https://discourse.nixos.org/t/qt-plugin-path-unset-in-test-phase/)
-      2. There is a segfault on exit. Not a real problem, according to debug log, everything
-         shuts down correctly. Maybe related to https://forums.openlp.org/discussion/3620/crash-on-exit.
-         Plan: Wait for OpenLP-3, since it is already in beta 1
-         (2021-02-09; news: https://openlp.org/blog/).
+      2. This pkg only supports sqlite dbs. If you wish to have support for
+         mysql or postgresql dbs, or Jenkins, please contact the maintainer.
     '';
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 47bf66cd84be..6d1f3648dc76 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -37744,7 +37744,6 @@ with pkgs;
     pdfSupport = true;
     presentationSupport = true;
     vlcSupport = true;
-    gstreamerSupport = true;
   };
 
   autodock-vina = callPackage ../applications/science/chemistry/autodock-vina { };
