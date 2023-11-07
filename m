From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cutter: use python 3.10
Date: Tue, 07 Nov 2023 02:32:23 +0000
Message-ID: <263951.c1797306203@nixpkgs.nixlore.dev>
In-Reply-To: <263951@nixpkgs.nixlore.dev>
References: <263951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263951#issuecomment-1797306203
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Works for me. Though I think we should eventually use Qt6 and pyside6 for cutter. Upstream seems to support it, but personally I haven't had the time to try building it that way yet.

It looks like it works with a pyside6 bump and this patch to cutter (since rizinorg/cutter#2943 seems to have been an incomplete fix that worked by accident with shiboken2):

cutter-rz-header-fix.patch
```diff
diff --git a/src/CMakeLists.txt b/src/CMakeLists.txt
index 1a753548..918ed82d 100644
--- a/src/CMakeLists.txt
+++ b/src/CMakeLists.txt
@@ -449,7 +449,11 @@ if(CUTTER_ENABLE_PYTHON_BINDINGS)
             $<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}/cutter/${_dir}>
         )
     endforeach()
-    list(APPEND SHIBOKEN_INCLUDE_DIRS ${Rizin_INCLUDE_DIRS})
+    if(NOT CUTTER_USE_BUNDLED_RIZIN)
+        list(APPEND SHIBOKEN_INCLUDE_DIRS ${rz_core_INCLUDE_DIRS})
+    else()
+        list(APPEND SHIBOKEN_INCLUDE_DIRS ${Rizin_INCLUDE_DIRS})
+    endif()
     if (NOT WIN32)
         string(REPLACE ";" ":" SHIBOKEN_INCLUDE_DIRS "${SHIBOKEN_INCLUDE_DIRS}")
     endif()
@@ -545,10 +549,6 @@ if(CUTTER_ENABLE_PYTHON)
         endif()
 
         get_target_property(RAW_BINDINGS_INCLUDE_DIRS Cutter INCLUDE_DIRECTORIES)
-        if(NOT CUTTER_USE_BUNDLED_RIZIN)
-            get_target_property(RAW_RIZIN_INCLUDE_DIRS ${RIZIN_TARGET} INTERFACE_INCLUDE_DIRECTORIES)
-            list(APPEND RAW_BINDINGS_INCLUDE_DIRS "${RAW_RIZIN_INCLUDE_DIRS}")
-        endif()
         set(BINDINGS_INCLUDE_DIRS "")
         foreach(_dir ${RAW_BINDINGS_INCLUDE_DIRS})
             string(REGEX REPLACE "\\$<BUILD_INTERFACE:(.*)>" "\\1" _dir ${_dir})
@@ -569,7 +569,11 @@ if(CUTTER_ENABLE_PYTHON)
         else()
             list(APPEND BINDINGS_INCLUDE_DIRS ${Qt5Core_INCLUDE_DIRS} ${Qt5Widgets_INCLUDE_DIRS} ${Qt5Gui_INCLUDE_DIRS})
         endif()
-        list(APPEND BINDINGS_INCLUDE_DIRS ${Rizin_INCLUDE_DIRS})
+        if(NOT CUTTER_USE_BUNDLED_RIZIN)
+            list(APPEND BINDINGS_INCLUDE_DIRS ${rz_core_INCLUDE_DIRS})
+        else()
+            list(APPEND BINDINGS_INCLUDE_DIRS ${Rizin_INCLUDE_DIRS})
+        endif()
         list(APPEND BINDINGS_INCLUDE_DIRS "${CMAKE_CURRENT_SOURCE_DIR}")
         if (NOT WIN32)
             string(REPLACE ";" ":" BINDINGS_INCLUDE_DIRS "${BINDINGS_INCLUDE_DIRS}")
```
This patch should almost certainly be sent upstream (since I doubt we're the only ones to run into this issue), but I really am not feeling up to dealing with upstream right now... Someone else is more than welcome to send this patch with or without attribution though

Edit: Here's the diff I used to build cutter with Qt6 after the pyside6 bump (#265987) too:

cutter qt6 diff
```diff
diff --git a/pkgs/development/tools/analysis/rizin/cutter.nix b/pkgs/development/tools/analysis/rizin/cutter.nix
index f274bff6cca7..eddd3824d0bd 100644
--- a/pkgs/development/tools/analysis/rizin/cutter.nix
+++ b/pkgs/development/tools/analysis/rizin/cutter.nix
@@ -1,10 +1,10 @@
-{ fetchFromGitHub, lib, mkDerivation
+{ fetchFromGitHub, lib, stdenv
 # for passthru.plugins
 , pkgs
 # nativeBuildInputs
-, qmake, pkg-config, cmake
+, pkg-config, cmake
 # Qt
-, qtbase, qtsvg, qtwebengine, qttools
+, qtbase, qtsvg, qtwebengine, qt5compat, qttools
 # buildInputs
 , graphviz
 , rizin
@@ -12,7 +12,7 @@
 , wrapQtAppsHook
 }:
 
-let cutter = mkDerivation rec {
+let cutter = stdenv.mkDerivation rec {
   pname = "cutter";
   version = "2.3.2";
 
@@ -24,15 +24,18 @@ let cutter = mkDerivation rec {
     fetchSubmodules = true;
   };
 
-  nativeBuildInputs = [ cmake qmake pkg-config python3 wrapQtAppsHook ];
-  propagatedBuildInputs = [ python3.pkgs.pyside2 ];
-  buildInputs = [ graphviz qtbase qttools qtsvg qtwebengine rizin python3 ];
+  patches = [ ./cutter-rz-header-fix.patch ];
+
+  nativeBuildInputs = [ cmake pkg-config python3 wrapQtAppsHook ];
+  propagatedBuildInputs = [ python3.pkgs.pyside6 ];
+  buildInputs = [ graphviz qtbase qtsvg qtwebengine qt5compat qttools rizin python3 ];
 
   cmakeFlags = [
     "-DCUTTER_USE_BUNDLED_RIZIN=OFF"
     "-DCUTTER_ENABLE_PYTHON=ON"
     "-DCUTTER_ENABLE_PYTHON_BINDINGS=ON"
     "-DCUTTER_ENABLE_GRAPHVIZ=ON"
+    "-DCUTTER_QT6=ON"
   ];
 
   preBuild = ''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7944d3273207..4ea7882622eb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19933,7 +19933,7 @@ with pkgs;
 
   rizinPlugins = recurseIntoAttrs rizin.plugins;
 
-  cutter = libsForQt5.callPackage ../development/tools/analysis/rizin/cutter.nix { };
+  cutter = qt6.callPackage ../development/tools/analysis/rizin/cutter.nix { };
 
   cutterPlugins = recurseIntoAttrs cutter.plugins;
 
```
