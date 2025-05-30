From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/74] ulog_cpp: todo fixup updated to 2025-06-19
Date: Fri, 30 May 2025 06:59:25 +0000
Message-ID: <412266.patch.f88531abf27a@nixpkgs.nixlore.dev>
In-Reply-To: <412266@nixpkgs.nixlore.dev>
References: <412266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412266/commits/f88531abf27ac2f9944a58088842024ceb2a2f5b
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ul/ulog-cpp/build-overhaul.patch | 190 ------------------
 pkgs/by-name/ul/ulog-cpp/package.nix          |  21 +-
 2 files changed, 8 insertions(+), 203 deletions(-)
 delete mode 100644 pkgs/by-name/ul/ulog-cpp/build-overhaul.patch

diff --git a/pkgs/by-name/ul/ulog-cpp/build-overhaul.patch b/pkgs/by-name/ul/ulog-cpp/build-overhaul.patch
deleted file mode 100644
index 44ade4eb1dd7..000000000000
--- a/pkgs/by-name/ul/ulog-cpp/build-overhaul.patch
+++ /dev/null
@@ -1,190 +0,0 @@
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 3cb30d7..af97beb 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -17,7 +17,30 @@ set(CMAKE_EXPORT_COMPILE_COMMANDS ON)
- 
- add_subdirectory(ulog_cpp)
- 
-+option(BUILD_SHARED_LIBS "Build shared libraries" OFF)
-+
- if(MAIN_PROJECT)
-+	include(CMakePackageConfigHelpers)
-+
-+	write_basic_package_version_file(
-+		"${CMAKE_CURRENT_BINARY_DIR}/${PROJECT_NAME}ConfigVersion.cmake"
-+		VERSION 1.0.0
-+		COMPATIBILITY AnyNewerVersion
-+	)
-+
-+	configure_package_config_file(
-+		"${CMAKE_CURRENT_SOURCE_DIR}/cmake/${PROJECT_NAME}Config.cmake.in"
-+		"${CMAKE_CURRENT_BINARY_DIR}/${PROJECT_NAME}Config.cmake"
-+		INSTALL_DESTINATION lib/cmake/${PROJECT_NAME}
-+	)
-+
-+	install(FILES
-+		"${CMAKE_CURRENT_BINARY_DIR}/${PROJECT_NAME}Config.cmake"
-+		"${CMAKE_CURRENT_BINARY_DIR}/${PROJECT_NAME}ConfigVersion.cmake"
-+		DESTINATION lib/cmake/${PROJECT_NAME}
-+	)
-+
-+
- 	add_compile_options(
- 		# Warnings
- 		-Wall
-diff --git a/cmake/ulog_cppConfig.cmake.in b/cmake/ulog_cppConfig.cmake.in
-new file mode 100644
-index 0000000..f539113
---- /dev/null
-+++ b/cmake/ulog_cppConfig.cmake.in
-@@ -0,0 +1,3 @@
-+@PACKAGE_INIT@
-+
-+include("${CMAKE_CURRENT_LIST_DIR}/ulog_cppTargets.cmake")
-diff --git a/examples/CMakeLists.txt b/examples/CMakeLists.txt
-index 6f76837..484a21c 100644
---- a/examples/CMakeLists.txt
-+++ b/examples/CMakeLists.txt
-@@ -1,16 +1,16 @@
--set(CMAKE_RUNTIME_OUTPUT_DIRECTORY ${CMAKE_BINARY_DIR})
-+set(CMAKE_RUNTIME_OUTPUT_DIRECTORY ${CMAKE_BINARY_DIR}/bin/examples)
- 
- add_executable(ulog_info ulog_info.cpp)
- target_link_libraries(ulog_info PUBLIC
--		ulog_cpp::ulog_cpp
--		)
-+	ulog_cpp::ulog_cpp
-+)
- 
- add_executable(ulog_data ulog_data.cpp)
- target_link_libraries(ulog_data PUBLIC
--		ulog_cpp::ulog_cpp
--		)
-+	ulog_cpp::ulog_cpp
-+)
- 
- add_executable(ulog_writer ulog_writer.cpp)
- target_link_libraries(ulog_writer PUBLIC
--		ulog_cpp::ulog_cpp
--		)
-+	ulog_cpp::ulog_cpp
-+)
-diff --git a/test/CMakeLists.txt b/test/CMakeLists.txt
-index 17f7527..3aef3fc 100644
---- a/test/CMakeLists.txt
-+++ b/test/CMakeLists.txt
-@@ -1,5 +1,3 @@
--
--
- include(FetchContent)
- 
- set(SYSTEM_ARG SYSTEM)
-@@ -7,31 +5,40 @@ set(SYSTEM_ARG SYSTEM)
- if (CMAKE_VERSION VERSION_LESS "3.25")
- 	set(SYSTEM_ARG "")
- endif ()
--FetchContent_Declare(
--		DocTest
--		GIT_REPOSITORY "https://github.com/doctest/doctest.git"
--		GIT_TAG "v2.4.11"
--		${SYSTEM_ARG}
--)
--
- 
--FetchContent_MakeAvailable(DocTest)
-+find_package(doctest CONFIG)
- 
-+if(NOT doctest_FOUND)
-+	include(FetchContent)
-+	FetchContent_Declare(
-+		doctest
-+		GIT_REPOSITORY "https://github.com/doctest/doctest.git"
-+		GIT_TAG "v2.4.11"
-+	)
-+	FetchContent_MakeAvailable(doctest)
-+endif()
- 
- add_executable(tests
--    main.cpp
--    ulog_parsing_test.cpp
--    read_api_test.cpp
-+	main.cpp
-+	ulog_parsing_test.cpp
-+	read_api_test.cpp
- )
- 
- target_link_libraries(tests PUBLIC
--    doctest::doctest
--    ulog_cpp::ulog_cpp
-+	doctest::doctest
-+	ulog_cpp::ulog_cpp
- )
- 
-+add_dependencies(tests ulog_cpp)
-+
- add_custom_target(
- 	run-unit-tests
- 	COMMAND $<TARGET_FILE:tests>
- 	WORKING_DIRECTORY ${CMAKE_BINARY_DIR}
- 	USES_TERMINAL
- )
-+
-+add_dependencies(run-unit-tests tests)
-+
-+enable_testing()
-+add_test(NAME unit-tests COMMAND tests)
-diff --git a/ulog_cpp/CMakeLists.txt b/ulog_cpp/CMakeLists.txt
-index 95787b3..333df35 100644
---- a/ulog_cpp/CMakeLists.txt
-+++ b/ulog_cpp/CMakeLists.txt
-@@ -1,10 +1,42 @@
-+if(BUILD_SHARED_LIBS)
-+    add_library(${PROJECT_NAME} SHARED
-+        data_container.cpp
-+        messages.cpp
-+        reader.cpp
-+        writer.cpp
-+        simple_writer.cpp
-+    )
-+else()
-+    add_library(${PROJECT_NAME} STATIC
-+        data_container.cpp
-+        messages.cpp
-+        reader.cpp
-+        writer.cpp
-+        simple_writer.cpp
-+    )
-+endif()
-+add_library(${PROJECT_NAME}::${PROJECT_NAME} ALIAS ${PROJECT_NAME})
- 
--add_library(${PROJECT_NAME}
--	data_container.cpp
--	messages.cpp
--	reader.cpp
--	writer.cpp
--	simple_writer.cpp
-+target_include_directories(${PROJECT_NAME}
-+    PUBLIC
-+      $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}>
-+      $<INSTALL_INTERFACE:include/ulog_cpp>
-+)
-+
-+install(TARGETS ${PROJECT_NAME}
-+    EXPORT ${PROJECT_NAME}Targets
-+    ARCHIVE DESTINATION lib
-+    LIBRARY DESTINATION lib
-+    RUNTIME DESTINATION bin
- )
--add_library(${PROJECT_NAME}::${PROJECT_NAME} ALIAS ${PROJECT_NAME})
- 
-+install(DIRECTORY ${CMAKE_CURRENT_SOURCE_DIR}/
-+    DESTINATION include/ulog_cpp
-+    FILES_MATCHING PATTERN "*.hpp"
-+)
-+
-+install(EXPORT ${PROJECT_NAME}Targets
-+    FILE ${PROJECT_NAME}Targets.cmake
-+    NAMESPACE ${PROJECT_NAME}::
-+    DESTINATION lib/cmake/${PROJECT_NAME}
-+)
diff --git a/pkgs/by-name/ul/ulog-cpp/package.nix b/pkgs/by-name/ul/ulog-cpp/package.nix
index 3fe085645571..7eaa8a47230f 100644
--- a/pkgs/by-name/ul/ulog-cpp/package.nix
+++ b/pkgs/by-name/ul/ulog-cpp/package.nix
@@ -9,28 +9,23 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ulog-cpp";
-  version = "0-unstable-2025-03-18";
+  version = "1.0.2-unstable-2026-09-22";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+  separateDebugInfo = true;
 
   src = fetchFromGitHub {
     owner = "PX4";
     repo = "ulog_cpp";
-    rev = "eaac352b04501a49550fe6bcf02487b818c58f84";
-    hash = "sha256-KNnZNiEDvBGUWsxUEEJhqBvZ5BiwQshImHyOfETltuM=";
+    rev = "5b18d22dbe9cc194ce4ff92d5f506659624423f5";
+    hash = "sha256-D2fsr/SmATk6AFGLP0uWpVm5lxMJglKwCjErpM2/TaU=";
   };
 
-  patches = [
-    ./build-overhaul.patch # https://github.com/PX4/ulog_cpp/pull/15
-  ];
-
   nativeBuildInputs = [ cmake ];
   buildInputs = [ doctest ];
 
-  cmakeFlags = [
-    (lib.cmakeBool "MAIN_PROJECT" true)
-    (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
-  ];
-
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
 
   meta = {
     description = "C++ library for reading and writing ULog files";
