From: "azahi" <azat@bahawi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] qzdl: unstable-2023-04-04 -> unstable-2025-01-04
Date: Sun, 20 Apr 2025 22:15:10 +0000
Message-ID: <400405.patch.8391765d6f09@nixpkgs.nixlore.dev>
In-Reply-To: <400405@nixpkgs.nixlore.dev>
References: <400405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400405/commits/8391765d6f098af6dced2eda7a2753b34d24a4cd
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/qzdl/cmake.patch            | 37 ++++++++++++++++++++++++++
 pkgs/games/qzdl/default.nix            |  8 +++---
 pkgs/games/qzdl/non-bundled-inih.patch | 36 -------------------------
 3 files changed, 41 insertions(+), 40 deletions(-)
 create mode 100644 pkgs/games/qzdl/cmake.patch
 delete mode 100644 pkgs/games/qzdl/non-bundled-inih.patch

diff --git a/pkgs/games/qzdl/cmake.patch b/pkgs/games/qzdl/cmake.patch
new file mode 100644
index 000000000000..cdb4a451f37d
--- /dev/null
+++ b/pkgs/games/qzdl/cmake.patch
@@ -0,0 +1,37 @@
+diff --git i/CMakeLists.txt w/CMakeLists.txt
+index 364f72b..2d5070d 100644
+--- i/CMakeLists.txt
++++ w/CMakeLists.txt
+@@ -7,16 +7,8 @@ project(qzdl LANGUAGES C CXX)
+ find_package(QT NAMES Qt6 Qt5 REQUIRED COMPONENTS Core Widgets)
+ find_package(Qt${QT_VERSION_MAJOR} REQUIRED COMPONENTS Core Widgets REQUIRED)
+ 
+-include(FetchContent)
+-FetchContent_Declare(
+-	inih
+-	GIT_REPOSITORY https://github.com/benhoyt/inih.git
+-	GIT_TAG r44
+-)
+-FetchContent_GetProperties(inih)
+-if (NOT inih_POPULATED)
+-	FetchContent_MakeAvailable(inih)
+-endif()
++find_package(PkgConfig)
++pkg_check_modules(INIH inih)
+ 
+ add_executable(
+ 	zdl
+@@ -46,9 +38,9 @@ add_executable(
+ 	libwad.cpp
+ 	qzdl.cpp
+ 	${PROJECT_SOURCE_DIR}/zdlconf/zdlconf.cpp
+-	${inih_SOURCE_DIR}/ini.c
+ )
+ 
+-target_include_directories(zdl PRIVATE ${PROJECT_SOURCE_DIR}/zdlconf)
+-target_include_directories(zdl PRIVATE ${inih_SOURCE_DIR})
+-target_link_libraries(zdl Qt${QT_VERSION_MAJOR}::Core Qt${QT_VERSION_MAJOR}::Widgets)
++target_include_directories(zdl PRIVATE ${PROJECT_SOURCE_DIR}/zdlconf ${inih_INCLUDE_DIR})
++target_link_libraries(zdl Qt${QT_VERSION_MAJOR}::Core Qt${QT_VERSION_MAJOR}::Widgets ${INIH_LDFLAGS})
++
++install(TARGETS zdl RUNTIME DESTINATION "bin")
diff --git a/pkgs/games/qzdl/default.nix b/pkgs/games/qzdl/default.nix
index e7cbc238d5b7..a2f0dac3a385 100644
--- a/pkgs/games/qzdl/default.nix
+++ b/pkgs/games/qzdl/default.nix
@@ -14,17 +14,17 @@
 
 stdenv.mkDerivation {
   pname = "qzdl";
-  version = "unstable-2023-04-04";
+  version = "unstable-2025-01-04";
 
   src = fetchFromGitHub {
     owner = "qbasicer";
     repo = "qzdl";
-    rev = "44aaec0182e781a3cef373e5c795c9dbd9cd61bb";
-    hash = "sha256-K/mJQb7uO2H94krWJIJtFRYd6BAe2TX1xBt6fGBb1tA=";
+    rev = "a03191777152b932b9bf15f45d439bf38e8c7679";
+    hash = "sha256-YRWJBuYY1QI/liiGw5zYFqsrK+DyvW1Lpava6CkmVnQ=";
   };
 
   patches = [
-    ./non-bundled-inih.patch
+    ./cmake.patch
   ];
 
   nativeBuildInputs = [
diff --git a/pkgs/games/qzdl/non-bundled-inih.patch b/pkgs/games/qzdl/non-bundled-inih.patch
deleted file mode 100644
index 7e47dd8c2017..000000000000
--- a/pkgs/games/qzdl/non-bundled-inih.patch
+++ /dev/null
@@ -1,36 +0,0 @@
-diff --git i/CMakeLists.txt w/CMakeLists.txt
-index 10a8fb6..dcab540 100644
---- i/CMakeLists.txt
-+++ w/CMakeLists.txt
-@@ -6,16 +6,8 @@ set(CMAKE_AUTOMOC ON)
- project(qzdl LANGUAGES C CXX)
- find_package(Qt5 COMPONENTS Core Widgets REQUIRED)
- 
--include(FetchContent)
--FetchContent_Declare(
--	inih
--	GIT_REPOSITORY https://github.com/benhoyt/inih.git
--	GIT_TAG r44
--)
--FetchContent_GetProperties(inih)
--if (NOT inih_POPULATED)
--	FetchContent_Populate(inih)
--endif()
-+find_package(PkgConfig)
-+pkg_check_modules(INIH inih)
- 
- add_executable(
- 	zdl
-@@ -45,9 +37,8 @@ add_executable(
- 	libwad.cpp
- 	qzdl.cpp
- 	${PROJECT_SOURCE_DIR}/zdlconf/zdlconf.cpp
--	${inih_SOURCE_DIR}/ini.c
- )
- 
--target_include_directories(zdl PRIVATE ${PROJECT_SOURCE_DIR}/zdlconf)
--target_include_directories(zdl PRIVATE ${inih_SOURCE_DIR})
--target_link_libraries(zdl Qt5::Core Qt5::Widgets)
-+target_include_directories(zdl PRIVATE ${PROJECT_SOURCE_DIR}/zdlconf ${INIH_INCLUDEDIR})
-+target_link_libraries(zdl Qt5::Core Qt5::Widgets ${INIH_LDFLAGS})
-+install(TARGETS zdl RUNTIME DESTINATION "bin")
