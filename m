From: "Ivan Mincik" <ivan.mincik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mapserver: migrate to by-name
Date: Fri, 02 Aug 2024 10:09:44 +0000
Message-ID: <331731.patch.6c95b7893564@nixpkgs.nixlore.dev>
In-Reply-To: <331731@nixpkgs.nixlore.dev>
References: <331731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331731/commits/6c95b7893564f3cefff6357f62dc882d56b870e8
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mapserver/package.nix         | 92 +++++++++++++++++++
 pkgs/servers/geospatial/mapserver/default.nix | 92 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 92 insertions(+), 94 deletions(-)
 create mode 100644 pkgs/by-name/ma/mapserver/package.nix
 delete mode 100644 pkgs/servers/geospatial/mapserver/default.nix

diff --git a/pkgs/by-name/ma/mapserver/package.nix b/pkgs/by-name/ma/mapserver/package.nix
new file mode 100644
index 000000000000..f91876752ded
--- /dev/null
+++ b/pkgs/by-name/ma/mapserver/package.nix
@@ -0,0 +1,92 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+
+  withPython ? true,
+
+  cairo,
+  cmake,
+  curl,
+  fcgi,
+  freetype,
+  fribidi,
+  gdal,
+  geos,
+  giflib,
+  harfbuzz,
+  libjpeg,
+  libpng,
+  librsvg,
+  libxml2,
+  pkg-config,
+  postgresql,
+  proj,
+  protobufc,
+  python3,
+  swig,
+  zlib,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "mapserver";
+  version = "8.2.1";
+
+  src = fetchFromGitHub {
+    owner = "MapServer";
+    repo = "MapServer";
+    rev = "rel-${lib.replaceStrings [ "." ] [ "-" ] version}";
+    sha256 = "sha256-kZEDC89yoQP0ma5avp6r+Hz8JMpErGlBVQkhlHO6UFw=";
+  };
+
+  nativeBuildInputs =
+    [
+      cmake
+      pkg-config
+    ]
+    ++ lib.optionals withPython [
+      swig
+      python3.pkgs.setuptools
+    ];
+
+  buildInputs = [
+    cairo
+    curl
+    fcgi
+    freetype
+    fribidi
+    gdal
+    geos
+    giflib
+    harfbuzz
+    libjpeg
+    libpng
+    librsvg
+    (libxml2.override { enableHttp = true; })
+    postgresql
+    proj
+    protobufc
+    zlib
+  ] ++ lib.optional withPython python3;
+
+  cmakeFlags = [
+    "-DWITH_KML=ON"
+    "-DWITH_SOS=ON"
+    "-DWITH_RSVG=ON"
+    "-DWITH_CURL=ON"
+    "-DWITH_CLIENT_WMS=ON"
+    "-DWITH_CLIENT_WFS=ON"
+
+    # RPATH of binary /nix/store/.../bin/... contains a forbidden reference to /build/
+    "-DCMAKE_SKIP_BUILD_RPATH=ON"
+  ] ++ lib.optional withPython "-DWITH_PYTHON=ON";
+
+  meta = with lib; {
+    description = "Platform for publishing spatial data and interactive mapping applications to the web";
+    homepage = "https://mapserver.org/";
+    changelog = "https://mapserver.org/development/changelog/";
+    license = licenses.mit;
+    maintainers = teams.geospatial.members;
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/servers/geospatial/mapserver/default.nix b/pkgs/servers/geospatial/mapserver/default.nix
deleted file mode 100644
index f91876752ded..000000000000
--- a/pkgs/servers/geospatial/mapserver/default.nix
+++ /dev/null
@@ -1,92 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-
-  withPython ? true,
-
-  cairo,
-  cmake,
-  curl,
-  fcgi,
-  freetype,
-  fribidi,
-  gdal,
-  geos,
-  giflib,
-  harfbuzz,
-  libjpeg,
-  libpng,
-  librsvg,
-  libxml2,
-  pkg-config,
-  postgresql,
-  proj,
-  protobufc,
-  python3,
-  swig,
-  zlib,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "mapserver";
-  version = "8.2.1";
-
-  src = fetchFromGitHub {
-    owner = "MapServer";
-    repo = "MapServer";
-    rev = "rel-${lib.replaceStrings [ "." ] [ "-" ] version}";
-    sha256 = "sha256-kZEDC89yoQP0ma5avp6r+Hz8JMpErGlBVQkhlHO6UFw=";
-  };
-
-  nativeBuildInputs =
-    [
-      cmake
-      pkg-config
-    ]
-    ++ lib.optionals withPython [
-      swig
-      python3.pkgs.setuptools
-    ];
-
-  buildInputs = [
-    cairo
-    curl
-    fcgi
-    freetype
-    fribidi
-    gdal
-    geos
-    giflib
-    harfbuzz
-    libjpeg
-    libpng
-    librsvg
-    (libxml2.override { enableHttp = true; })
-    postgresql
-    proj
-    protobufc
-    zlib
-  ] ++ lib.optional withPython python3;
-
-  cmakeFlags = [
-    "-DWITH_KML=ON"
-    "-DWITH_SOS=ON"
-    "-DWITH_RSVG=ON"
-    "-DWITH_CURL=ON"
-    "-DWITH_CLIENT_WMS=ON"
-    "-DWITH_CLIENT_WFS=ON"
-
-    # RPATH of binary /nix/store/.../bin/... contains a forbidden reference to /build/
-    "-DCMAKE_SKIP_BUILD_RPATH=ON"
-  ] ++ lib.optional withPython "-DWITH_PYTHON=ON";
-
-  meta = with lib; {
-    description = "Platform for publishing spatial data and interactive mapping applications to the web";
-    homepage = "https://mapserver.org/";
-    changelog = "https://mapserver.org/development/changelog/";
-    license = licenses.mit;
-    maintainers = teams.geospatial.members;
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ee98649d944a..88603797a1ab 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26319,8 +26319,6 @@ with pkgs;
 
   mapproxy = callPackage ../servers/geospatial/mapproxy { };
 
-  mapserver = callPackage ../servers/geospatial/mapserver { };
-
   martin = callPackage ../servers/geospatial/martin {
     inherit (darwin.apple_sdk.frameworks) Security SystemConfiguration;
   };
