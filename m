From: "eryngion" <eryngion@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/26] Revert "qt5.qtwebengine: Pin to GCC 14"
Date: Mon, 13 Nov 2023 22:01:16 +0000
Message-ID: <267311.patch.ed823ab51e4c@nixpkgs.nixlore.dev>
In-Reply-To: <267311@nixpkgs.nixlore.dev>
References: <267311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267311/commits/ed823ab51e4c0ad8435cc5c4e68f26a152bcbf1f
X-GitHub-Login: eryngion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 6e27bc915b374bfdc7cabe75018f16b6c623fa91.
---
 .../libraries/qt-5/5.15/default.nix           | 40 +++++++------------
 .../libraries/qt-5/modules/qtwebengine.nix    |  9 ++---
 2 files changed, 18 insertions(+), 31 deletions(-)

diff --git a/pkgs/development/libraries/qt-5/5.15/default.nix b/pkgs/development/libraries/qt-5/5.15/default.nix
index 8759b904613a..7a9d1a8bd61f 100644
--- a/pkgs/development/libraries/qt-5/5.15/default.nix
+++ b/pkgs/development/libraries/qt-5/5.15/default.nix
@@ -10,7 +10,6 @@
   generateSplicesForMkScope,
   lib,
   stdenv,
-  gcc14Stdenv,
   fetchurl,
   fetchgit,
   fetchpatch,
@@ -254,15 +253,12 @@ let
   addPackages =
     self:
     let
-      qtModuleWithStdenv =
-        stdenv:
-        callPackage ../qtModule.nix {
-          inherit patches;
-          # Use a variant of mkDerivation that does not include wrapQtApplications
-          # to avoid cyclic dependencies between Qt modules.
-          mkDerivation = (callPackage ../mkDerivation.nix { wrapQtAppsHook = null; }) stdenv.mkDerivation;
-        };
-      qtModule = qtModuleWithStdenv stdenv;
+      qtModule = callPackage ../qtModule.nix {
+        inherit patches;
+        # Use a variant of mkDerivation that does not include wrapQtApplications
+        # to avoid cyclic dependencies between Qt modules.
+        mkDerivation = (callPackage ../mkDerivation.nix { wrapQtAppsHook = null; }) stdenv.mkDerivation;
+      };
 
       callPackage = self.newScope {
         inherit
@@ -328,22 +324,14 @@ let
       qtvirtualkeyboard = callPackage ../modules/qtvirtualkeyboard.nix { };
       qtwayland = callPackage ../modules/qtwayland.nix { };
       qtwebchannel = callPackage ../modules/qtwebchannel.nix { };
-      qtwebengine =
-        # Actually propagating stdenv change
-        let
-          # Won’t build with Clang 20, as `-Wenum-constexpr-conversion`
-          # was made a hard error.
-          # qt5webengine no longer maintained, FTBFS with GCC 15
-          stdenv' = if stdenv.cc.isClang then llvmPackages_19.stdenv else gcc14Stdenv;
-          qtModule' = qtModuleWithStdenv stdenv';
-        in
-        callPackage ../modules/qtwebengine.nix {
-          inherit (srcs.qtwebengine) version;
-          inherit (darwin) bootstrap_cmds;
-          stdenv = stdenv';
-          qtModule = qtModule';
-          python = python3;
-        };
+      qtwebengine = callPackage ../modules/qtwebengine.nix {
+        # Won’t build with Clang 20, as `-Wenum-constexpr-conversion`
+        # was made a hard error.
+        stdenv = if stdenv.cc.isClang then llvmPackages_19.stdenv else stdenv;
+        inherit (srcs.qtwebengine) version;
+        inherit (darwin) bootstrap_cmds;
+        python = python3;
+      };
       qtwebglplugin = callPackage ../modules/qtwebglplugin.nix { };
       qtwebkit = callPackage ../modules/qtwebkit.nix { };
       qtwebsockets = callPackage ../modules/qtwebsockets.nix { };
diff --git a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
index 61aac879b93f..b1f6a85b26ed 100644
--- a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
@@ -397,12 +397,11 @@ qtModule (
       # Pipewire
       pipewire
     ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      # FIXME This dependency shouldn't be needed but can't find a way
+      # around it. Chromium pulls this in while bootstrapping GN.
+      cctools.libtool
 
-    # FIXME These dependencies shouldn't be needed but can't find a way
-    # around it. Chromium pulls this in while bootstrapping GN.
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [ cctools.libtool ];
-
-    buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
       cups
 
       # `sw_vers` is used by `src/3rdparty/chromium/build/config/mac/sdk_info.py`
