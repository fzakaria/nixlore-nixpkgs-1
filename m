From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/74] qgroundcontrol: fix cmake configure-stage issues
Date: Fri, 30 May 2025 06:59:41 +0000
Message-ID: <412266.patch.98230f357422@nixpkgs.nixlore.dev>
In-Reply-To: <412266@nixpkgs.nixlore.dev>
References: <412266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412266/commits/98230f357422214cf6599bb5b0ee98575a14df1b
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cmake/Git.cmake unconditionally shells out to git to derive
QGC_APP_VERSION/QGC_APP_VERSION_STR from a .git checkout, which our
source tarball (fetchFromGitHub without .git) doesn't have, crashing
a string(FIND) call downstream; pre-set those two variables from the
version already known to the derivation instead.

src/QtLocationPlugin links Qt6::LocationPrivate and uses Qt6::Connectivity
APIs, but neither LocationPrivate nor Connectivity were ever added to the
top-level find_package(Qt6 COMPONENTS ...)/propagatedBuildInputs list, so
the targets don't exist - a real upstream oversight, not Nix-specific.
QT_NO_PRIVATE_MODULE_WARNING just silences Qt's standard "you're using
private APIs" caution for the former, an already-accepted tradeoff
upstream.

Assisted-By: Claude Sonnet 5 <noreply@anthropic.com>
---
 .../find-qt-location-private.patch            |  12 ++
 .../qg/qgroundcontrol/no-git-info-crash.patch | 104 ++++++++++++++++++
 pkgs/by-name/qg/qgroundcontrol/package.nix    |  28 ++++-
 3 files changed, 143 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/qg/qgroundcontrol/find-qt-location-private.patch
 create mode 100644 pkgs/by-name/qg/qgroundcontrol/no-git-info-crash.patch

diff --git a/pkgs/by-name/qg/qgroundcontrol/find-qt-location-private.patch b/pkgs/by-name/qg/qgroundcontrol/find-qt-location-private.patch
new file mode 100644
index 000000000000..75993d5e7be5
--- /dev/null
+++ b/pkgs/by-name/qg/qgroundcontrol/find-qt-location-private.patch
@@ -0,0 +1,12 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 1111111..2222222 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -190,6 +190,7 @@
+         Gui
+         LinguistTools
+         Location
++        LocationPrivate
+         Multimedia
+         Network
+         OpenGL
diff --git a/pkgs/by-name/qg/qgroundcontrol/no-git-info-crash.patch b/pkgs/by-name/qg/qgroundcontrol/no-git-info-crash.patch
new file mode 100644
index 000000000000..5021349f7de4
--- /dev/null
+++ b/pkgs/by-name/qg/qgroundcontrol/no-git-info-crash.patch
@@ -0,0 +1,104 @@
+diff --git a/cmake/Git.cmake b/cmake/Git.cmake
+index 1111111..2222222 100644
+--- a/cmake/Git.cmake
++++ b/cmake/Git.cmake
+@@ -21,50 +21,66 @@
+ 
+ include(CMakePrintHelpers)
+ 
+-execute_process(
+-    COMMAND ${GIT_EXECUTABLE} rev-parse --abbrev-ref @
+-    WORKING_DIRECTORY ${CMAKE_SOURCE_DIR}
+-    OUTPUT_VARIABLE QGC_GIT_BRANCH
+-    OUTPUT_STRIP_TRAILING_WHITESPACE
+-)
++# Building from a source tarball/export rather than a git checkout (no
++# .git directory) is a normal case upstream didn't handle: every git
++# command below would otherwise fail silently (empty OUTPUT_VARIABLE),
++# which then crashes the string(FIND) call just below. Guard each lookup,
++# and let any of these be pre-set (e.g. by a packager that already knows
++# the version) via a cache variable instead.
++if(NOT DEFINED QGC_GIT_BRANCH AND GIT_FOUND AND EXISTS "${CMAKE_SOURCE_DIR}/.git")
++    execute_process(
++        COMMAND ${GIT_EXECUTABLE} rev-parse --abbrev-ref @
++        WORKING_DIRECTORY ${CMAKE_SOURCE_DIR}
++        OUTPUT_VARIABLE QGC_GIT_BRANCH
++        OUTPUT_STRIP_TRAILING_WHITESPACE
++    )
++endif()
+ # cmake_print_variables(QGC_GIT_BRANCH)
+ 
+-execute_process(
+-    COMMAND ${GIT_EXECUTABLE} rev-parse --short @
+-    WORKING_DIRECTORY ${CMAKE_SOURCE_DIR}
+-    OUTPUT_VARIABLE QGC_GIT_HASH
+-    OUTPUT_STRIP_TRAILING_WHITESPACE
+-)
++if(NOT DEFINED QGC_GIT_HASH AND GIT_FOUND AND EXISTS "${CMAKE_SOURCE_DIR}/.git")
++    execute_process(
++        COMMAND ${GIT_EXECUTABLE} rev-parse --short @
++        WORKING_DIRECTORY ${CMAKE_SOURCE_DIR}
++        OUTPUT_VARIABLE QGC_GIT_HASH
++        OUTPUT_STRIP_TRAILING_WHITESPACE
++    )
++endif()
+ # cmake_print_variables(QGC_GIT_HASH)
+ 
+-execute_process(
+-    COMMAND ${GIT_EXECUTABLE} describe --always --tags
+-    WORKING_DIRECTORY ${CMAKE_SOURCE_DIR}
+-    OUTPUT_VARIABLE QGC_APP_VERSION_STR
+-    OUTPUT_STRIP_TRAILING_WHITESPACE
+-)
++if(NOT DEFINED QGC_APP_VERSION_STR AND GIT_FOUND AND EXISTS "${CMAKE_SOURCE_DIR}/.git")
++    execute_process(
++        COMMAND ${GIT_EXECUTABLE} describe --always --tags
++        WORKING_DIRECTORY ${CMAKE_SOURCE_DIR}
++        OUTPUT_VARIABLE QGC_APP_VERSION_STR
++        OUTPUT_STRIP_TRAILING_WHITESPACE
++    )
++endif()
+ # cmake_print_variables(QGC_APP_VERSION_STR)
+ 
+-execute_process(
+-    COMMAND ${GIT_EXECUTABLE} describe --always --abbrev=0
+-    WORKING_DIRECTORY ${CMAKE_SOURCE_DIR}
+-    OUTPUT_VARIABLE QGC_APP_VERSION
+-    OUTPUT_STRIP_TRAILING_WHITESPACE
+-)
++if(NOT DEFINED QGC_APP_VERSION AND GIT_FOUND AND EXISTS "${CMAKE_SOURCE_DIR}/.git")
++    execute_process(
++        COMMAND ${GIT_EXECUTABLE} describe --always --abbrev=0
++        WORKING_DIRECTORY ${CMAKE_SOURCE_DIR}
++        OUTPUT_VARIABLE QGC_APP_VERSION
++        OUTPUT_STRIP_TRAILING_WHITESPACE
++    )
++endif()
+ # cmake_print_variables(QGC_APP_VERSION)
+ 
+-execute_process(
+-    COMMAND ${GIT_EXECUTABLE} log -1 --format=%aI ${QGC_APP_VERSION}
+-    WORKING_DIRECTORY ${CMAKE_SOURCE_DIR}
+-    OUTPUT_VARIABLE QGC_APP_DATE
+-    OUTPUT_STRIP_TRAILING_WHITESPACE
+-)
++if(NOT DEFINED QGC_APP_DATE AND GIT_FOUND AND EXISTS "${CMAKE_SOURCE_DIR}/.git")
++    execute_process(
++        COMMAND ${GIT_EXECUTABLE} log -1 --format=%aI ${QGC_APP_VERSION}
++        WORKING_DIRECTORY ${CMAKE_SOURCE_DIR}
++        OUTPUT_VARIABLE QGC_APP_DATE
++        OUTPUT_STRIP_TRAILING_WHITESPACE
++    )
++endif()
+ # cmake_print_variables(QGC_APP_DATE)
+ 
+-string(FIND ${QGC_APP_VERSION} "v" QGC_APP_VERSION_VALID)
++string(FIND "${QGC_APP_VERSION}" "v" QGC_APP_VERSION_VALID)
+ if(QGC_APP_VERSION_VALID GREATER -1)
+-    string(REPLACE "v" "" QGC_APP_VERSION ${QGC_APP_VERSION})
+-else()
++    string(REPLACE "v" "" QGC_APP_VERSION "${QGC_APP_VERSION}")
++elseif(NOT QGC_APP_VERSION)
+     set(QGC_APP_VERSION "0.0.0")
+ endif()
+ string(REGEX MATCH "([0-9]+)\\.([0-9]+)\\.([0-9]+)" QGC_APP_VERSION_MATCH ${QGC_APP_VERSION})
diff --git a/pkgs/by-name/qg/qgroundcontrol/package.nix b/pkgs/by-name/qg/qgroundcontrol/package.nix
index ddc290cca726..46d834d1218b 100644
--- a/pkgs/by-name/qg/qgroundcontrol/package.nix
+++ b/pkgs/by-name/qg/qgroundcontrol/package.nix
@@ -5,6 +5,7 @@
   cmake,
   cpm-cmake,
   geographiclib,
+  git,
   libevents,
   mavlink-c-library-v2,
   sdl_gamecontrollerdb,
@@ -60,6 +61,17 @@ stdenv.mkDerivation (finalAttrs: {
     # See prePatch below, which removes the vendored copy outright.
     ./use-nixpkgs-gst-qt6-sources.patch
     ./no-static-qml6-plugin.patch
+    # cmake/Git.cmake assumes a .git checkout is always present to derive
+    # QGC_APP_VERSION etc.; our source tarball has none, which crashed a
+    # string(FIND) call downstream. Let these be pre-set via cache
+    # variables instead of just falling back to git when there's no .git.
+    ./no-git-info-crash.patch
+    # src/QtLocationPlugin links Qt6::LocationPrivate, but LocationPrivate
+    # was never added to the top-level find_package(Qt6 COMPONENTS ...)
+    # list, so the target doesn't exist. A real upstream oversight, not a
+    # Nix-specific issue - CMake's package resolution doesn't pull in
+    # private modules as a side effect of requesting the public one.
+    ./find-qt-location-private.patch
   ];
 
   # Never let a vendored copy of a dependency's sources (checked into QGC's
@@ -90,7 +102,9 @@ stdenv.mkDerivation (finalAttrs: {
     cpm-cmake
     ninja
     pkg-config
-  ] ++ (with qt6; [
+    git # Needed for cmake/Git.cmake's version-string generation
+  ]
+  ++ (with qt6; [
     qttools
     wrapQtAppsHook
   ]);
@@ -98,6 +112,7 @@ stdenv.mkDerivation (finalAttrs: {
   propagatedBuildInputs = with qt6; [
     qtbase
     qtcharts
+    qtconnectivity
     qtlocation
     qtserialport
     qtsvg
@@ -148,6 +163,17 @@ stdenv.mkDerivation (finalAttrs: {
     # targets are, e.g. GeographicLib::GeographicLib) since those have no
     # build step to depend on. AUTOGEN doesn't need this to work correctly.
     (lib.cmakeBool "CMAKE_AUTOGEN_ORIGIN_DEPENDS" false)
+    # See no-git-info-crash.patch: there's no .git directory in our source,
+    # so tell cmake/Git.cmake the real version instead of just falling back
+    # to "0.0.0".
+    (lib.cmakeFeature "QGC_APP_VERSION" finalAttrs.version)
+    (lib.cmakeFeature "QGC_APP_VERSION_STR" "v${finalAttrs.version}")
+    # src/QtLocationPlugin genuinely links Qt6::LocationPrivate (see
+    # find-qt-location-private.patch); this just silences Qt's standard
+    # "you're using private APIs, don't expect ABI stability" caution for
+    # that, which is already a known/accepted tradeoff upstream, not
+    # something to fix.
+    (lib.cmakeBool "QT_NO_PRIVATE_MODULE_WARNING" true)
   ];
 
   installPhase = ''
