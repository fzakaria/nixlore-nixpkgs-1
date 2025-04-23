From: "Zexin Yuan" <git@yzx9.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] openimageio: move to by-name
Date: Wed, 23 Apr 2025 10:08:48 +0000
Message-ID: <401089.patch.6ca05eda861a@nixpkgs.nixlore.dev>
In-Reply-To: <401089@nixpkgs.nixlore.dev>
References: <401089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401089/commits/6ca05eda861a6dd8be77892fddb1b1fcf858b36b
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openimageio/package.nix       | 83 +++++++++++++++++++
 .../libraries/openimageio/default.nix         | 83 -------------------
 pkgs/top-level/all-packages.nix               |  3 -
 3 files changed, 83 insertions(+), 86 deletions(-)
 create mode 100644 pkgs/by-name/op/openimageio/package.nix
 delete mode 100644 pkgs/development/libraries/openimageio/default.nix

diff --git a/pkgs/by-name/op/openimageio/package.nix b/pkgs/by-name/op/openimageio/package.nix
new file mode 100644
index 000000000000..adb25d2ab3ae
--- /dev/null
+++ b/pkgs/by-name/op/openimageio/package.nix
@@ -0,0 +1,83 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  boost,
+  cmake,
+  giflib,
+  libjpeg,
+  libpng,
+  libtiff,
+  opencolorio,
+  openexr,
+  robin-map,
+  unzip,
+  fmt,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "openimageio";
+  version = "2.5.16.0";
+
+  src = fetchFromGitHub {
+    owner = "AcademySoftwareFoundation";
+    repo = "OpenImageIO";
+    rev = "v${version}";
+    hash = "sha256-hUCwlzQW5mJH5HYPbLWOcupc36nxM12CV0sakZhiGzo=";
+  };
+
+  # Workaround broken zlib version detection in CMake < 3.37.
+  postPatch = ''
+    substituteInPlace ./src/cmake/Config.cmake.in \
+      --replace " @ZLIB_VERSION@" ""
+  '';
+
+  outputs = [
+    "bin"
+    "out"
+    "dev"
+    "doc"
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    unzip
+  ];
+
+  buildInputs = [
+    boost
+    giflib
+    libjpeg
+    libpng
+    libtiff
+    opencolorio
+    openexr
+    robin-map
+  ];
+
+  propagatedBuildInputs = [
+    fmt
+  ];
+
+  cmakeFlags = [
+    "-DUSE_PYTHON=OFF"
+    "-DUSE_QT=OFF"
+    # GNUInstallDirs
+    "-DCMAKE_INSTALL_LIBDIR=lib" # needs relative path for pkg-config
+    # Do not install a copy of fmt header files
+    "-DINTERNALIZE_FMT=OFF"
+  ];
+
+  postFixup = ''
+    substituteInPlace $dev/lib/cmake/OpenImageIO/OpenImageIOTargets-*.cmake \
+      --replace "\''${_IMPORT_PREFIX}/lib/lib" "$out/lib/lib"
+  '';
+
+  meta = with lib; {
+    homepage = "https://openimageio.org";
+    description = "Library and tools for reading and writing images";
+    license = licenses.bsd3;
+    maintainers = [ ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/development/libraries/openimageio/default.nix b/pkgs/development/libraries/openimageio/default.nix
deleted file mode 100644
index adb25d2ab3ae..000000000000
--- a/pkgs/development/libraries/openimageio/default.nix
+++ /dev/null
@@ -1,83 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  boost,
-  cmake,
-  giflib,
-  libjpeg,
-  libpng,
-  libtiff,
-  opencolorio,
-  openexr,
-  robin-map,
-  unzip,
-  fmt,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "openimageio";
-  version = "2.5.16.0";
-
-  src = fetchFromGitHub {
-    owner = "AcademySoftwareFoundation";
-    repo = "OpenImageIO";
-    rev = "v${version}";
-    hash = "sha256-hUCwlzQW5mJH5HYPbLWOcupc36nxM12CV0sakZhiGzo=";
-  };
-
-  # Workaround broken zlib version detection in CMake < 3.37.
-  postPatch = ''
-    substituteInPlace ./src/cmake/Config.cmake.in \
-      --replace " @ZLIB_VERSION@" ""
-  '';
-
-  outputs = [
-    "bin"
-    "out"
-    "dev"
-    "doc"
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    unzip
-  ];
-
-  buildInputs = [
-    boost
-    giflib
-    libjpeg
-    libpng
-    libtiff
-    opencolorio
-    openexr
-    robin-map
-  ];
-
-  propagatedBuildInputs = [
-    fmt
-  ];
-
-  cmakeFlags = [
-    "-DUSE_PYTHON=OFF"
-    "-DUSE_QT=OFF"
-    # GNUInstallDirs
-    "-DCMAKE_INSTALL_LIBDIR=lib" # needs relative path for pkg-config
-    # Do not install a copy of fmt header files
-    "-DINTERNALIZE_FMT=OFF"
-  ];
-
-  postFixup = ''
-    substituteInPlace $dev/lib/cmake/OpenImageIO/OpenImageIOTargets-*.cmake \
-      --replace "\''${_IMPORT_PREFIX}/lib/lib" "$out/lib/lib"
-  '';
-
-  meta = with lib; {
-    homepage = "https://openimageio.org";
-    description = "Library and tools for reading and writing images";
-    license = licenses.bsd3;
-    maintainers = [ ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8a849090ac98..919bfa3a7f45 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15501,9 +15501,6 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) AppKit;
   };
 
-  openimageio = darwin.apple_sdk_11_0.callPackage ../development/libraries/openimageio {
-  };
-
   open-music-kontrollers = lib.recurseIntoAttrs {
     eteroj = callPackage ../applications/audio/open-music-kontrollers/eteroj.nix { };
     jit = callPackage ../applications/audio/open-music-kontrollers/jit.nix { };
