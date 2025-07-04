From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] qmapshack: migrate to by-name
Date: Fri, 04 Jul 2025 15:29:53 +0000
Message-ID: <422445.patch.963a898a33ae@nixpkgs.nixlore.dev>
In-Reply-To: <422445@nixpkgs.nixlore.dev>
References: <422445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422445/commits/963a898a33aec55fd0677c2f0ab3049ea20a026c
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/gis/qmapshack/default.nix | 64 ---------------------
 pkgs/by-name/qm/qmapshack/package.nix       | 61 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 -
 3 files changed, 61 insertions(+), 66 deletions(-)
 delete mode 100644 pkgs/applications/gis/qmapshack/default.nix
 create mode 100644 pkgs/by-name/qm/qmapshack/package.nix

diff --git a/pkgs/applications/gis/qmapshack/default.nix b/pkgs/applications/gis/qmapshack/default.nix
deleted file mode 100644
index 1c6e0b27b4ff..000000000000
--- a/pkgs/applications/gis/qmapshack/default.nix
+++ /dev/null
@@ -1,64 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  wrapQtAppsHook,
-  qtscript,
-  qtwebengine,
-  gdal,
-  proj,
-  routino,
-  quazip,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "qmapshack";
-  version = "1.17.1";
-
-  src = fetchFromGitHub {
-    owner = "Maproom";
-    repo = "qmapshack";
-    rev = "V_${version}";
-    hash = "sha256-wqztKmaUxY3qd7IgPM7kV7x0BsrTMTX3DbcdM+lsarI=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    qtscript
-    qtwebengine
-    gdal
-    proj
-    routino
-    quazip
-  ];
-
-  cmakeFlags = [
-    "-DROUTINO_XML_PATH=${routino}/share/routino"
-  ];
-
-  qtWrapperArgs = [
-    "--suffix PATH : ${
-      lib.makeBinPath [
-        gdal
-        routino
-      ]
-    }"
-  ];
-
-  meta = {
-    description = "Consumer grade GIS software";
-    homepage = "https://github.com/Maproom/qmapshack";
-    changelog = "https://github.com/Maproom/qmapshack/blob/V_${version}/changelog.txt";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [
-      dotlambda
-      sikmir
-    ];
-    platforms = with lib.platforms; linux;
-  };
-}
diff --git a/pkgs/by-name/qm/qmapshack/package.nix b/pkgs/by-name/qm/qmapshack/package.nix
new file mode 100644
index 000000000000..07c89689c43c
--- /dev/null
+++ b/pkgs/by-name/qm/qmapshack/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  libsForQt5,
+  gdal,
+  proj,
+  routino,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "qmapshack";
+  version = "1.17.1";
+
+  src = fetchFromGitHub {
+    owner = "Maproom";
+    repo = "qmapshack";
+    rev = "V_${version}";
+    hash = "sha256-wqztKmaUxY3qd7IgPM7kV7x0BsrTMTX3DbcdM+lsarI=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    libsForQt5.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    libsForQt5.qtscript
+    libsForQt5.qtwebengine
+    gdal
+    proj
+    routino
+    libsForQt5.quazip
+  ];
+
+  cmakeFlags = [
+    "-DROUTINO_XML_PATH=${routino}/share/routino"
+  ];
+
+  qtWrapperArgs = [
+    "--suffix PATH : ${
+      lib.makeBinPath [
+        gdal
+        routino
+      ]
+    }"
+  ];
+
+  meta = {
+    description = "Consumer grade GIS software";
+    homepage = "https://github.com/Maproom/qmapshack";
+    changelog = "https://github.com/Maproom/qmapshack/blob/V_${version}/changelog.txt";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [
+      dotlambda
+      sikmir
+    ];
+    platforms = with lib.platforms; linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8e392aaab28b..0c8d76907813 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11721,8 +11721,6 @@ with pkgs;
 
   qgis = callPackage ../applications/gis/qgis { };
 
-  qmapshack = libsForQt5.callPackage ../applications/gis/qmapshack { };
-
   spatialite-gui = callPackage ../by-name/sp/spatialite-gui/package.nix {
     wxGTK = wxGTK32;
   };
