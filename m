From: "Lach" <iam@lach.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.pybgcode: init at 2025-02-19
Date: Mon, 17 Mar 2025 07:33:39 +0000
Message-ID: <390591.patch.4c8f16320891@nixpkgs.nixlore.dev>
In-Reply-To: <390591@nixpkgs.nixlore.dev>
References: <390591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390591/commits/4c8f163208917aeeb813b789335434193206c13b
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Lach <iam@lach.pw>
---
 ...build-update-py-build-cmake-to-0.4.2.patch | 67 +++++++++++++++++++
 .../python-modules/pybgcode/default.nix       | 33 +++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 102 insertions(+)
 create mode 100644 pkgs/development/python-modules/pybgcode/0001-build-update-py-build-cmake-to-0.4.2.patch
 create mode 100644 pkgs/development/python-modules/pybgcode/default.nix

diff --git a/pkgs/development/python-modules/pybgcode/0001-build-update-py-build-cmake-to-0.4.2.patch b/pkgs/development/python-modules/pybgcode/0001-build-update-py-build-cmake-to-0.4.2.patch
new file mode 100644
index 000000000000..384ab2f9c856
--- /dev/null
+++ b/pkgs/development/python-modules/pybgcode/0001-build-update-py-build-cmake-to-0.4.2.patch
@@ -0,0 +1,67 @@
+From d7a608f82d902acdf0756422d6171c9fb1f935b1 Mon Sep 17 00:00:00 2001
+From: Lach <iam@lach.pw>
+Date: Sun, 16 Mar 2025 19:57:27 +0100
+Subject: [PATCH] build: update py-build-cmake to 0.4.2
+
+Signed-off-by: Lach <iam@lach.pw>
+---
+ pybgcode/CMakeLists.txt | 12 ++++++------
+ pyproject.toml          |  2 +-
+ 2 files changed, 7 insertions(+), 7 deletions(-)
+
+diff --git a/pybgcode/CMakeLists.txt b/pybgcode/CMakeLists.txt
+index abfa3d9..f2fea43 100644
+--- a/pybgcode/CMakeLists.txt
++++ b/pybgcode/CMakeLists.txt
+@@ -30,10 +30,10 @@ set(PY_VERSION_SUFFIX "")
+ set(PY_FULL_VERSION ${PROJECT_VERSION}${PY_VERSION_SUFFIX})
+ 
+ # Make sure that the Python and CMake versions match
+-if (DEFINED PY_BUILD_CMAKE_PACKAGE_VERSION)
+-    if (NOT "${PY_BUILD_CMAKE_PACKAGE_VERSION}" MATCHES "^${PY_FULL_VERSION}$")
++if (DEFINED PY_BUILD_CMAKE_PROJECT_VERSION)
++    if (NOT "${PY_BUILD_CMAKE_PROJECT_VERSION}" MATCHES "^${PY_FULL_VERSION}$")
+         message(FATAL_ERROR "Version number does not match "
+-                             "(${PY_BUILD_CMAKE_PACKAGE_VERSION} - ${PY_FULL_VERSION}).")
++                             "(${PY_BUILD_CMAKE_PROJECT_VERSION} - ${PY_FULL_VERSION}).")
+     endif()
+ endif()
+ 
+@@ -58,18 +58,18 @@ if (CMAKE_SYSTEM_NAME MATCHES "Linux")
+     target_link_options(_bgcode PRIVATE "LINKER:--exclude-libs,ALL")
+ endif()
+ 
+-if (PY_BUILD_CMAKE_MODULE_NAME)
++if (PY_BUILD_CMAKE_IMPORT_NAME)
+     # Install the Python module
+     install(TARGETS _bgcode
+             EXCLUDE_FROM_ALL
+             COMPONENT python_modules
+-            DESTINATION ${PY_BUILD_CMAKE_MODULE_NAME})
++            DESTINATION ${PY_BUILD_CMAKE_IMPORT_NAME})
+     # Install the debug file for the Python module (Windows only)
+     if (WIN32)
+         install(FILES $<TARGET_PDB_FILE:_bgcode>
+                 EXCLUDE_FROM_ALL
+                 COMPONENT python_modules
+-                DESTINATION ${PY_BUILD_CMAKE_MODULE_NAME}
++                DESTINATION ${PY_BUILD_CMAKE_IMPORT_NAME}
+                 OPTIONAL)
+     endif()
+ endif ()
+diff --git a/pyproject.toml b/pyproject.toml
+index 1a93b3b..d471059 100644
+--- a/pyproject.toml
++++ b/pyproject.toml
+@@ -19,7 +19,7 @@ requires-python = ">=3.7"
+ "Bug Tracker" = "https://github.com/prusa3d/libbgcode/issues"
+ 
+ [build-system]
+-requires = ["py-build-cmake~=0.1.8", "pytest"]
++requires = ["py-build-cmake~=0.4.2", "pytest"]
+ build-backend = "py_build_cmake.build"
+ 
+ [tool.py-build-cmake.module] # Where to find the Python module to package
+-- 
+2.48.1
+
diff --git a/pkgs/development/python-modules/pybgcode/default.nix b/pkgs/development/python-modules/pybgcode/default.nix
new file mode 100644
index 000000000000..9c5310781f24
--- /dev/null
+++ b/pkgs/development/python-modules/pybgcode/default.nix
@@ -0,0 +1,33 @@
+{boost, cmake, heatshrink, libbgcode, buildPythonPackage, zlib, pybind11, py-build-cmake, pytest, git }:
+
+buildPythonPackage {
+  inherit (libbgcode) version src meta buildInputs;
+  pname = "pybgcode";
+  pyproject = true;
+
+  dontUseCmakeConfigure = true;
+  patches = [
+    ./0001-build-update-py-build-cmake-to-0.4.2.patch
+  ];
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail \
+        "options = { \"PyBGCode_LINK_SYSTEM_LIBBGCODE\" = \"off\" }" \
+        "options = { \"PyBGCode_LINK_SYSTEM_LIBBGCODE\" = \"on\", \"LibBGCode_BUILD_DEPS\" = \"off\" }"
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    git
+  ];
+
+  build-system = [
+    py-build-cmake
+    pytest
+  ];
+
+  propagatedBuildInputs = [
+    libbgcode
+    pybind11
+  ];
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0869cf928eb0..ce5873e3631a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10622,6 +10622,8 @@ self: super: with self; {
 
   pybars3 = callPackage ../development/python-modules/pybars3 { };
 
+  pybgcode = callPackage ../development/python-modules/pybgcode { };
+
   pyembroidery = callPackage ../development/python-modules/pyembroidery { };
 
   pymeta3 = callPackage ../development/python-modules/pymeta3 { };
