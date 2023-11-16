From: "Ivan Mincik" <ivan.mincik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qgis: enable tests
Date: Thu, 16 Nov 2023 16:16:29 +0000
Message-ID: <267919.patch.3d85bf260fe3@nixpkgs.nixlore.dev>
In-Reply-To: <267919@nixpkgs.nixlore.dev>
References: <267919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267919/commits/3d85bf260fe313c0b3dd0789f3234bb803d9890b
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/gis/qgis/unwrapped.nix | 47 +++++++++++++++++++++++-
 pkgs/top-level/all-packages.nix          |  4 ++
 2 files changed, 50 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/gis/qgis/unwrapped.nix b/pkgs/applications/gis/qgis/unwrapped.nix
index 484b61b9acda..abfc2d7c4113 100644
--- a/pkgs/applications/gis/qgis/unwrapped.nix
+++ b/pkgs/applications/gis/qgis/unwrapped.nix
@@ -27,6 +27,7 @@
 , ninja
 , openssl
 , pdal
+, perl
 , postgresql
 , proj
 , protobuf
@@ -45,6 +46,9 @@
 , qwt
 , sqlite
 , txt2tags
+, xfontsel
+, xorg
+, xvfb-run
 , zstd
 }:
 
@@ -60,6 +64,8 @@ let
   };
 
   pythonBuildInputs = with py.pkgs; [
+    # FIXME: remove not needed packages
+    # See: https://github.com/qgis/QGIS/blob/master/.docker/qgis3-qt5-build-deps.dockerfile
     chardet
     gdal
     jinja2
@@ -155,7 +161,10 @@ in mkDerivation rec {
   cmakeFlags = [
     "-DWITH_3D=True"
     "-DWITH_PDAL=True"
-    "-DENABLE_TESTS=False"
+    "-DENABLE_TESTS=True"
+    "-DHAS_KDE_QT5_PDF_TRANSFORM_FIX=True"
+    "-DHAS_KDE_QT5_SMALL_CAPS_FIX=True"
+    "-DHAS_KDE_QT5_FONT_STRETCH_FIX=True"
     "-DQT_PLUGINS_DIR=${qtbase}/${qtbase.qtPluginPrefix}"
   ] ++ lib.optional (!withWebKit) "-DWITH_QTWEBKIT=OFF"
     ++ lib.optional withServer [
@@ -185,6 +194,42 @@ in mkDerivation rec {
     done
   '';
 
+
+  doCheck = true;
+
+  # List of build dependencies:
+  # https://github.com/qgis/QGIS/blob/master/.docker/qgis3-qt5-build-deps.dockerfile
+  nativeCheckInputs = [
+    wrapQtAppsHook
+    python3.pkgs.nose2
+    python3.pkgs.mock
+    (perl.withPackages(p: [ p.YAMLTiny ]))  # required for tests/code_layout/sipify
+    qtbase
+    xfontsel
+    xorg.xauth
+    xvfb-run
+  ];
+
+  preCheck = ''
+    export QT_PLUGIN_PATH="${qtbase}/${qtbase.qtPluginPrefix}"
+    export QT_QPA_PLATFORM_PLUGIN_PATH=${qtbase.bin}/lib/qt-${qtbase.version}/plugins/platforms
+    export QGIS_PREFIX_PATH="output"
+  '';
+
+  checkPhase = ''
+    runHook preCheck
+    xvfb-run -a -n 1 -s '-screen 0 1280x1024x24 -dpi 96' ctest --label-exclude POSTGRES --exclude-regex '^(${lib.concatStringsSep "|" disabledTests})$'
+    runHook postCheck
+  '';
+
+  # List of excluded tests:
+  # https://github.com/qgis/QGIS/blob/master/.ci/test_blocklist_qt5.txt
+  # List of flaky tests:
+  # https://github.com/qgis/QGIS/blob/master/.ci/test_flaky.txt
+  disabledTests = [
+
+];
+
   meta = with lib; {
     description = "Free and Open Source Geographic Information System";
     homepage = "https://www.qgis.org";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bb347d601be5..408c27619cdb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18987,4 +18987,8 @@ with pkgs;
   biblioteca = callPackage ../by-name/bi/biblioteca/package.nix {
     webkitgtk = webkitgtk_6_0;
   };
+
+
+  # FIXME: remove qgis-unwrapped
+  qgis-unwrapped =  libsForQt5.callPackage ../applications/gis/qgis/unwrapped.nix {withGrass = false; withServer = false; withWebKit = false;};
 }
