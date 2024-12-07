From: "Gilles Coremans" <gilles.coremans@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix kodi crosscompile
Date: Sat, 07 Dec 2024 16:20:42 +0000
Message-ID: <362865.patch.da94ac951722@nixpkgs.nixlore.dev>
In-Reply-To: <362865@nixpkgs.nixlore.dev>
References: <362865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362865/commits/da94ac951722bd2d16232098716010aa3b85dadd
X-GitHub-Login: gcoremans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Split out vendored build-time dependencies into separate packages and
derivations which are called using callPackage (jsonSchemaBuilder and
texturePacker), rather than trying to build them in preConfigure.
- This also means that the unified Kodi build/configure system for their
vendored dependencies is bypassed, for better or worse.
- Use jre_headless from buildPackages such that we get the correct
architecture for it.
---
 .../video/kodi/jsonschemabuilder.nix          | 29 ++++++++++++++
 .../applications/video/kodi/texturepacker.nix | 39 +++++++++++++++++++
 pkgs/applications/video/kodi/unwrapped.nix    | 31 ++++++++-------
 3 files changed, 86 insertions(+), 13 deletions(-)
 create mode 100644 pkgs/applications/video/kodi/jsonschemabuilder.nix
 create mode 100644 pkgs/applications/video/kodi/texturepacker.nix

diff --git a/pkgs/applications/video/kodi/jsonschemabuilder.nix b/pkgs/applications/video/kodi/jsonschemabuilder.nix
new file mode 100644
index 000000000000..cbd8ee05d84c
--- /dev/null
+++ b/pkgs/applications/video/kodi/jsonschemabuilder.nix
@@ -0,0 +1,29 @@
+{
+  stdenv, lib, fetchFromGitHub,
+  cmake, makeWrapper, which, pkg-config,
+  buildPackages
+}:
+
+stdenv.mkDerivation(finalAttrs: {
+  pname = "kodi-jsonSchemaBuilder";
+  version = "21.0";
+  kodiReleaseName = "Omega";
+
+  src = fetchFromGitHub {
+    owner = "xbmc";
+    repo  = "xbmc";
+    rev   = "${finalAttrs.version}-${finalAttrs.kodiReleaseName}";
+    hash  = "sha256-xrFWqgwTkurEwt3/+/e4SCM6Uk9nxuW62SrCFWWqZO0=";
+  };
+
+  sourceRoot = "source/tools/depends/native/JsonSchemaBuilder/src";
+
+  nativeBuildInputs = [
+    cmake makeWrapper which pkg-config
+  ];
+
+  cmakeFlags = [
+    "-DKODI_SOURCE_DIR=/build/source"
+    "-DCMAKE_MODULE_PATH=/build/source/cmake/modules/"
+  ];
+})
diff --git a/pkgs/applications/video/kodi/texturepacker.nix b/pkgs/applications/video/kodi/texturepacker.nix
new file mode 100644
index 000000000000..5d2719868891
--- /dev/null
+++ b/pkgs/applications/video/kodi/texturepacker.nix
@@ -0,0 +1,39 @@
+{
+  stdenv, lib, fetchFromGitHub,
+  cmake, makeWrapper, which, pkg-config,
+  giflib, zlib, libpng, libjpeg, lzo,
+  buildPackages
+}:
+
+stdenv.mkDerivation(finalAttrs: {
+  pname = "kodi-texturePacker";
+  version = "21.0";
+  kodiReleaseName = "Omega";
+
+  src = fetchFromGitHub {
+    owner = "xbmc";
+    repo  = "xbmc";
+    rev   = "${finalAttrs.version}-${finalAttrs.kodiReleaseName}";
+    hash  = "sha256-xrFWqgwTkurEwt3/+/e4SCM6Uk9nxuW62SrCFWWqZO0=";
+  };
+
+  sourceRoot = "source/tools/depends/native/TexturePacker/src";
+
+  nativeBuildInputs = [
+    cmake makeWrapper which pkg-config
+  ];
+
+  buildInputs = [
+    giflib zlib libpng libjpeg lzo
+  ];
+
+  # Hack to set a preprocessor directive
+  preConfigure = ''
+      sed -i "s/find_package(JPEG REQUIRED)/find_package(JPEG REQUIRED)\nadd_definitions(-DTARGET_POSIX)/" CMakeLists.txt
+    '';
+
+  cmakeFlags = [
+    "-DKODI_SOURCE_DIR=/build/source"
+    "-DCMAKE_MODULE_PATH=/build/source/cmake/modules/"
+  ];
+})
diff --git a/pkgs/applications/video/kodi/unwrapped.nix b/pkgs/applications/video/kodi/unwrapped.nix
index 374837b01b38..953aec767a02 100644
--- a/pkgs/applications/video/kodi/unwrapped.nix
+++ b/pkgs/applications/video/kodi/unwrapped.nix
@@ -19,6 +19,7 @@
 , bluez, doxygen, giflib, glib, harfbuzz, lcms2, libidn2, libpthreadstubs, libtasn1
 , libplist, p11-kit, zlib, flatbuffers, fstrcmp, rapidjson
 , lirc
+, callPackage
 , x11Support ? true, libX11, xorgproto, libXt, libXmu, libXext, libXinerama, libXrandr, libXtst, libXfixes, xdpyinfo, libXdmcp
 , dbusSupport ? true, dbus
 , joystickSupport ? true, cwiid
@@ -81,6 +82,10 @@ let
     sha512 = "sha512-P2IvnrHSYRF70LllTMI8aev43h2oe8lq6rrMYw450PEhEa7OuuCjh1Krnc/A4OqENUcidVAAX5dK1RAsZHh8Dg==";
   };
 
+  jsonSchemaBuilder = buildPackages.callPackage ./jsonschemabuilder.nix {};
+
+  texturePacker = buildPackages.callPackage ./texturepacker.nix {};
+
   kodi_platforms = lib.optional gbmSupport "gbm"
     ++ lib.optional waylandSupport "wayland"
     ++ lib.optional x11Support "x11";
@@ -163,11 +168,15 @@ in stdenv.mkDerivation (finalAttrs: {
       which
       pkg-config
       autoconf automake libtool # still needed for some components. Check if that is the case with 19.0
-      jre_headless yasm gettext python3Packages.python flatbuffers
-
-      # for TexturePacker
-      giflib zlib libpng libjpeg lzo
-    ] ++ lib.optionals waylandSupport [ wayland-protocols waylandpp.bin ];
+      buildPackages.jre_headless yasm gettext python3Packages.python flatbuffers
+    ]
+    ++ lib.optionals waylandSupport [
+      wayland-protocols waylandpp.bin
+    ]
+    ++ lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
+      # In crosscompile Kodi can't use its "internal" versions of these, so we have to build them
+      jsonSchemaBuilder texturePacker
+    ];
 
     depsBuildBuild = [
       buildPackages.stdenv.cc
@@ -202,6 +211,10 @@ in stdenv.mkDerivation (finalAttrs: {
       "-DKODI_WEBSERVER_EXTRA_WHITELIST=${builtins.storeDir}"
     ] ++ lib.optionals waylandSupport [
       "-DWAYLANDPP_SCANNER=${buildPackages.waylandpp}/bin/wayland-scanner++"
+    ] ++ lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
+      # In crosscompile Kodi can't use its "internal" versions of these, so we have to build them
+      "-DWITH_JSONSCHEMABUILDER=${jsonSchemaBuilder}/bin"
+      "-DWITH_TEXTUREPACKER=${texturePacker}/bin"
     ];
 
     # 14 tests fail but the biggest issue is that every test takes 30 seconds -
@@ -210,14 +223,6 @@ in stdenv.mkDerivation (finalAttrs: {
 
     preConfigure = ''
       cmakeFlagsArray+=("-DCORE_PLATFORM_NAME=${lib.concatStringsSep " " kodi_platforms}")
-    '' + lib.optionalString (stdenv.hostPlatform != stdenv.buildPlatform) ''
-      # Need these tools on the build system when cross compiling,
-      # hacky, but have found no other way.
-      CXX=$CXX_FOR_BUILD LD=ld make -C tools/depends/native/JsonSchemaBuilder
-      cmakeFlags+=" -DWITH_JSONSCHEMABUILDER=$PWD/tools/depends/native/JsonSchemaBuilder/bin"
-
-      CXX=$CXX_FOR_BUILD LD=ld make EXTRA_CONFIGURE= -C tools/depends/native/TexturePacker
-      cmakeFlags+=" -DWITH_TEXTUREPACKER=$PWD/tools/depends/native/TexturePacker/bin"
     '';
 
     postPatch = ''
