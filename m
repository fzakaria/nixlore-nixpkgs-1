From: "Vincent Fischer" <fischervincent98@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] carl-parser: init at 0-unstable-2025-07-01
Date: Tue, 24 Jun 2025 13:51:58 +0000
Message-ID: <419571.patch.9eee9ec457b3@nixpkgs.nixlore.dev>
In-Reply-To: <419571@nixpkgs.nixlore.dev>
References: <419571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419571/commits/9eee9ec457b3b940c17f586e0620b232f5edf98e
X-GitHub-Login: astrobeastie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/carl-parser/cmake.patch | 150 ++++++++++++++++++++++++
 pkgs/by-name/ca/carl-parser/package.nix |  54 +++++++++
 2 files changed, 204 insertions(+)
 create mode 100644 pkgs/by-name/ca/carl-parser/cmake.patch
 create mode 100644 pkgs/by-name/ca/carl-parser/package.nix

diff --git a/pkgs/by-name/ca/carl-parser/cmake.patch b/pkgs/by-name/ca/carl-parser/cmake.patch
new file mode 100644
index 000000000000..2236fac95a1b
--- /dev/null
+++ b/pkgs/by-name/ca/carl-parser/cmake.patch
@@ -0,0 +1,150 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 88cb1e6..fd3532f 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -63,14 +63,10 @@ message(STATUS "Using carl ${carl_VERSION} from ${carlLOCATION}.")
+ include(ExternalProject)
+ SET_DIRECTORY_PROPERTIES(PROPERTIES EP_PREFIX ${CMAKE_BINARY_DIR}/resources)
+ 
+-set(ANTLR_VERSION "4.7.2")
+-if (BUILD_JAR)
+-    message(STATUS "Built jar file of ANTLR ${ANTLR_VERSION}")
+-else()
+-    message(STATUS "Use shipped jar file of ANTLR ${ANTLR_VERSION}")
+-endif()
+-include(resources/antlr4.cmake)
++find_package(antlr4-runtime REQUIRED)
+ 
++include_directories("${EIGEN3_INCLUDE_DIR}")
++include_directories("${ANTLR4_INCLUDE_DIR}")
+ # Add actual sources
+ add_subdirectory(src)
+ 
+@@ -85,11 +81,36 @@ export(TARGETS ${EXPORT_TARGETS} FILE "${PROJECT_BINARY_DIR}/carlparserTargets.c
+ message(STATUS "Registered with cmake")
+ export(PACKAGE carlparser)
+ 
++include(GNUInstallDirs)
++set(CMAKE_INSTALL_DIR lib/cmake/carlparser CACHE PATH "Installation directory for executables")
++
++# 1) Install the library itself
++install(
++  TARGETS carl-parser
++  EXPORT carlparserTargets           # makes this target available for export
++  LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}   # .so/.dylib on Unix/macOS
++  ARCHIVE DESTINATION ${CMAKE_INSTALL_LIBDIR}   # .a/.lib
++  RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}   # .dll or executables
++)
++
++# 3) Export the target for downstream find_package()
++install(
++  EXPORT carlparserTargets
++  FILE   carlparserTargets.cmake
++  NAMESPACE carlparser::             # so users do find_package(carlparser) & target_link_libraries(... carlparser::carl-parser)
++  DESTINATION ${CMAKE_INSTALL_LIBDIR}/cmake/carlparser
++)
++
++# 4) Install the config file you already generate
++install(
++  FILES ${PROJECT_BINARY_DIR}/install/carlparserConfig.cmake
++  DESTINATION ${CMAKE_INSTALL_LIBDIR}/cmake/carlparser
++)
++
+ set(INCLUDE_DIR include/)
+ include(CMakePackageConfigHelpers)
+ include(cmake/export_target.cmake)
+ 
+-export_target(DEP_TARGETS antlr4shared)
+ set(CONF_INCLUDE_DIRS "${PROJECT_SOURCE_DIR}/src")
+ configure_package_config_file(
+         cmake/carlparserConfig.cmake.in
+@@ -98,7 +119,13 @@ configure_package_config_file(
+         PATH_VARS INCLUDE_DIR
+ )
+ 
+-
++set(CONF_INCLUDE_DIRS "${CMAKE_INSTALL_INCLUDEDIR}/carl-parser")
++configure_package_config_file(
++        cmake/carlparserConfig.cmake.in
++        ${PROJECT_BINARY_DIR}/install/carlparserConfig.cmake
++        INSTALL_DESTINATION ${CMAKE_INSTALL_DIR}
++        PATH_VARS INCLUDE_DIR
++)
+ if (APPLE)
+     message(WARNING "If tests are unsuccessful or errors occur, try running 'cmake ..' and 'make' once again.")
+ endif()
+diff --git a/cmake/carlparserConfig.cmake.in b/cmake/carlparserConfig.cmake.in
+index 845aae8..4858314 100644
+--- a/cmake/carlparserConfig.cmake.in
++++ b/cmake/carlparserConfig.cmake.in
+@@ -1,6 +1,6 @@
+ ## Our library dependencies (contains definitions for IMPORTED targets)
+ 
+-include("@PROJECT_BINARY_DIR@/carlparserTargets.cmake")
++include("${CMAKE_CURRENT_LIST_DIR}/carlparserTargets.cmake")
+ 
+ @DEP_TARGETS@
+ 
+diff --git a/src/CMakeLists.txt b/src/CMakeLists.txt
+index 014495b..c40739c 100644
+--- a/src/CMakeLists.txt
++++ b/src/CMakeLists.txt
+@@ -11,17 +11,6 @@ function(create_antlr_targets)
+         set(ANTLR_generated_include "" PARENT_SCOPE)
+         set(ANTLR_generated_sources "" PARENT_SCOPE)
+ 
+-		set(ANTLR_JAR "${PROJECT_SOURCE_DIR}/resources/lib/antlr-${ANTLR_VERSION}-complete.jar")
+-
+-		if (BUILD_JAR)
+-			add_custom_command(OUTPUT ${ANTLR_JAR}
+-				COMMAND ${CMAKE_COMMAND} --build . --target ANTLR-jar
+-				COMMAND mkdir -p ${CMAKE_SOURCE_DIR}/lib/
+-				COMMAND cp ${SOURCE_DIR}/tool/target/antlr4-${ANTLR_VERSION}-complete.jar ${ANTLR_JAR}
+-				WORKING_DIRECTORY ${CMAKE_BINARY_DIR}
+-			)
+-		endif()
+-
+         foreach(file ${antlr_grammars})
+                 get_filename_component(DIR ${file} DIRECTORY)
+                 file(RELATIVE_PATH DIR ${CMAKE_SOURCE_DIR}/src "${DIR}")
+@@ -43,8 +32,8 @@ function(create_antlr_targets)
+                 add_custom_command(
+                         OUTPUT ${generated_sources}
+                         COMMAND ${CMAKE_COMMAND} -E make_directory ${DESTDIR}
+-                        COMMAND ${Java_JAVA_EXECUTABLE} -jar ${ANTLR_JAR} -Werror -Dlanguage=Cpp -listener -visitor -o ${DESTDIR} -package carlparser ${file}
+-                        DEPENDS ${file} ${ANTLR_JAR}
++                        COMMAND antlr -Werror -Dlanguage=Cpp -listener -visitor -o ${DESTDIR} -package carlparser ${file}
++                        DEPENDS ${file}
+                         WORKING_DIRECTORY ${CMAKE_BINARY_DIR}/src
+                 )
+         endforeach()
+@@ -57,15 +46,25 @@ create_antlr_targets()
+ #set(CMAKE_DEBUG_TARGET_PROPERTIES INCLUDE_DIRECTORIES)
+ 
+ add_library(carl-parser SHARED ${CMAKE_CURRENT_SOURCE_DIR}/carl-parser/ParseTreeVisitor.cpp ${CMAKE_CURRENT_SOURCE_DIR}/carl-parser/Parser.cpp ${ANTLR_generated_sources})
+-target_include_directories(carl-parser PUBLIC ${ANTLR_generated_include})
+-target_link_libraries(carl-parser PUBLIC lib_carl PRIVATE antlr4shared)
++target_link_libraries(carl-parser PUBLIC lib_carl PRIVATE antlr4-runtime)
+ 
+ set(PARSER_INCLUDES ${CMAKE_CURRENT_SOURCE_DIR}/)
+-list(APPEND PARSER_INCLUDES ${ANTLR_generated_include})
+ 
++# 2) Install all public headers (the handwritten ones and the generated ones)
++#    adjust paths if your headers live elsewhere
++install(
++  DIRECTORY
++      ${CMAKE_CURRENT_SOURCE_DIR}/carl-parser
++      ${ANTLR_generated_include}/carl-parser
++  DESTINATION ${CMAKE_INSTALL_INCLUDEDIR}
++  FILES_MATCHING PATTERN "*.h" PATTERN "*.hpp"
++)
++
++list(APPEND PARSER_INCLUDES ${ANTLR_generated_include})
+ 
++message(WARNING "PARSER_INCLUDES: ${PARSER_INCLUDES}")
+ 
+ target_include_directories( carl-parser PUBLIC
+-        $<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}/src>
++        $<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}/carl-parser>
+         "$<BUILD_INTERFACE:${PARSER_INCLUDES}>"
+         )
diff --git a/pkgs/by-name/ca/carl-parser/package.nix b/pkgs/by-name/ca/carl-parser/package.nix
new file mode 100644
index 000000000000..2c64a4c19216
--- /dev/null
+++ b/pkgs/by-name/ca/carl-parser/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  carl-storm,
+  maven,
+  antlr4_8,
+  jre,
+  storm-eigen,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "carl-parser";
+  version = "0-unstable-2025-07-01";
+
+  src = fetchFromGitHub {
+    owner = "moves-rwth";
+    repo = "carl-parser";
+    rev = "d3d697c36be065599178acb519e5857e3b1c7dc5";
+    hash = "sha256-RvJCQasDp9Wih8RyjkOOfk6O7sdiSpJzdh6kha48qKY=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [
+    cmake
+    maven
+    jre
+    antlr4_8
+  ];
+
+  patches = [ ./cmake.patch ];
+
+  cmakeFlags = [
+    "-Dcarl_DIR=${carl-storm}/lib/cmake"
+    "-Dantlr4-runtime_DIR=${antlr4_8.runtime.cpp.dev}/lib/cmake/antlr4"
+    (lib.cmakeFeature "EIGEN3_INCLUDE_DIR" "${storm-eigen}/include/eigen3")
+    (lib.cmakeFeature "ANTLR4_INCLUDE_DIR" "${antlr4_8}/include/antlr4-runtime")
+  ];
+
+  buildInputs = [
+    carl-storm
+    antlr4_8.runtime.cpp
+    storm-eigen
+  ];
+
+  meta = {
+    description = "An ANTLR-based parser which is meant as an extension to CArL.";
+    homepage = "https://github.com/moves-rwth/carl-parser";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.astrobeastie ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
