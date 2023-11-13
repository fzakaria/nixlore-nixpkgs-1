From: "eryngion" <eryngion@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/26] qt5.qttools: fix detection of lrelease and other tools in cross builds with qttools as a buildInput
Date: Mon, 13 Nov 2023 22:01:28 +0000
Message-ID: <267311.patch.e5549185d139@nixpkgs.nixlore.dev>
In-Reply-To: <267311@nixpkgs.nixlore.dev>
References: <267311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267311/commits/e5549185d13937b8cda4b973d87c2f689ac31e2f
X-GitHub-Login: eryngion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And don't propagate qtbase to avoid pulling in a second qtbase.dev in
cross builds.
---
 .../libraries/qt-5/5.15/default.nix           |   5 +-
 .../qt-5/5.15/qttools-cross-build.patch       | 139 ++++++++++++++++++
 .../qt-5/hooks/qttools-setup-hook.sh          |  16 +-
 .../libraries/qt-5/modules/qttools.nix        |  12 +-
 4 files changed, 167 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/development/libraries/qt-5/5.15/qttools-cross-build.patch

diff --git a/pkgs/development/libraries/qt-5/5.15/default.nix b/pkgs/development/libraries/qt-5/5.15/default.nix
index c96c1477350a..b0a727cd7007 100644
--- a/pkgs/development/libraries/qt-5/5.15/default.nix
+++ b/pkgs/development/libraries/qt-5/5.15/default.nix
@@ -250,7 +250,10 @@ let
       ./qtwebkit-darwin-no-readline.patch
       ./qtwebkit-darwin-no-qos-classes.patch
     ];
-    qttools = [ ./qttools.patch ];
+    qttools = [
+      ./qttools.patch
+      ./qttools-cross-build.patch
+    ];
   };
 
   addPackages =
diff --git a/pkgs/development/libraries/qt-5/5.15/qttools-cross-build.patch b/pkgs/development/libraries/qt-5/5.15/qttools-cross-build.patch
new file mode 100644
index 000000000000..e97105d0c2cf
--- /dev/null
+++ b/pkgs/development/libraries/qt-5/5.15/qttools-cross-build.patch
@@ -0,0 +1,139 @@
+diff --git a/src/assistant/help/Qt5HelpConfigExtras.cmake.in b/src/assistant/help/Qt5HelpConfigExtras.cmake.in
+index 1f7544b62..bd18710f9 100644
+--- a/src/assistant/help/Qt5HelpConfigExtras.cmake.in
++++ b/src/assistant/help/Qt5HelpConfigExtras.cmake.in
+@@ -2,30 +2,20 @@
+ if (NOT TARGET Qt5::qcollectiongenerator)
+     add_executable(Qt5::qcollectiongenerator IMPORTED)
+ 
+-!!IF isEmpty(CMAKE_BIN_DIR_IS_ABSOLUTE)
+-    set(imported_location \"${_qt5Help_install_prefix}/$${CMAKE_BIN_DIR}qcollectiongenerator$$CMAKE_BIN_SUFFIX\")
+-!!ELSE
+-    set(imported_location \"$${CMAKE_BIN_DIR}qcollectiongenerator$$CMAKE_BIN_SUFFIX\")
+-!!ENDIF
+-    _qt5_Help_check_file_exists(${imported_location})
++    find_program(qcollectiongenerator_imported_location \"qcollectiongenerator$$CMAKE_BIN_SUFFIX\" PATHS ENV PATH NO_DEFAULT_PATH)
+ 
+     set_target_properties(Qt5::qcollectiongenerator PROPERTIES
+-        IMPORTED_LOCATION ${imported_location}
++        IMPORTED_LOCATION ${qcollectiongenerator_imported_location}
+     )
+ endif()
+ 
+ if (NOT TARGET Qt5::qhelpgenerator)
+     add_executable(Qt5::qhelpgenerator IMPORTED)
+ 
+-!!IF isEmpty(CMAKE_BIN_DIR_IS_ABSOLUTE)
+-    set(imported_location \"${_qt5Help_install_prefix}/$${CMAKE_BIN_DIR}qhelpgenerator$$CMAKE_BIN_SUFFIX\")
+-!!ELSE
+-    set(imported_location \"$${CMAKE_BIN_DIR}qhelpgenerator$$CMAKE_BIN_SUFFIX\")
+-!!ENDIF
+-    _qt5_Help_check_file_exists(${imported_location})
++    find_program(qhelpgenerator_imported_location \"qhelpgenerator$$CMAKE_BIN_SUFFIX\" PATHS ENV PATH NO_DEFAULT_PATH)
+ 
+     set_target_properties(Qt5::qhelpgenerator PROPERTIES
+-        IMPORTED_LOCATION ${imported_location}
++        IMPORTED_LOCATION ${qhelpgenerator_imported_location}
+     )
+ endif()
+ 
+diff --git a/src/linguist/Qt5LinguistToolsConfig.cmake.in b/src/linguist/Qt5LinguistToolsConfig.cmake.in
+index 2e99bc762..36af1a596 100644
+--- a/src/linguist/Qt5LinguistToolsConfig.cmake.in
++++ b/src/linguist/Qt5LinguistToolsConfig.cmake.in
+@@ -44,45 +44,30 @@ endmacro()
+ if (NOT TARGET Qt5::lrelease)
+     add_executable(Qt5::lrelease IMPORTED)
+ 
+-!!IF isEmpty(CMAKE_BIN_DIR_IS_ABSOLUTE)
+-    set(imported_location \"${_qt5_linguisttools_install_prefix}/$${CMAKE_BIN_DIR}lrelease$$CMAKE_BIN_SUFFIX\")
+-!!ELSE
+-    set(imported_location \"$${CMAKE_BIN_DIR}lrelease$$CMAKE_BIN_SUFFIX\")
+-!!ENDIF
+-    _qt5_LinguistTools_check_file_exists(${imported_location})
++    find_program(lrelease_imported_location \"lrelease$$CMAKE_BIN_SUFFIX\" PATHS ENV PATH NO_DEFAULT_PATH)
+ 
+     set_target_properties(Qt5::lrelease PROPERTIES
+-        IMPORTED_LOCATION ${imported_location}
++        IMPORTED_LOCATION ${lrelease_imported_location}
+     )
+ endif()
+ 
+ if (NOT TARGET Qt5::lupdate)
+     add_executable(Qt5::lupdate IMPORTED)
+ 
+-!!IF isEmpty(CMAKE_BIN_DIR_IS_ABSOLUTE)
+-    set(imported_location \"${_qt5_linguisttools_install_prefix}/$${CMAKE_BIN_DIR}lupdate$$CMAKE_BIN_SUFFIX\")
+-!!ELSE
+-    set(imported_location \"$${CMAKE_BIN_DIR}lupdate$$CMAKE_BIN_SUFFIX\")
+-!!ENDIF
+-    _qt5_LinguistTools_check_file_exists(${imported_location})
++    find_program(lupdate_imported_location \"lupdate$$CMAKE_BIN_SUFFIX\" PATHS ENV PATH NO_DEFAULT_PATH)
+ 
+     set_target_properties(Qt5::lupdate PROPERTIES
+-        IMPORTED_LOCATION ${imported_location}
++        IMPORTED_LOCATION ${lupdate_imported_location}
+     )
+ endif()
+ 
+ if (NOT TARGET Qt5::lconvert)
+     add_executable(Qt5::lconvert IMPORTED)
+ 
+-!!IF isEmpty(CMAKE_BIN_DIR_IS_ABSOLUTE)
+-    set(imported_location \"${_qt5_linguisttools_install_prefix}/$${CMAKE_BIN_DIR}lconvert$$CMAKE_BIN_SUFFIX\")
+-!!ELSE
+-    set(imported_location \"$${CMAKE_BIN_DIR}lconvert$$CMAKE_BIN_SUFFIX\")
+-!!ENDIF
+-    _qt5_LinguistTools_check_file_exists(${imported_location})
++    find_program(lconvert_imported_location \"lconvert$$CMAKE_BIN_SUFFIX\" PATHS ENV PATH NO_DEFAULT_PATH)
+ 
+     set_target_properties(Qt5::lconvert PROPERTIES
+-        IMPORTED_LOCATION ${imported_location}
++        IMPORTED_LOCATION ${lconvert_imported_location}
+     )
+ endif()
+ 
+diff --git a/src/qdoc/Qt5DocToolsConfig.cmake.in b/src/qdoc/Qt5DocToolsConfig.cmake.in
+index 2a252bb31..6b2555c4d 100644
+--- a/src/qdoc/Qt5DocToolsConfig.cmake.in
++++ b/src/qdoc/Qt5DocToolsConfig.cmake.in
+@@ -43,15 +43,10 @@ endmacro()
+ if (NOT TARGET Qt5::qdoc)
+     add_executable(Qt5::qdoc IMPORTED)
+ 
+-!!IF isEmpty(CMAKE_BIN_DIR_IS_ABSOLUTE)
+-    set(imported_location \"${_qt5_qdoctools_install_prefix}/$${CMAKE_BIN_DIR}qdoc$$CMAKE_BIN_SUFFIX\")
+-!!ELSE
+-    set(imported_location \"$${CMAKE_BIN_DIR}qdoc$$CMAKE_BIN_SUFFIX\")
+-!!ENDIF
+-    _qt5_DocTools_check_file_exists(${imported_location})
++    find_program(qdoc_imported_location \"qdoc$$CMAKE_BIN_SUFFIX\" PATHS ENV PATH NO_DEFAULT_PATH)
+ 
+     set_target_properties(Qt5::qdoc PROPERTIES
+-        IMPORTED_LOCATION ${imported_location}
++        IMPORTED_LOCATION ${qdoc_imported_location}
+     )
+ endif()
+ 
+diff --git a/src/qtattributionsscanner/Qt5AttributionsScannerTools.cmake.in b/src/qtattributionsscanner/Qt5AttributionsScannerTools.cmake.in
+index e99540bfa..85171c76b 100644
+--- a/src/qtattributionsscanner/Qt5AttributionsScannerTools.cmake.in
++++ b/src/qtattributionsscanner/Qt5AttributionsScannerTools.cmake.in
+@@ -43,15 +43,10 @@ endmacro()
+ if (NOT TARGET Qt5::qtattributionsscanner)
+     add_executable(Qt5::qtattributionsscanner IMPORTED)
+ 
+-!!IF isEmpty(CMAKE_BIN_DIR_IS_ABSOLUTE)
+-    set(imported_location \"${_qt5_qattributionsscannertools_install_prefix}/$${CMAKE_BIN_DIR}qtattributionsscanner$$CMAKE_BIN_SUFFIX\")
+-!!ELSE
+-    set(imported_location \"$${CMAKE_BIN_DIR}qtattributionsscanner$$CMAKE_BIN_SUFFIX\")
+-!!ENDIF
+-    _qt5_AttributionsScannerTools_check_file_exists(${imported_location})
++    find_program(qtattributionsscanner_imported_location \"qtattributionsscanner$$CMAKE_BIN_SUFFIX\" PATHS ENV PATH NO_DEFAULT_PATH)
+ 
+     set_target_properties(Qt5::qtattributionsscanner PROPERTIES
+-        IMPORTED_LOCATION ${imported_location}
++        IMPORTED_LOCATION ${qtattributionsscanner_imported_location}
+     )
+ endif()
+ 
diff --git a/pkgs/development/libraries/qt-5/hooks/qttools-setup-hook.sh b/pkgs/development/libraries/qt-5/hooks/qttools-setup-hook.sh
index 099c0879ed39..0602f8dee6ce 100644
--- a/pkgs/development/libraries/qt-5/hooks/qttools-setup-hook.sh
+++ b/pkgs/development/libraries/qt-5/hooks/qttools-setup-hook.sh
@@ -1 +1,15 @@
-appendToVar qmakeFlags "QMAKE_LRELEASE=@dev@/bin/lrelease"
+# Nowadays lrelease feature in mkspecs of qtbase can automatically find the tool in PATH with qtPrepareTool
+# and process TRANSLATIONS if the pro file has CONFIG+=lrelease in it.
+# But for some reason QMAKE_LRELEASE from qtPrepareTool does not propagate to the pro file itself, and some
+# packages still use QMAKE_LRELEASE directly, so we'll need to pass it explicitly until there's a better
+# mkspecs based solution.
+# NB: this could be non-overridable via qmakeFlags attribute in a package due to hook ordering.
+
+if [[ -z "${__nix_qttoolsHook-}" ]]; then
+    __nix_qttoolsHook=1  # Don't run this hook more than once.
+
+    if ! appendToVar qmakeFlags "QMAKE_LRELEASE=$(PATH="$_PATH" command -v lrelease)" ; then
+        echo "FYI: can't find a runnable lrelease in PATH. If this package doesn't use it than it's perfectly fine."
+        echo "Otherwise you should add qttools to nativeBuildInputs."
+    fi
+fi
diff --git a/pkgs/development/libraries/qt-5/modules/qttools.nix b/pkgs/development/libraries/qt-5/modules/qttools.nix
index d9d49dbdc844..d4bbb7da8d20 100644
--- a/pkgs/development/libraries/qt-5/modules/qttools.nix
+++ b/pkgs/development/libraries/qt-5/modules/qttools.nix
@@ -4,10 +4,15 @@
   lib,
   qtbase,
   qtdeclarative,
+  qttools,
   replaceVars,
   llvmPackages,
 }:
 
+let
+  isCrossBuild = !(lib.systems.equals stdenv.buildPlatform stdenv.hostPlatform);
+in
+
 qtModule {
   pname = "qttools";
 
@@ -20,13 +25,14 @@ qtModule {
   buildInputs = with llvmPackages; [
     libclang
     libllvm
-  ];
-
-  propagatedBuildInputs = [
     qtbase
     qtdeclarative
   ];
 
+  # We don't need this to build qttools itself, only for the packages that include qttools
+  # in their buildInputs and expect to get not only libs but also runnable tools.
+  propagatedNativeBuildInputs = lib.optional isCrossBuild qttools;
+
   patches = [
     # fixQtBuiltinPaths overwrites builtin paths we should keep
     (replaceVars ./qttools-QT_HOST_DATA-refs.patch {
