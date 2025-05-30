From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 43/74] qgroundcontrol: un-vendor ArduPilotParams/protozero/libosmium/earcut_hpp via substituteInPlace
Date: Fri, 30 May 2025 07:00:02 +0000
Message-ID: <412266.patch.4bcbc8a438b6@nixpkgs.nixlore.dev>
In-Reply-To: <412266@nixpkgs.nixlore.dev>
References: <412266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412266/commits/4bcbc8a438b623841f4c6c4ba16aee85d4298968
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

src/FirmwarePlugin/APM/CMakeLists.txt's ArduPilotParams CPMAddPackage
floats on ArduPilot's default branch with no pin at all (GIT_TAG main)
and is DOWNLOAD_ONLY - there's no find_package attempt because there's
no "package" here in any find_package sense, just per-version JSON
parameter dumps. Point its *_SOURCE_DIR variable directly at our own
pinned, independently-updatable ardupilot-parameters package instead.

src/Viewer3D/Providers/Osm/CMakeLists.txt's protozero/libosmium
CPMAddPackages are the same shape (DOWNLOAD_ONLY, no find_package
attempt, neither has a CMake config of its own) - point their
target_include_directories directly at the real nixpkgs packages'
include dirs. earcut_hpp's CPMAddPackage in the same file is
EXCLUDE_FROM_ALL specifically to dodge upstream's own CMakeLists.txt
unconditionally defining test/bench/viz helper targets; our standalone
earcut-hpp package already works around that upstream quirk itself, so
this just needs a plain find_package swap.

Both substitutions go through @PLACEHOLDER@ tokens substituted in
postPatch rather than CPM's own CPM_<NAME>_SOURCE env-var redirect
mechanism, since the latter is still effectively vendoring/rebuilding
through CPM's own machinery instead of pointing straight at the real
derivations.

Assisted-By: Claude Sonnet 5 <noreply@anthropic.com>
---
 .../use-nixpkgs-ardupilot-parameters.patch    | 24 +++++++
 .../qgroundcontrol/use-nixpkgs-osm-deps.patch | 66 +++++++++++++++++++
 2 files changed, 90 insertions(+)
 create mode 100644 pkgs/by-name/qg/qgroundcontrol/use-nixpkgs-ardupilot-parameters.patch
 create mode 100644 pkgs/by-name/qg/qgroundcontrol/use-nixpkgs-osm-deps.patch

diff --git a/pkgs/by-name/qg/qgroundcontrol/use-nixpkgs-ardupilot-parameters.patch b/pkgs/by-name/qg/qgroundcontrol/use-nixpkgs-ardupilot-parameters.patch
new file mode 100644
index 000000000000..5f159fd51bac
--- /dev/null
+++ b/pkgs/by-name/qg/qgroundcontrol/use-nixpkgs-ardupilot-parameters.patch
@@ -0,0 +1,24 @@
+diff --git a/src/FirmwarePlugin/APM/CMakeLists.txt b/src/FirmwarePlugin/APM/CMakeLists.txt
+index 1111111..2222222 100644
+--- a/src/FirmwarePlugin/APM/CMakeLists.txt
++++ b/src/FirmwarePlugin/APM/CMakeLists.txt
+@@ -37,14 +37,11 @@
+ )
+ 
+ #===========================================================================#
+-
+-CPMAddPackage(
+-    NAME              ArduPilotParams
+-    GITHUB_REPOSITORY ArduPilot/ParameterRepository
+-    GIT_TAG           main
+-    GIT_SHALLOW       TRUE
+-    DOWNLOAD_ONLY     TRUE
+-)
++# ArduPilot/ParameterRepository floats on `main` with no pin at all (not
++# even a CPMAddPackage GIT_TAG - QGC's own config literally says GIT_TAG
++# main); point directly at our own pinned, independently-updatable package
++# (pkgs/by-name/ar/ardupilot-parameters) instead of CPM vendoring it.
++set(ArduPilotParams_SOURCE_DIR "@ARDUPILOT_PARAMETERS_DIR@")
+ qgc_track_git_head(
+     REPO_PATH "${ArduPilotParams_SOURCE_DIR}"
+     GIT_REF   main
diff --git a/pkgs/by-name/qg/qgroundcontrol/use-nixpkgs-osm-deps.patch b/pkgs/by-name/qg/qgroundcontrol/use-nixpkgs-osm-deps.patch
new file mode 100644
index 000000000000..67cdac75657b
--- /dev/null
+++ b/pkgs/by-name/qg/qgroundcontrol/use-nixpkgs-osm-deps.patch
@@ -0,0 +1,66 @@
+diff --git a/src/Viewer3D/Providers/Osm/CMakeLists.txt b/src/Viewer3D/Providers/Osm/CMakeLists.txt
+index 1111111..2222222 100644
+--- a/src/Viewer3D/Providers/Osm/CMakeLists.txt
++++ b/src/Viewer3D/Providers/Osm/CMakeLists.txt
+@@ -64,33 +64,13 @@
+ 
+ target_link_libraries(Osm3D PRIVATE expat)
+ 
+-# ----------------------------------------------------------------------------
+-# protozero — required by libosmium headers
+-# ----------------------------------------------------------------------------
+-
+-CPMAddPackage(
+-    NAME protozero
+-    GITHUB_REPOSITORY mapbox/protozero
+-    GIT_TAG v1.8.1
+-    DOWNLOAD_ONLY YES
+-)
+-
+-# ----------------------------------------------------------------------------
+-# libosmium — OSM data parsing (header-only, only OsmParserThread.cc consumes it)
+-# ----------------------------------------------------------------------------
+-
+-CPMAddPackage(
+-    NAME libosmium
+-    GITHUB_REPOSITORY osmcode/libosmium
+-    GIT_TAG v2.23.0
+-    DOWNLOAD_ONLY YES
+-)
+-
++# Neither has a CMake config of its own - point target_include_directories
++# directly at the real nixpkgs packages' include dirs instead of vendoring.
+ target_include_directories(Osm3D
+     SYSTEM
+     PRIVATE
+-        ${protozero_SOURCE_DIR}/include
+-        ${libosmium_SOURCE_DIR}/include
++        @PROTOZERO_INCLUDE_DIR@
++        @LIBOSMIUM_INCLUDE_DIR@
+ )
+ 
+ # ============================================================================
+@@ -111,21 +91,10 @@
+ 
+ # ----------------------------------------------------------------------------
+ # earcut.hpp — header-only polygon triangulation, only used by OsmParser.cc
+-# (which lives on the main target). EXCLUDE_FROM_ALL prevents earcut's
+-# unconditional "fixtures" object library from compiling.
++# (which lives on the main target).
+ # ----------------------------------------------------------------------------
+ 
+-CPMAddPackage(
+-    NAME earcut_hpp
+-    GITHUB_REPOSITORY mapbox/earcut.hpp
+-    GIT_TAG f36ced7e50254738c4e5af1a239f5fb7b1094007
+-    EXCLUDE_FROM_ALL YES
+-    OPTIONS
+-        "EARCUT_BUILD_TESTS OFF"
+-        "EARCUT_BUILD_BENCH OFF"
+-        "EARCUT_BUILD_VIZ OFF"
+-    SYSTEM YES
+-)
++find_package(earcut_hpp REQUIRED)
+ 
+ target_link_libraries(${CMAKE_PROJECT_NAME}
+     PRIVATE
