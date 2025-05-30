From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/74] ulog_cpp: init at 0-unstable-2025-03-18
Date: Fri, 30 May 2025 06:59:20 +0000
Message-ID: <412266.patch.6adcc1d57250@nixpkgs.nixlore.dev>
In-Reply-To: <412266@nixpkgs.nixlore.dev>
References: <412266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412266/commits/6adcc1d57250bdfe089543b7a1add1eec18be0c1
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ul/ulog-cpp/package.nix          | 58 +++++++++++++++++++
 pkgs/by-name/ul/ulog-cpp/system-doctest.patch | 41 +++++++++++++
 pkgs/by-name/ul/ulog-cpp/ulog_cpp.cmake       |  8 +++
 3 files changed, 107 insertions(+)
 create mode 100644 pkgs/by-name/ul/ulog-cpp/package.nix
 create mode 100644 pkgs/by-name/ul/ulog-cpp/system-doctest.patch
 create mode 100644 pkgs/by-name/ul/ulog-cpp/ulog_cpp.cmake

diff --git a/pkgs/by-name/ul/ulog-cpp/package.nix b/pkgs/by-name/ul/ulog-cpp/package.nix
new file mode 100644
index 000000000000..24544829662f
--- /dev/null
+++ b/pkgs/by-name/ul/ulog-cpp/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  doctest,
+  nix-update-script,
+}:
+
+# TODO:
+#  * Upstream Patche
+#  * Upstream cmake file
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ulog-cpp";
+  version = "0-unstable-2025-03-18";
+
+  src = fetchFromGitHub {
+    owner = "PX4";
+    repo = "ulog_cpp";
+    rev = "eaac352b04501a49550fe6bcf02487b818c58f84";
+    hash = "sha256-KNnZNiEDvBGUWsxUEEJhqBvZ5BiwQshImHyOfETltuM=";
+  };
+  customCmakeFile = ./ulog_cpp.cmake;
+
+  patches = [
+    ./system-doctest.patch
+  ];
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [ doctest ];
+
+  cmakeFlage = [ (lib.cmakeBool "MAIN_PROJECT" true)];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 ${finalAttrs.customCmakeFile} $out/lib/cmake/ulog_cpp/ulog_cpp.cmake
+    install -Dm644 ./ulog_cpp/libulog_cpp.a $out/lib/libulog_cpp.a
+    install -Dm755 ./ulog_writer $out/bin/ulog_writer
+    install -Dm755 ./ulog_info $out/bin/ulog_info
+    install -Dm755 ./ulog_data $out/bin/ulog_data
+    for header in $(find ../ulog_cpp -type f -name "*.hpp"); do
+      install -Dm644 "$header" $out/include/$(basename "$header")
+    done
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "C++ library for reading and writing ULog files";
+    homepage = "https://github.com/PX4/ulog_cpp";
+    platforms = lib.platforms.all;
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ pandapip1 ];
+  };
+})
\ No newline at end of file
diff --git a/pkgs/by-name/ul/ulog-cpp/system-doctest.patch b/pkgs/by-name/ul/ulog-cpp/system-doctest.patch
new file mode 100644
index 000000000000..2cc6df7f617c
--- /dev/null
+++ b/pkgs/by-name/ul/ulog-cpp/system-doctest.patch
@@ -0,0 +1,41 @@
+From 87cf98a4d7512c7ccd5d76d1b218997bdf3122f1 Mon Sep 17 00:00:00 2001
+From: Gavin John <gavinnjohn@gmail.com>
+Date: Thu, 29 May 2025 22:52:53 -0700
+Subject: [PATCH] Use system doctest if available
+
+---
+ test/CMakeLists.txt | 20 +++++++++++---------
+ 1 file changed, 11 insertions(+), 9 deletions(-)
+
+diff --git a/test/CMakeLists.txt b/test/CMakeLists.txt
+index 17f7527..c3f1401 100644
+--- a/test/CMakeLists.txt
++++ b/test/CMakeLists.txt
+@@ -7,16 +7,18 @@ set(SYSTEM_ARG SYSTEM)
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
+-
+-FetchContent_MakeAvailable(DocTest)
+ 
++find_package(doctest CONFIG)
++
++if(NOT doctest_FOUND)
++    include(FetchContent)
++    FetchContent_Declare(
++        doctest
++        GIT_REPOSITORY "https://github.com/doctest/doctest.git"
++        GIT_TAG "v2.4.11"
++    )
++    FetchContent_MakeAvailable(doctest)
++endif()
+ 
+ add_executable(tests
+     main.cpp
diff --git a/pkgs/by-name/ul/ulog-cpp/ulog_cpp.cmake b/pkgs/by-name/ul/ulog-cpp/ulog_cpp.cmake
new file mode 100644
index 000000000000..288dc7ced804
--- /dev/null
+++ b/pkgs/by-name/ul/ulog-cpp/ulog_cpp.cmake
@@ -0,0 +1,8 @@
+set(ulog_cpp_LIBRARIES "${CMAKE_CURRENT_LIST_DIR}/../../lib/libulog_cpp.a")
+set(ulog_cpp_INCLUDE_DIRS "${CMAKE_CURRENT_LIST_DIR}/../../include")
+
+add_library(ulog_cpp::ulog_cpp STATIC IMPORTED ALIAS ulog_cpp)
+set_target_properties(ulog_cpp::ulog_cpp PROPERTIES
+    IMPORTED_LOCATION "${ulog_cpp_LIBRARY}"
+    INTERFACE_INCLUDE_DIRECTORIES "${ulog_cpp_INCLUDE_DIR}"
+)
