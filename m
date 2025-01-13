From: "Ivan Mincik" <ivan.mincik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] spatialite-gui: move to pkgs/by-name
Date: Mon, 13 Jan 2025 11:59:09 +0000
Message-ID: <373423.patch.3264ea8b39e8@nixpkgs.nixlore.dev>
In-Reply-To: <373423@nixpkgs.nixlore.dev>
References: <373423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373423/commits/3264ea8b39e869c7202044a6d755552cdb7438d6
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gis/spatialite-gui/default.nix            | 86 -------------------
 pkgs/by-name/sp/spatialite-gui/package.nix    | 86 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 87 insertions(+), 87 deletions(-)
 delete mode 100644 pkgs/applications/gis/spatialite-gui/default.nix
 create mode 100644 pkgs/by-name/sp/spatialite-gui/package.nix

diff --git a/pkgs/applications/gis/spatialite-gui/default.nix b/pkgs/applications/gis/spatialite-gui/default.nix
deleted file mode 100644
index c5257c9669a1..000000000000
--- a/pkgs/applications/gis/spatialite-gui/default.nix
+++ /dev/null
@@ -1,86 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pkg-config,
-  desktopToDarwinBundle,
-  curl,
-  freexl,
-  geos,
-  librasterlite2,
-  librttopo,
-  libspatialite,
-  libwebp,
-  libxlsxwriter,
-  libxml2,
-  lz4,
-  minizip,
-  openjpeg,
-  postgresql,
-  proj,
-  sqlite,
-  virtualpg,
-  wxGTK,
-  xz,
-  zstd,
-  Carbon,
-  Cocoa,
-  IOKit,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "spatialite-gui";
-  version = "2.1.0-beta1";
-
-  src = fetchurl {
-    url = "https://www.gaia-gis.it/gaia-sins/spatialite-gui-sources/spatialite_gui-${version}.tar.gz";
-    hash = "sha256-ukjZbfGM68P/I/aXlyB64VgszmL0WWtpuuMAyjwj2zM=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-  ] ++ lib.optional stdenv.hostPlatform.isDarwin desktopToDarwinBundle;
-
-  buildInputs =
-    [
-      curl
-      freexl
-      geos
-      librasterlite2
-      librttopo
-      libspatialite
-      libwebp
-      libxlsxwriter
-      libxml2
-      lz4
-      minizip
-      openjpeg
-      postgresql
-      proj
-      sqlite
-      virtualpg
-      wxGTK
-      xz
-      zstd
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      Carbon
-      Cocoa
-      IOKit
-    ];
-
-  enableParallelBuilding = true;
-
-  postFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    rm -fr $out/share
-  '';
-
-  meta = with lib; {
-    description = "Graphical user interface for SpatiaLite";
-    homepage = "https://www.gaia-gis.it/fossil/spatialite_gui";
-    license = licenses.gpl3Plus;
-    platforms = platforms.unix;
-    maintainers = teams.geospatial.members;
-    mainProgram = "spatialite_gui";
-  };
-}
diff --git a/pkgs/by-name/sp/spatialite-gui/package.nix b/pkgs/by-name/sp/spatialite-gui/package.nix
new file mode 100644
index 000000000000..c5257c9669a1
--- /dev/null
+++ b/pkgs/by-name/sp/spatialite-gui/package.nix
@@ -0,0 +1,86 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  pkg-config,
+  desktopToDarwinBundle,
+  curl,
+  freexl,
+  geos,
+  librasterlite2,
+  librttopo,
+  libspatialite,
+  libwebp,
+  libxlsxwriter,
+  libxml2,
+  lz4,
+  minizip,
+  openjpeg,
+  postgresql,
+  proj,
+  sqlite,
+  virtualpg,
+  wxGTK,
+  xz,
+  zstd,
+  Carbon,
+  Cocoa,
+  IOKit,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "spatialite-gui";
+  version = "2.1.0-beta1";
+
+  src = fetchurl {
+    url = "https://www.gaia-gis.it/gaia-sins/spatialite-gui-sources/spatialite_gui-${version}.tar.gz";
+    hash = "sha256-ukjZbfGM68P/I/aXlyB64VgszmL0WWtpuuMAyjwj2zM=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+  ] ++ lib.optional stdenv.hostPlatform.isDarwin desktopToDarwinBundle;
+
+  buildInputs =
+    [
+      curl
+      freexl
+      geos
+      librasterlite2
+      librttopo
+      libspatialite
+      libwebp
+      libxlsxwriter
+      libxml2
+      lz4
+      minizip
+      openjpeg
+      postgresql
+      proj
+      sqlite
+      virtualpg
+      wxGTK
+      xz
+      zstd
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      Carbon
+      Cocoa
+      IOKit
+    ];
+
+  enableParallelBuilding = true;
+
+  postFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    rm -fr $out/share
+  '';
+
+  meta = with lib; {
+    description = "Graphical user interface for SpatiaLite";
+    homepage = "https://www.gaia-gis.it/fossil/spatialite_gui";
+    license = licenses.gpl3Plus;
+    platforms = platforms.unix;
+    maintainers = teams.geospatial.members;
+    mainProgram = "spatialite_gui";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 15465e23280c..b718d8ebe689 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12877,7 +12877,7 @@ with pkgs;
 
   qmapshack = libsForQt5.callPackage ../applications/gis/qmapshack { };
 
-  spatialite-gui = callPackage ../applications/gis/spatialite-gui {
+  spatialite-gui = callPackage ../by-name/sp/spatialite-gui/package.nix {
     inherit (darwin.apple_sdk.frameworks) Carbon Cocoa IOKit;
     wxGTK = wxGTK32;
   };
