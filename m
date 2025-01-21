From: "Tobias Mayer" <tobim@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] valhalla: 3.4.0 -> 3.5.1
Date: Tue, 21 Jan 2025 07:42:08 +0000
Message-ID: <375449.patch.afc3d4a3d324@nixpkgs.nixlore.dev>
In-Reply-To: <375449@nixpkgs.nixlore.dev>
References: <375449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375449/commits/afc3d4a3d324b223a4a327d7107fb214aafec954
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Gaétan Lepage <33058747+GaetanLepage@users.noreply.github.com>
---
 .../libraries/valhalla/default.nix            | 59 ++++++++-----------
 1 file changed, 23 insertions(+), 36 deletions(-)

diff --git a/pkgs/development/libraries/valhalla/default.nix b/pkgs/development/libraries/valhalla/default.nix
index 387362906e2e..ec9360729fcd 100644
--- a/pkgs/development/libraries/valhalla/default.nix
+++ b/pkgs/development/libraries/valhalla/default.nix
@@ -2,17 +2,20 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   cmake,
   pkg-config,
   boost,
   curl,
+  cxxopts,
+  gdal,
   geos,
   libspatialite,
   luajit,
+  lz4,
   prime-server,
   protobuf,
   python3,
+  rapidjson,
   sqlite,
   zeromq,
   zlib,
@@ -21,35 +24,21 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "valhalla";
-  version = "3.4.0";
+  version = "3.5.1";
 
   src = fetchFromGitHub {
     owner = "valhalla";
     repo = "valhalla";
-    rev = finalAttrs.version;
-    hash = "sha256-1X9vsWsgnzmXn7bCMhN2PNwtfV0RRdzRFZIrQN2PLfA=";
+    tag = finalAttrs.version;
+    hash = "sha256-v/EwoJA1j8PuF9jOsmxQL6i+MT0rXbyLUE4HvBHUWDo=";
     fetchSubmodules = true;
   };
 
-  patches = [
-    # Fix build
-    (fetchpatch {
-      url = "https://github.com/valhalla/valhalla/commit/e4845b68e8ef8de9eabb359b23bf34c879e21f2b.patch";
-      hash = "sha256-xCufmXHGj1JxaMwm64JT9FPY+o0+x4glfJSYLdvHI8U=";
-    })
-
-    # Fix gcc-13 build:
-    #   https://github.com/valhalla/valhalla/pull/4154
-    (fetchpatch {
-      name = "gcc-13.patch";
-      url = "https://github.com/valhalla/valhalla/commit/ed93f30272377cc6803533a1bb94fe81d14af81c.patch";
-      hash = "sha256-w4pnOqk/Jj3unVuesE64QSecrUIVSqwK69t9xNVc4GA=";
-    })
-  ];
-
   postPatch = ''
     substituteInPlace src/bindings/python/CMakeLists.txt \
-      --replace "\''${Python_SITEARCH}" "${placeholder "out"}/${python3.sitePackages}"
+      --replace-fail "\''${Python_SITEARCH}" "${placeholder "out"}/${python3.sitePackages}"
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "rapidjson_include_dir rapidjson" "rapidjson_include_dir RapidJSON"
   '';
 
   nativeBuildInputs = [
@@ -58,35 +47,33 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   cmakeFlags = [
-    "-DENABLE_TESTS=OFF"
-    "-DENABLE_BENCHMARKS=OFF"
-  ];
-
-  env.NIX_CFLAGS_COMPILE = toString [
-    # Needed for date submodule with GCC 12 https://github.com/HowardHinnant/date/issues/750
-    "-Wno-error=stringop-overflow"
+    (lib.cmakeBool "BUILD_SHARED_LIBS" true)
+    (lib.cmakeBool "ENABLE_TESTS" false)
+    (lib.cmakeBool "ENABLE_SINGLE_FILES_WERROR" false)
+    (lib.cmakeBool "PREFER_EXTERNAL_DEPS" true)
   ];
 
   buildInputs = [
     boost
+    cxxopts
+    lz4
+    (python3.withPackages (ps: [ ps.pybind11 ]))
+    rapidjson
+    zeromq
+  ];
+
+  propagatedBuildInputs = [
     curl
+    gdal
     geos
     libspatialite
     luajit
     prime-server
     protobuf
-    python3
     sqlite
-    zeromq
     zlib
   ];
 
-  postFixup = ''
-    substituteInPlace "$out"/lib/pkgconfig/libvalhalla.pc \
-      --replace '=''${prefix}//' '=/' \
-      --replace '=''${exec_prefix}//' '=/'
-  '';
-
   passthru.tests = {
     pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
   };
