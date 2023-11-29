From: "schnusch" <schnusch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] loot: 0.22.4 -> 0.23.0
Date: Wed, 29 Nov 2023 20:43:59 +0000
Message-ID: <271028.patch.c7c9a60e5e92@nixpkgs.nixlore.dev>
In-Reply-To: <271028@nixpkgs.nixlore.dev>
References: <271028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271028/commits/c7c9a60e5e9214b321864285ac286c1bc137cf2b
X-GitHub-Login: schnusch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

minizip-ng: 4.0.5 -> 4.0.7
testing-plugins: 1.4.1 -> 1.6.2
ValveVDFFile: c8adfc29e62cc980b595e965bedfb239087647ff -> 1a132f3b0b3cf501bdec03a99cdf009d99fc951c
---
 .../lo/loot/do-not-copy-test-resources.patch  | 22 ++++++-----
 pkgs/by-name/lo/loot/package.nix              | 37 +++++++------------
 2 files changed, 25 insertions(+), 34 deletions(-)

diff --git a/pkgs/by-name/lo/loot/do-not-copy-test-resources.patch b/pkgs/by-name/lo/loot/do-not-copy-test-resources.patch
index 701626264b4a..b0b66a261bc2 100644
--- a/pkgs/by-name/lo/loot/do-not-copy-test-resources.patch
+++ b/pkgs/by-name/lo/loot/do-not-copy-test-resources.patch
@@ -1,8 +1,8 @@
 diff --git a/cmake/tests.cmake b/cmake/tests.cmake
-index 8cecebd4..fced2cc5 100644
+index 4ab27eb9..a4c4650c 100644
 --- a/cmake/tests.cmake
 +++ b/cmake/tests.cmake
-@@ -219,37 +219,6 @@ if(CMAKE_SYSTEM_NAME STREQUAL "Windows")
+@@ -220,39 +220,6 @@ if(CMAKE_SYSTEM_NAME STREQUAL "Windows")
              COMMAND ${QT_DIR}/bin/windeployqt $<TARGET_FILE:loot_gui_tests>
              COMMENT "Running windeployqt...")
      endif()
@@ -14,22 +14,24 @@ index 8cecebd4..fced2cc5 100644
 -        libicui18n.so.73.2
 -        libicuuc.so.73
 -        libicuuc.so.73.2
+-        libQt6Concurrent.so.6
+-        libQt6Concurrent.so.6.7.2
 -        libQt6Core.so.6
--        libQt6Core.so.6.7.0
+-        libQt6Core.so.6.7.2
 -        libQt6DBus.so.6
--        libQt6DBus.so.6.7.0
+-        libQt6DBus.so.6.7.2
 -        libQt6Gui.so.6
--        libQt6Gui.so.6.7.0
+-        libQt6Gui.so.6.7.2
 -        libQt6Network.so.6
--        libQt6Network.so.6.7.0
+-        libQt6Network.so.6.7.2
 -        libQt6Test.so.6
--        libQt6Test.so.6.7.0
+-        libQt6Test.so.6.7.2
 -        libQt6Widgets.so.6
--        libQt6Widgets.so.6.7.0
+-        libQt6Widgets.so.6.7.2
 -        libQt6XcbQpa.so.6
--        libQt6XcbQpa.so.6.7.0
+-        libQt6XcbQpa.so.6.7.2
 -        libQt6OpenGL.so.6
--        libQt6OpenGL.so.6.7.0)
+-        libQt6OpenGL.so.6.7.2)
 -
 -    foreach(TEST_RESOURCE ${LOOT_QT_TEST_RESOURCES})
 -        add_custom_command(TARGET loot_gui_tests POST_BUILD
diff --git a/pkgs/by-name/lo/loot/package.nix b/pkgs/by-name/lo/loot/package.nix
index 4c8ea2802428..05b39e6cd4a7 100644
--- a/pkgs/by-name/lo/loot/package.nix
+++ b/pkgs/by-name/lo/loot/package.nix
@@ -1,7 +1,7 @@
 { lib
 , stdenv
 , fetchFromGitHub
-, fetchurl
+, callPackage
 , boost
 , cmake
 , git
@@ -29,8 +29,8 @@ let
   minizip-ng = fetchFromGitHub {
     owner = "zlib-ng";
     repo = "minizip-ng";
-    rev = "4.0.5";
-    hash = "sha256-f37IcSeMXS1Yp6Q6vxYCRjStdCSMVLJGR7ZPr4gm/VE=";
+    rev = "4.0.7";
+    hash = "sha256-scoEqymRMBTZZVr1fxtKOyBj4VLCgI8jQpanUKrJhiQ=";
   };
 
   # TODO use pkgs.spdlog
@@ -41,31 +41,26 @@ let
     hash = "sha256-F7khXbMilbh5b+eKnzcB0fPPWQqUHqAYPWJb83OnUKQ=";
   };
 
-  testing-plugins = fetchFromGitHub {
-    owner = "Ortham";
-    repo = "testing-plugins";
-    rev = "1.4.1";
-    hash = "sha256-R36jKArrslbGKOSnDyIeckSEgF1hIQmBloSH+Z8ZS9k=";
-  };
-
-  # ExternalProject tries to re-download tarballs if their hashes do not match.
+  testing-plugins = callPackage ../../li/libloot/testing-plugins.nix { };
 
-  ValveFileVDF = fetchurl {
-    url = "https://github.com/TinyTinni/ValveFileVDF/archive/c8adfc29e62cc980b595e965bedfb239087647ff.tar.gz";
-    hash = "sha256-SKB4/x42DZwiF8m9LrdmkooCNLc7sr1FjQTGRkRmlVA=";
+  ValveFileVDF = fetchFromGitHub {
+    owner = "TinyTinni";
+    repo = "ValveFileVDF";
+    rev = "1a132f3b0b3cf501bdec03a99cdf009d99fc951c";
+    hash = "sha256-H5mbqLO1fJ0oa8d1Vl0KqcHgVyqwPR/kWCSrlSrKxSE=";
   };
 
 in
 
 stdenv.mkDerivation rec {
   pname = "loot";
-  version = "0.22.4";
+  version = "0.23.0";
 
   src = fetchFromGitHub {
     owner = "loot";
     repo = pname;
     rev = version;
-    hash = "sha256-qtbqYLxpjXYBs5xx0th5fUbrCixztO0ZhhP5u59GEkg=";
+    hash = "sha256-/jyAKslJBShwHhREEAi6YVty+Rfq6TO19U5gN9V2ljA=";
     # CMakeLists.txt gets the version string from HEAD
     leaveDotGit = true;
   };
@@ -75,16 +70,9 @@ stdenv.mkDerivation rec {
     ./do-not-copy-test-resources.patch
   ];
 
-  # prefetch remaining ExternalProjects
   postPatch = ''
     substituteInPlace src/gui/qt/helpers.cpp --replace-fail /usr/bin/xdg-open ${xdg-utils}/bin/xdg-open
-
-    mkdir -p build/external/src
-  '' + lib.concatMapStrings (tarball: ''
-    ln -s ${tarball} build/external/src/${baseNameOf tarball.url}
-  '') [
-    ValveFileVDF
-  ];
+  '';
 
   nativeBuildInputs = [
     cmake
@@ -112,6 +100,7 @@ stdenv.mkDerivation rec {
     "-DFETCHCONTENT_SOURCE_DIR_MINIZIP=${minizip-ng}"
     "-DFETCHCONTENT_SOURCE_DIR_SPDLOG=${spdlog}"
     # testing-plugins must be writable so we copy it and add it to cmakeFlags in preConfigure
+    "-DFETCHCONTENT_SOURCE_DIR_VALVEFILEVDF=${ValveFileVDF}"
   ];
 
   preConfigure = ''
