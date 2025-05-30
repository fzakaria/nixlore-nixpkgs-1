From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/74] ulog_cpp: fixup
Date: Fri, 30 May 2025 06:59:22 +0000
Message-ID: <412266.patch.0bdb2416af52@nixpkgs.nixlore.dev>
In-Reply-To: <412266@nixpkgs.nixlore.dev>
References: <412266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412266/commits/0bdb2416af529fdc2da1e0af7221423143d79a8b
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ul/ulog-cpp/build-overhaul.patch | 190 ++++++++++++++++++
 pkgs/by-name/ul/ulog-cpp/package.nix          |  28 +--
 pkgs/by-name/ul/ulog-cpp/system-doctest.patch |  41 ----
 pkgs/by-name/ul/ulog-cpp/ulog_cpp.cmake       |   8 -
 4 files changed, 196 insertions(+), 71 deletions(-)
 create mode 100644 pkgs/by-name/ul/ulog-cpp/build-overhaul.patch
 delete mode 100644 pkgs/by-name/ul/ulog-cpp/system-doctest.patch
 delete mode 100644 pkgs/by-name/ul/ulog-cpp/ulog_cpp.cmake

diff --git a/pkgs/by-name/ul/ulog-cpp/build-overhaul.patch b/pkgs/by-name/ul/ulog-cpp/build-overhaul.patch
new file mode 100644
index 000000000000..44ade4eb1dd7
--- /dev/null
+++ b/pkgs/by-name/ul/ulog-cpp/build-overhaul.patch
@@ -0,0 +1,190 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 3cb30d7..af97beb 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -17,7 +17,30 @@ set(CMAKE_EXPORT_COMPILE_COMMANDS ON)
+ 
+ add_subdirectory(ulog_cpp)
+ 
++option(BUILD_SHARED_LIBS "Build shared libraries" OFF)
++
+ if(MAIN_PROJECT)
++	include(CMakePackageConfigHelpers)
++
++	write_basic_package_version_file(
++		"${CMAKE_CURRENT_BINARY_DIR}/${PROJECT_NAME}ConfigVersion.cmake"
++		VERSION 1.0.0
++		COMPATIBILITY AnyNewerVersion
++	)
++
++	configure_package_config_file(
++		"${CMAKE_CURRENT_SOURCE_DIR}/cmake/${PROJECT_NAME}Config.cmake.in"
++		"${CMAKE_CURRENT_BINARY_DIR}/${PROJECT_NAME}Config.cmake"
++		INSTALL_DESTINATION lib/cmake/${PROJECT_NAME}
++	)
++
++	install(FILES
++		"${CMAKE_CURRENT_BINARY_DIR}/${PROJECT_NAME}Config.cmake"
++		"${CMAKE_CURRENT_BINARY_DIR}/${PROJECT_NAME}ConfigVersion.cmake"
++		DESTINATION lib/cmake/${PROJECT_NAME}
++	)
++
++
+ 	add_compile_options(
+ 		# Warnings
+ 		-Wall
+diff --git a/cmake/ulog_cppConfig.cmake.in b/cmake/ulog_cppConfig.cmake.in
+new file mode 100644
+index 0000000..f539113
+--- /dev/null
++++ b/cmake/ulog_cppConfig.cmake.in
+@@ -0,0 +1,3 @@
++@PACKAGE_INIT@
++
++include("${CMAKE_CURRENT_LIST_DIR}/ulog_cppTargets.cmake")
+diff --git a/examples/CMakeLists.txt b/examples/CMakeLists.txt
+index 6f76837..484a21c 100644
+--- a/examples/CMakeLists.txt
++++ b/examples/CMakeLists.txt
+@@ -1,16 +1,16 @@
+-set(CMAKE_RUNTIME_OUTPUT_DIRECTORY ${CMAKE_BINARY_DIR})
++set(CMAKE_RUNTIME_OUTPUT_DIRECTORY ${CMAKE_BINARY_DIR}/bin/examples)
+ 
+ add_executable(ulog_info ulog_info.cpp)
+ target_link_libraries(ulog_info PUBLIC
+-		ulog_cpp::ulog_cpp
+-		)
++	ulog_cpp::ulog_cpp
++)
+ 
+ add_executable(ulog_data ulog_data.cpp)
+ target_link_libraries(ulog_data PUBLIC
+-		ulog_cpp::ulog_cpp
+-		)
++	ulog_cpp::ulog_cpp
++)
+ 
+ add_executable(ulog_writer ulog_writer.cpp)
+ target_link_libraries(ulog_writer PUBLIC
+-		ulog_cpp::ulog_cpp
+-		)
++	ulog_cpp::ulog_cpp
++)
+diff --git a/test/CMakeLists.txt b/test/CMakeLists.txt
+index 17f7527..3aef3fc 100644
+--- a/test/CMakeLists.txt
++++ b/test/CMakeLists.txt
+@@ -1,5 +1,3 @@
+-
+-
+ include(FetchContent)
+ 
+ set(SYSTEM_ARG SYSTEM)
+@@ -7,31 +5,40 @@ set(SYSTEM_ARG SYSTEM)
+ if (CMAKE_VERSION VERSION_LESS "3.25")
+ 	set(SYSTEM_ARG "")
+ endif ()
+-FetchContent_Declare(
+-		DocTest
+-		GIT_REPOSITORY "https://github.com/doctest/doctest.git"
+-		GIT_TAG "v2.4.11"
+-		${SYSTEM_ARG}
+-)
+-
+ 
+-FetchContent_MakeAvailable(DocTest)
++find_package(doctest CONFIG)
+ 
++if(NOT doctest_FOUND)
++	include(FetchContent)
++	FetchContent_Declare(
++		doctest
++		GIT_REPOSITORY "https://github.com/doctest/doctest.git"
++		GIT_TAG "v2.4.11"
++	)
++	FetchContent_MakeAvailable(doctest)
++endif()
+ 
+ add_executable(tests
+-    main.cpp
+-    ulog_parsing_test.cpp
+-    read_api_test.cpp
++	main.cpp
++	ulog_parsing_test.cpp
++	read_api_test.cpp
+ )
+ 
+ target_link_libraries(tests PUBLIC
+-    doctest::doctest
+-    ulog_cpp::ulog_cpp
++	doctest::doctest
++	ulog_cpp::ulog_cpp
+ )
+ 
++add_dependencies(tests ulog_cpp)
++
+ add_custom_target(
+ 	run-unit-tests
+ 	COMMAND $<TARGET_FILE:tests>
+ 	WORKING_DIRECTORY ${CMAKE_BINARY_DIR}
+ 	USES_TERMINAL
+ )
++
++add_dependencies(run-unit-tests tests)
++
++enable_testing()
++add_test(NAME unit-tests COMMAND tests)
+diff --git a/ulog_cpp/CMakeLists.txt b/ulog_cpp/CMakeLists.txt
+index 95787b3..333df35 100644
+--- a/ulog_cpp/CMakeLists.txt
++++ b/ulog_cpp/CMakeLists.txt
+@@ -1,10 +1,42 @@
++if(BUILD_SHARED_LIBS)
++    add_library(${PROJECT_NAME} SHARED
++        data_container.cpp
++        messages.cpp
++        reader.cpp
++        writer.cpp
++        simple_writer.cpp
++    )
++else()
++    add_library(${PROJECT_NAME} STATIC
++        data_container.cpp
++        messages.cpp
++        reader.cpp
++        writer.cpp
++        simple_writer.cpp
++    )
++endif()
++add_library(${PROJECT_NAME}::${PROJECT_NAME} ALIAS ${PROJECT_NAME})
+ 
+-add_library(${PROJECT_NAME}
+-	data_container.cpp
+-	messages.cpp
+-	reader.cpp
+-	writer.cpp
+-	simple_writer.cpp
++target_include_directories(${PROJECT_NAME}
++    PUBLIC
++      $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}>
++      $<INSTALL_INTERFACE:include/ulog_cpp>
++)
++
++install(TARGETS ${PROJECT_NAME}
++    EXPORT ${PROJECT_NAME}Targets
++    ARCHIVE DESTINATION lib
++    LIBRARY DESTINATION lib
++    RUNTIME DESTINATION bin
+ )
+-add_library(${PROJECT_NAME}::${PROJECT_NAME} ALIAS ${PROJECT_NAME})
+ 
++install(DIRECTORY ${CMAKE_CURRENT_SOURCE_DIR}/
++    DESTINATION include/ulog_cpp
++    FILES_MATCHING PATTERN "*.hpp"
++)
++
++install(EXPORT ${PROJECT_NAME}Targets
++    FILE ${PROJECT_NAME}Targets.cmake
++    NAMESPACE ${PROJECT_NAME}::
++    DESTINATION lib/cmake/${PROJECT_NAME}
++)
diff --git a/pkgs/by-name/ul/ulog-cpp/package.nix b/pkgs/by-name/ul/ulog-cpp/package.nix
index 24544829662f..3fe085645571 100644
--- a/pkgs/by-name/ul/ulog-cpp/package.nix
+++ b/pkgs/by-name/ul/ulog-cpp/package.nix
@@ -7,9 +7,6 @@
   nix-update-script,
 }:
 
-# TODO:
-#  * Upstream Patche
-#  * Upstream cmake file
 stdenv.mkDerivation (finalAttrs: {
   pname = "ulog-cpp";
   version = "0-unstable-2025-03-18";
@@ -20,31 +17,18 @@ stdenv.mkDerivation (finalAttrs: {
     rev = "eaac352b04501a49550fe6bcf02487b818c58f84";
     hash = "sha256-KNnZNiEDvBGUWsxUEEJhqBvZ5BiwQshImHyOfETltuM=";
   };
-  customCmakeFile = ./ulog_cpp.cmake;
 
   patches = [
-    ./system-doctest.patch
+    ./build-overhaul.patch # https://github.com/PX4/ulog_cpp/pull/15
   ];
 
   nativeBuildInputs = [ cmake ];
   buildInputs = [ doctest ];
 
-  cmakeFlage = [ (lib.cmakeBool "MAIN_PROJECT" true)];
-
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm644 ${finalAttrs.customCmakeFile} $out/lib/cmake/ulog_cpp/ulog_cpp.cmake
-    install -Dm644 ./ulog_cpp/libulog_cpp.a $out/lib/libulog_cpp.a
-    install -Dm755 ./ulog_writer $out/bin/ulog_writer
-    install -Dm755 ./ulog_info $out/bin/ulog_info
-    install -Dm755 ./ulog_data $out/bin/ulog_data
-    for header in $(find ../ulog_cpp -type f -name "*.hpp"); do
-      install -Dm644 "$header" $out/include/$(basename "$header")
-    done
-
-    runHook postInstall
-  '';
+  cmakeFlags = [
+    (lib.cmakeBool "MAIN_PROJECT" true)
+    (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
+  ];
 
   passthru.updateScript = nix-update-script { };
 
@@ -55,4 +39,4 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ pandapip1 ];
   };
-})
\ No newline at end of file
+})
diff --git a/pkgs/by-name/ul/ulog-cpp/system-doctest.patch b/pkgs/by-name/ul/ulog-cpp/system-doctest.patch
deleted file mode 100644
index 2cc6df7f617c..000000000000
--- a/pkgs/by-name/ul/ulog-cpp/system-doctest.patch
+++ /dev/null
@@ -1,41 +0,0 @@
-From 87cf98a4d7512c7ccd5d76d1b218997bdf3122f1 Mon Sep 17 00:00:00 2001
-From: Gavin John <gavinnjohn@gmail.com>
-Date: Thu, 29 May 2025 22:52:53 -0700
-Subject: [PATCH] Use system doctest if available
-
----
- test/CMakeLists.txt | 20 +++++++++++---------
- 1 file changed, 11 insertions(+), 9 deletions(-)
-
-diff --git a/test/CMakeLists.txt b/test/CMakeLists.txt
-index 17f7527..c3f1401 100644
---- a/test/CMakeLists.txt
-+++ b/test/CMakeLists.txt
-@@ -7,16 +7,18 @@ set(SYSTEM_ARG SYSTEM)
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
--
--FetchContent_MakeAvailable(DocTest)
- 
-+find_package(doctest CONFIG)
-+
-+if(NOT doctest_FOUND)
-+    include(FetchContent)
-+    FetchContent_Declare(
-+        doctest
-+        GIT_REPOSITORY "https://github.com/doctest/doctest.git"
-+        GIT_TAG "v2.4.11"
-+    )
-+    FetchContent_MakeAvailable(doctest)
-+endif()
- 
- add_executable(tests
-     main.cpp
diff --git a/pkgs/by-name/ul/ulog-cpp/ulog_cpp.cmake b/pkgs/by-name/ul/ulog-cpp/ulog_cpp.cmake
deleted file mode 100644
index 288dc7ced804..000000000000
--- a/pkgs/by-name/ul/ulog-cpp/ulog_cpp.cmake
+++ /dev/null
@@ -1,8 +0,0 @@
-set(ulog_cpp_LIBRARIES "${CMAKE_CURRENT_LIST_DIR}/../../lib/libulog_cpp.a")
-set(ulog_cpp_INCLUDE_DIRS "${CMAKE_CURRENT_LIST_DIR}/../../include")
-
-add_library(ulog_cpp::ulog_cpp STATIC IMPORTED ALIAS ulog_cpp)
-set_target_properties(ulog_cpp::ulog_cpp PROPERTIES
-    IMPORTED_LOCATION "${ulog_cpp_LIBRARY}"
-    INTERFACE_INCLUDE_DIRECTORIES "${ulog_cpp_INCLUDE_DIR}"
-)
