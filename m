From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 012/100] opendungeons: drop unneeded patches
Date: Fri, 11 Dec 2026 15:51:56 +0000
Message-ID: <600860.patch.e57b634c69d0@nixpkgs.nixlore.dev>
In-Reply-To: <600860@nixpkgs.nixlore.dev>
References: <600860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600860/commits/e57b634c69d0b3277aff3c07e39bbcd2ef864200
X-GitHub-Login: daniellaing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/op/opendungeons/cmakepaths.patch | 20 -------------------
 .../op/opendungeons/fix_link_date_time.patch  | 13 ------------
 pkgs/by-name/op/opendungeons/package.nix      |  6 +++---
 3 files changed, 3 insertions(+), 36 deletions(-)
 delete mode 100644 pkgs/by-name/op/opendungeons/cmakepaths.patch
 delete mode 100644 pkgs/by-name/op/opendungeons/fix_link_date_time.patch

diff --git a/pkgs/by-name/op/opendungeons/cmakepaths.patch b/pkgs/by-name/op/opendungeons/cmakepaths.patch
deleted file mode 100644
index a3e7ba7d6c8d..000000000000
--- a/pkgs/by-name/op/opendungeons/cmakepaths.patch
+++ /dev/null
@@ -1,20 +0,0 @@
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index f8ff3c28..b57ee337 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -30,13 +30,13 @@ if(WIN32)
-     set(OD_BIN_PATH ${CMAKE_INSTALL_PREFIX})
- else()
-     # Set binary and data install locations if we want to use the installer
--    set(OD_BIN_PATH ${CMAKE_INSTALL_PREFIX}/games CACHE PATH "Absolute path to the game binary directory")
-+    set(OD_BIN_PATH ${CMAKE_INSTALL_PREFIX}/bin CACHE PATH "Absolute path to the game binary directory")
-     set(OD_DATA_PATH ${CMAKE_INSTALL_PREFIX}/share/games/${PROJECT_NAME} CACHE PATH "Absolute path to the game data directory")
-     set(OD_SHARE_PATH ${CMAKE_INSTALL_PREFIX}/share CACHE PATH "Absolute path to the shared data directory (desktop file, icons, etc.)")
-     set(OD_MAN_PATH ${OD_SHARE_PATH}/man CACHE PATH "Absolute path to the manpages directory")
-     # Set the plugins.cfg file path to a common but architecture-dependent location.
-     # Because the plugins.cfg Ogre plugins path path may vary depending on the architecture used.
--    set(OD_PLUGINS_CFG_PATH /etc/${PROJECT_NAME} CACHE PATH "Absolute path to the Ogre plugins.cfg file")
-+    set(OD_PLUGINS_CFG_PATH ${CMAKE_INSTALL_PREFIX}/etc/${PROJECT_NAME} CACHE PATH "Absolute path to the Ogre plugins.cfg file")
- endif()
- 
- if(NOT MSVC)
diff --git a/pkgs/by-name/op/opendungeons/fix_link_date_time.patch b/pkgs/by-name/op/opendungeons/fix_link_date_time.patch
deleted file mode 100644
index 884aa9901ba7..000000000000
--- a/pkgs/by-name/op/opendungeons/fix_link_date_time.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index f8ff3c2..689c463 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -538,7 +538,7 @@ endif()
- #This has to cover the versions not already known by CMake
- set(Boost_ADDITIONAL_VERSIONS 1.47 1.47.0 1.47.1 1.55.0)
- 
--set(OD_BOOST_COMPONENTS system filesystem locale program_options thread)
-+set(OD_BOOST_COMPONENTS system date_time filesystem locale program_options thread)
- 
- if(BUILD_TESTING AND OD_BUILD_TESTING)
-     set(OD_BOOST_COMPONENTS ${OD_BOOST_COMPONENTS} unit_test_framework)
diff --git a/pkgs/by-name/op/opendungeons/package.nix b/pkgs/by-name/op/opendungeons/package.nix
index bb3f4a8b2bbf..0a5c47d9c2ee 100644
--- a/pkgs/by-name/op/opendungeons/package.nix
+++ b/pkgs/by-name/op/opendungeons/package.nix
@@ -45,8 +45,6 @@ stdenv.mkDerivation {
   };
 
   patches = [
-    ./cmakepaths.patch
-    ./fix_link_date_time.patch
     # fix crashes when starting another game without quitting
     # https://github.com/paroj/OpenDungeons/pull/1
     ./fix-minimap-crashes.patch
@@ -56,7 +54,7 @@ stdenv.mkDerivation {
     ./support-macos.patch
   ];
 
-  # source/utils/StackTraceUnix.cpp:122:2: error: #error Unsupported architecture.
+  # the crash handler only supports x86, elsewhere it returns and the crash repeats forever
   postPatch =
     lib.optionalString (!stdenv.hostPlatform.isx86_64) ''
       cp source/utils/StackTrace{Stub,Unix}.cpp
@@ -89,6 +87,8 @@ stdenv.mkDerivation {
   ];
 
   cmakeFlags = [
+    (lib.cmakeFeature "OD_BIN_PATH" "${placeholder "out"}/bin")
+    (lib.cmakeFeature "OD_PLUGINS_CFG_PATH" "${placeholder "out"}/etc/opendungeons")
     (lib.cmakeBool "OD_TREAT_WARNINGS_AS_ERRORS" false)
   ];
 
