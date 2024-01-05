From: "Nicolas Benes" <nbenes.gh@xandea.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] box2d: 2.3.1 -> 2.4.1
Date: Fri, 05 Jan 2024 06:22:40 +0000
Message-ID: <278856.patch.948199a97c52@nixpkgs.nixlore.dev>
In-Reply-To: <278856@nixpkgs.nixlore.dev>
References: <278856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278856/commits/948199a97c52c8954643fe78bd0545e2c430f853
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* https://github.com/erincatto/box2d/releases/tag/v2.4.0
* https://github.com/erincatto/box2d/releases/tag/v2.4.1
---
 pkgs/development/libraries/box2d/default.nix | 95 ++++++++++++++++----
 pkgs/top-level/all-packages.nix              |  4 +-
 2 files changed, 82 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/libraries/box2d/default.nix b/pkgs/development/libraries/box2d/default.nix
index 84e2dbc05644..7f6d2aa81aa9 100644
--- a/pkgs/development/libraries/box2d/default.nix
+++ b/pkgs/development/libraries/box2d/default.nix
@@ -1,30 +1,93 @@
-{ lib, stdenv, fetchFromGitHub, cmake, libGLU, libGL, freeglut, libX11, xorgproto
-, libXi, pkg-config }:
+{ lib
+, stdenv
+, fetchFromGitHub
+, fetchpatch
+, cmake
+, libGLU
+, libGL
+, freeglut
+, libX11
+, xorgproto
+, libXi
+, pkg-config
+, libXrandr
+, libXinerama
+, libXcursor
+, Carbon
+, Cocoa
+, IOKit
+}:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "box2d";
-  version = "2.3.1";
+  version = "2.4.1";
 
   src = fetchFromGitHub {
     owner = "erincatto";
     repo = "box2d";
-    rev = "v${version}";
-    sha256 = "sha256-Z2J17YMzQNZqABIa5eyJDT7BWfXveymzs+DWsrklPIs=";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-cL8L+WSTcswj+Bwy8kSOwuEqLyWEM6xa/j/94aBiSck=";
   };
 
-  nativeBuildInputs = [ cmake pkg-config ];
-  buildInputs = [ libGLU libGL freeglut libX11 xorgproto libXi ];
+  patches = [
+    # for outdated doctest.h
+    (fetchpatch {
+      url = "https://github.com/erincatto/box2d/commit/cd2c28dba83e4f359d08aeb7b70afd9e35e39eda.patch";
+      name = "update-doctest-version.patch";
+      hash = "sha256-IoXl6xUGi1YU7u1f/HWvrurb/ADCAxoR7WyiGjifYDE=";
+    })
+
+    # for outdated doctest.h, see https://github.com/erincatto/box2d/issues/677
+    (fetchpatch {
+      url = "https://github.com/erincatto/box2d/commit/e76cf2d82792fbf915e42ae253f8a2ae252adbdf.patch";
+      name = "update-doctest.patch";
+      hash = "sha256-fBHM767bE02371FcJ+GXQyKcvbVYvcSh2jrC2WasBcE=";
+    })
+
+    # for outdated doctest.h, see https://github.com/erincatto/box2d/issues/732
+    (fetchpatch {
+      url = "https://github.com/erincatto/box2d/commit/87c98c6d39845e90439a192e8bc31befb56889d7.patch";
+      name = "miscellaneous-fixes.patch";
+      hash = "sha256-Smve1wK6t79WKi8ZcgDmkKrQ5A9u6/eZqlSlRe/4Aws=";
+      includes = [ "unit-test/doctest.h" ];
+    })
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    libGLU
+    libGL
+    freeglut
+    libX11
+    xorgproto
+    libXi
+    libXrandr
+    libXinerama
+    libXcursor
+  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    Carbon
+    Cocoa
+    IOKit
+  ];
 
   cmakeFlags = [
-    "-DBOX2D_INSTALL=ON"
-    "-DBOX2D_BUILD_SHARED=ON"
-    "-DBOX2D_BUILD_EXAMPLES=OFF"
+    "-DBUILD_SHARED_LIBS=ON"
+    "-DBOX2D_BUILD_TESTBED=OFF"
+    (lib.cmakeBool "BOX2D_BUILD_UNIT_TESTS" finalAttrs.finalPackage.doCheck)
   ];
 
-  prePatch = ''
-    cd Box2D
-    substituteInPlace Box2D/Common/b2Settings.h \
-      --replace 'b2_maxPolygonVertices	8' 'b2_maxPolygonVertices	15'
+  doCheck = true;
+
+  checkPhase = ''
+    runHook preCheck
+
+    bin/unit_test
+
+    runHook postCheck
   '';
 
   meta = with lib; {
@@ -34,4 +97,4 @@ stdenv.mkDerivation rec {
     platforms = platforms.unix;
     license = licenses.zlib;
   };
-}
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ec9b96b86674..e31170547b5c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20583,7 +20583,9 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) CoreServices Security;
   };
 
-  box2d = callPackage ../development/libraries/box2d { };
+  box2d = callPackage ../development/libraries/box2d {
+    inherit (pkgs.darwin.apple_sdk.frameworks) Carbon Cocoa IOKit;
+  };
 
   boxfort = callPackage ../development/libraries/boxfort { };
 
