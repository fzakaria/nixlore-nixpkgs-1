From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] taskflow: move to pkgs/by-name
Date: Tue, 15 Oct 2024 05:01:35 +0000
Message-ID: <348681.patch.4631e519a8d1@nixpkgs.nixlore.dev>
In-Reply-To: <348681@nixpkgs.nixlore.dev>
References: <348681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348681/commits/4631e519a8d18c2ee67650c9ec2af6bcdb00cc59
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/taskflow/package.nix          | 52 +++++++++++++++++++
 .../ta/taskflow/unvendor-doctest.patch        | 21 ++++++++
 .../libraries/taskflow/default.nix            | 52 -------------------
 .../libraries/taskflow/unvendor-doctest.patch | 21 --------
 pkgs/top-level/all-packages.nix               |  2 -
 5 files changed, 73 insertions(+), 75 deletions(-)
 create mode 100644 pkgs/by-name/ta/taskflow/package.nix
 create mode 100644 pkgs/by-name/ta/taskflow/unvendor-doctest.patch
 delete mode 100644 pkgs/development/libraries/taskflow/default.nix
 delete mode 100644 pkgs/development/libraries/taskflow/unvendor-doctest.patch

diff --git a/pkgs/by-name/ta/taskflow/package.nix b/pkgs/by-name/ta/taskflow/package.nix
new file mode 100644
index 000000000000..1a110fe0885a
--- /dev/null
+++ b/pkgs/by-name/ta/taskflow/package.nix
@@ -0,0 +1,52 @@
+{
+  cmake,
+  doctest,
+  fetchFromGitHub,
+  lib,
+  replaceVars,
+  stdenv,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "taskflow";
+  version = "3.8.0";
+
+  src = fetchFromGitHub {
+    owner = "taskflow";
+    repo = "taskflow";
+    rev = "v${version}";
+    hash = "sha256-gim1QQKtzMXz8BmNg5YeN4mcveiid5MrS8IrTaTtZ1Y=";
+  };
+
+  patches = [
+    (replaceVars ./unvendor-doctest.patch {
+      inherit doctest;
+    })
+  ];
+
+  postPatch = ''
+    rm -r 3rd-party
+
+    # tries to use x86 intrinsics on aarch64-darwin
+    sed -i '/^#if __has_include (<immintrin\.h>)/,/^#endif/d' taskflow/utility/os.hpp
+  '';
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  doCheck = true;
+
+  meta = {
+    description = "General-purpose Parallel and Heterogeneous Task Programming System";
+    homepage = "https://taskflow.github.io/";
+    changelog =
+      let
+        release = lib.replaceStrings [ "." ] [ "-" ] version;
+      in
+      "https://taskflow.github.io/taskflow/release-${release}.html";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ dotlambda ];
+  };
+}
diff --git a/pkgs/by-name/ta/taskflow/unvendor-doctest.patch b/pkgs/by-name/ta/taskflow/unvendor-doctest.patch
new file mode 100644
index 000000000000..2caea7fe4613
--- /dev/null
+++ b/pkgs/by-name/ta/taskflow/unvendor-doctest.patch
@@ -0,0 +1,21 @@
+diff --git a/unittests/CMakeLists.txt b/unittests/CMakeLists.txt
+index c1fef333..eaf387ea 100644
+--- a/unittests/CMakeLists.txt
++++ b/unittests/CMakeLists.txt
+@@ -1,6 +1,6 @@
+ enable_testing()
+ 
+-include(${TF_3RD_PARTY_DIR}/doctest/doctest.cmake)
++include(@doctest@/lib/cmake/doctest/doctest.cmake)
+ 
+ list(APPEND TF_UNITTESTS 
+   test_utility 
+@@ -44,7 +44,7 @@ endif()
+ foreach(unittest IN LISTS TF_UNITTESTS)
+   add_executable(${unittest} ${unittest}.cpp)
+   target_link_libraries(${unittest} ${PROJECT_NAME} ${ATOMIC_LIBRARY} tf::default_settings)
+-  target_include_directories(${unittest} PRIVATE ${TF_3RD_PARTY_DIR}/doctest)
++  target_include_directories(${unittest} PRIVATE @doctest@/include/doctest)
+   doctest_discover_tests(${unittest})
+ endforeach()
+ 
diff --git a/pkgs/development/libraries/taskflow/default.nix b/pkgs/development/libraries/taskflow/default.nix
deleted file mode 100644
index 1a110fe0885a..000000000000
--- a/pkgs/development/libraries/taskflow/default.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{
-  cmake,
-  doctest,
-  fetchFromGitHub,
-  lib,
-  replaceVars,
-  stdenv,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "taskflow";
-  version = "3.8.0";
-
-  src = fetchFromGitHub {
-    owner = "taskflow";
-    repo = "taskflow";
-    rev = "v${version}";
-    hash = "sha256-gim1QQKtzMXz8BmNg5YeN4mcveiid5MrS8IrTaTtZ1Y=";
-  };
-
-  patches = [
-    (replaceVars ./unvendor-doctest.patch {
-      inherit doctest;
-    })
-  ];
-
-  postPatch = ''
-    rm -r 3rd-party
-
-    # tries to use x86 intrinsics on aarch64-darwin
-    sed -i '/^#if __has_include (<immintrin\.h>)/,/^#endif/d' taskflow/utility/os.hpp
-  '';
-
-  nativeBuildInputs = [
-    cmake
-  ];
-
-  doCheck = true;
-
-  meta = {
-    description = "General-purpose Parallel and Heterogeneous Task Programming System";
-    homepage = "https://taskflow.github.io/";
-    changelog =
-      let
-        release = lib.replaceStrings [ "." ] [ "-" ] version;
-      in
-      "https://taskflow.github.io/taskflow/release-${release}.html";
-    license = lib.licenses.mit;
-    platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ dotlambda ];
-  };
-}
diff --git a/pkgs/development/libraries/taskflow/unvendor-doctest.patch b/pkgs/development/libraries/taskflow/unvendor-doctest.patch
deleted file mode 100644
index 2caea7fe4613..000000000000
--- a/pkgs/development/libraries/taskflow/unvendor-doctest.patch
+++ /dev/null
@@ -1,21 +0,0 @@
-diff --git a/unittests/CMakeLists.txt b/unittests/CMakeLists.txt
-index c1fef333..eaf387ea 100644
---- a/unittests/CMakeLists.txt
-+++ b/unittests/CMakeLists.txt
-@@ -1,6 +1,6 @@
- enable_testing()
- 
--include(${TF_3RD_PARTY_DIR}/doctest/doctest.cmake)
-+include(@doctest@/lib/cmake/doctest/doctest.cmake)
- 
- list(APPEND TF_UNITTESTS 
-   test_utility 
-@@ -44,7 +44,7 @@ endif()
- foreach(unittest IN LISTS TF_UNITTESTS)
-   add_executable(${unittest} ${unittest}.cpp)
-   target_link_libraries(${unittest} ${PROJECT_NAME} ${ATOMIC_LIBRARY} tf::default_settings)
--  target_include_directories(${unittest} PRIVATE ${TF_3RD_PARTY_DIR}/doctest)
-+  target_include_directories(${unittest} PRIVATE @doctest@/include/doctest)
-   doctest_discover_tests(${unittest})
- endforeach()
- 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a0b24c7f13ef..3e712edc4732 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23233,8 +23233,6 @@ with pkgs;
 
   tagparser = callPackage ../development/libraries/tagparser { };
 
-  taskflow = callPackage ../development/libraries/taskflow { };
-
   tclap = tclap_1_2;
 
   tclap_1_2 = callPackage ../development/libraries/tclap/1.2.nix { };
