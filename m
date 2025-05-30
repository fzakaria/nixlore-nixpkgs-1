From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/74] python3Packages.symforce: look at those patches
Date: Fri, 30 May 2025 06:59:29 +0000
Message-ID: <412266.patch.0df101f1670f@nixpkgs.nixlore.dev>
In-Reply-To: <412266@nixpkgs.nixlore.dev>
References: <412266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412266/commits/0df101f1670fda69c3e769253842678be4adb8d0
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/symforce/default.nix       |  24 +++-
 .../symforce/fix-pythonpath.patch             |  13 +++
 .../python-modules/symforce/fmt-9.patch       | 109 ++++++++++++++++++
 .../symforce/latest-cmake.patch               |  44 +++++++
 .../symforce/spdlog-newer.patch               |  13 +++
 5 files changed, 199 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/development/python-modules/symforce/fix-pythonpath.patch
 create mode 100644 pkgs/development/python-modules/symforce/fmt-9.patch
 create mode 100644 pkgs/development/python-modules/symforce/latest-cmake.patch
 create mode 100644 pkgs/development/python-modules/symforce/spdlog-newer.patch

diff --git a/pkgs/development/python-modules/symforce/default.nix b/pkgs/development/python-modules/symforce/default.nix
index 2231c2f362ed..770cdd916d8d 100644
--- a/pkgs/development/python-modules/symforce/default.nix
+++ b/pkgs/development/python-modules/symforce/default.nix
@@ -10,10 +10,17 @@
   argh,
   eigen,
   catch2_3,
+  ply,
+  numpy,
+  fmt_9,
+  spdlog,
 }:
 
 # TODO: This is WIP
 # TODO: Unvendor dependencies from third_party
+let
+  fmt = fmt_9;
+in
 buildPythonPackage rec {
   pname = "symforce";
   version = "0.12.0";
@@ -26,10 +33,15 @@ buildPythonPackage rec {
     hash = "sha256-mEIszv14bHY/kCafIcXmG1h4sXQXTwVf5HhObDtm/SI=";
   };
 
-  # A band-aid fix for their band-aid fix
-  postPatch = ''
-    substituteInPlace CMakeLists.txt \
-      --replace-fail "FATAL_ERROR" "WARNING"
+  patches = [
+    ./latest-cmake.patch
+    ./fix-pythonpath.patch
+    ./fmt-9.patch
+    ./spdlog-newer.patch
+  ];
+
+  preConfigure = ''
+    export CMAKE_LIBRARY_PATH="${fmt.dev}/:$CMAKE_LIBRARY_PATH"
   '';
 
   build-system = [
@@ -43,6 +55,10 @@ buildPythonPackage rec {
     argh
     eigen
     catch2_3
+    ply
+    numpy
+    fmt
+    spdlog
   ];
 
   meta = {
diff --git a/pkgs/development/python-modules/symforce/fix-pythonpath.patch b/pkgs/development/python-modules/symforce/fix-pythonpath.patch
new file mode 100644
index 000000000000..5a349e28e624
--- /dev/null
+++ b/pkgs/development/python-modules/symforce/fix-pythonpath.patch
@@ -0,0 +1,13 @@
+diff --git a/third_party/skymarshal/cmake/skymarshal.cmake b/third_party/skymarshal/cmake/skymarshal.cmake
+index 0f797356..6ec073d6 100644
+--- a/third_party/skymarshal/cmake/skymarshal.cmake
++++ b/third_party/skymarshal/cmake/skymarshal.cmake
+@@ -88,7 +88,7 @@ function(add_skymarshal_bindings target_name bindings_dir lcmtypes_dir)
+   endif()
+ 
+   # NOTE(aaron):  Who knows if this'll work if there are spaces in the PYTHONPATH?  I don't
+-  set(SKYMARSHAL_PYTHON env PYTHONPATH=$ENV{PYTHONPATH}:${CMAKE_CURRENT_FUNCTION_LIST_DIR}/../.. ${SYMFORCE_PYTHON})
++  set(SKYMARSHAL_PYTHON env PYTHONPATH=$ENV{PYTHONPATH}:${CMAKE_CURRENT_FUNCTION_LIST_DIR}/.. ${SYMFORCE_PYTHON})
+ 
+   execute_process(
+     COMMAND ${SKYMARSHAL_PYTHON} ${CMAKE_CURRENT_FUNCTION_LIST_DIR}/parse_types.py ${lcmtypes_dir}
diff --git a/pkgs/development/python-modules/symforce/fmt-9.patch b/pkgs/development/python-modules/symforce/fmt-9.patch
new file mode 100644
index 000000000000..74c2cd17d6e1
--- /dev/null
+++ b/pkgs/development/python-modules/symforce/fmt-9.patch
@@ -0,0 +1,109 @@
+diff --git a/gen/cpp/sym/util/type_ops.h b/gen/cpp/sym/util/type_ops.h
+index b681ab85..e78113e4 100644
+--- a/gen/cpp/sym/util/type_ops.h
++++ b/gen/cpp/sym/util/type_ops.h
+@@ -8,7 +8,6 @@
+ 
+ #include <Eigen/Core>
+ #include <Eigen/SparseCore>
+-#include <fmt/ostream.h>
+ 
+ // Import all the known types.
+ #include <lcmtypes/sym/type_t.hpp>
+diff --git a/symforce/opt/CMakeLists.txt b/symforce/opt/CMakeLists.txt
+index 3c3feff3..2a42dbb8 100644
+--- a/symforce/opt/CMakeLists.txt
++++ b/symforce/opt/CMakeLists.txt
+@@ -12,7 +12,7 @@ include(FetchContent)
+ # ------------------------------------------------------------------------------
+ # fmtlib
+ 
+-find_package(fmt 8...<9 QUIET)
++find_package(fmt 8 QUIET)
+ if (NOT fmt_FOUND)
+   message(STATUS "fmt not found, adding with FetchContent")
+   function(add_fmt)
+diff --git a/symforce/opt/factor.cc b/symforce/opt/factor.cc
+index b423249c..78db61ff 100644
+--- a/symforce/opt/factor.cc
++++ b/symforce/opt/factor.cc
+@@ -6,7 +6,6 @@
+ #include "./factor.h"
+ 
+ #include <fmt/format.h>
+-#include <fmt/ostream.h>
+ #include <fmt/ranges.h>
+ 
+ #include "./assert.h"
+diff --git a/symforce/opt/internal/tic_toc.cc b/symforce/opt/internal/tic_toc.cc
+index a734695c..c84d42e7 100644
+--- a/symforce/opt/internal/tic_toc.cc
++++ b/symforce/opt/internal/tic_toc.cc
+@@ -8,7 +8,6 @@
+ #include <algorithm>
+ 
+ #include <fmt/format.h>
+-#include <fmt/ostream.h>
+ #include <spdlog/spdlog.h>
+ 
+ namespace sym {
+diff --git a/symforce/opt/tic_toc.h b/symforce/opt/tic_toc.h
+index ffeced74..1f87f201 100644
+--- a/symforce/opt/tic_toc.h
++++ b/symforce/opt/tic_toc.h
+@@ -34,7 +34,6 @@
+ 
+ #else  // if !defined(SYMFORCE_TIC_TOC_HEADER)
+ #include <fmt/format.h>
+-#include <fmt/ostream.h>
+ 
+ #include "./internal/tic_toc.h"
+ 
+diff --git a/symforce/opt/values.cc b/symforce/opt/values.cc
+index 5f2a67f1..1cb663da 100644
+--- a/symforce/opt/values.cc
++++ b/symforce/opt/values.cc
+@@ -6,7 +6,6 @@
+ #include "./values.h"
+ 
+ #include <fmt/format.h>
+-#include <fmt/ostream.h>
+ 
+ #include "./assert.h"
+ 
+diff --git a/symforce/pybind/cc_factor.cc b/symforce/pybind/cc_factor.cc
+index 910649c3..2ea5dbf5 100644
+--- a/symforce/pybind/cc_factor.cc
++++ b/symforce/pybind/cc_factor.cc
+@@ -10,7 +10,6 @@
+ 
+ #include <Eigen/Core>
+ #include <fmt/format.h>
+-#include <fmt/ostream.h>
+ #include <pybind11/eigen.h>
+ #include <pybind11/functional.h>
+ #include <pybind11/pybind11.h>
+diff --git a/symforce/pybind/cc_key.cc b/symforce/pybind/cc_key.cc
+index d6ca564f..a3566194 100644
+--- a/symforce/pybind/cc_key.cc
++++ b/symforce/pybind/cc_key.cc
+@@ -6,7 +6,6 @@
+ #include "./cc_key.h"
+ 
+ #include <fmt/format.h>
+-#include <fmt/ostream.h>
+ 
+ #include <symforce/opt/key.h>
+ 
+diff --git a/symforce/pybind/cc_values.cc b/symforce/pybind/cc_values.cc
+index 5258047f..151d7614 100644
+--- a/symforce/pybind/cc_values.cc
++++ b/symforce/pybind/cc_values.cc
+@@ -11,7 +11,6 @@
+ 
+ #include <Eigen/Core>
+ #include <fmt/format.h>
+-#include <fmt/ostream.h>
+ #include <pybind11/eigen.h>
+ #include <pybind11/pybind11.h>
+ #include <pybind11/stl.h>
diff --git a/pkgs/development/python-modules/symforce/latest-cmake.patch b/pkgs/development/python-modules/symforce/latest-cmake.patch
new file mode 100644
index 000000000000..ee61080a6b26
--- /dev/null
+++ b/pkgs/development/python-modules/symforce/latest-cmake.patch
@@ -0,0 +1,44 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index bbacd229..773738bd 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -8,12 +8,6 @@
+ # be the maximum tested CMake version, matching requirements/dev_py38.txt
+ cmake_minimum_required(VERSION 3.19...3.25)
+ 
+-if(CMAKE_VERSION VERSION_GREATER_EQUAL 3.27)
+-  message(FATAL_ERROR
+-    "SymForce does not support CMake >=3.27: https://github.com/symforce-org/symforce/issues/356"
+-    )
+-endif()
+-
+ project(symforce)
+ 
+ set(CMAKE_CXX_STANDARD 17)
+@@ -369,6 +363,7 @@ if(SYMFORCE_BUILD_SYMENGINE)
+                -DCMAKE_OSX_ARCHITECTURES=${CMAKE_OSX_ARCHITECTURES}
+                -DCMAKE_POLICY_DEFAULT_CMP0074=NEW
+                -DCMAKE_PREFIX_PATH=${EXTERNAL_PREFIX_PATH}
++    UPDATE_COMMAND ${CMAKE_COMMAND} -E echo "No update step"
+   )
+ 
+   # ------------------------------------------------------------------------------
+@@ -393,6 +388,7 @@ if(SYMFORCE_BUILD_SYMENGINE)
+         install
+         --prefix ${SYMFORCE_SYMENGINE_INSTALL_PREFIX}
+         --define CMAKE_OSX_ARCHITECTURES=${CMAKE_OSX_ARCHITECTURES}
++    UPDATE_COMMAND ${CMAKE_COMMAND} -E echo "No update step"
+   )
+ 
+   # Rebuild symengine[py] on changed files
+diff --git a/third_party/skymarshal/cmake/parse_types.py b/third_party/skymarshal/cmake/parse_types.py
+index 978e6daa..31eb2ddb 100644
+--- a/third_party/skymarshal/cmake/parse_types.py
++++ b/third_party/skymarshal/cmake/parse_types.py
+@@ -1,6 +1,5 @@
+ import argh
+ 
+-
+ def main(lcmtypes_dir: str) -> None:
+     import skymarshal.package_map
+ 
diff --git a/pkgs/development/python-modules/symforce/spdlog-newer.patch b/pkgs/development/python-modules/symforce/spdlog-newer.patch
new file mode 100644
index 000000000000..237cc309f165
--- /dev/null
+++ b/pkgs/development/python-modules/symforce/spdlog-newer.patch
@@ -0,0 +1,13 @@
+diff --git a/symforce/opt/CMakeLists.txt b/symforce/opt/CMakeLists.txt
+index 2a42dbb8..7aa07633 100644
+--- a/symforce/opt/CMakeLists.txt
++++ b/symforce/opt/CMakeLists.txt
+@@ -34,7 +34,7 @@ endif()
+ # ------------------------------------------------------------------------------
+ # spdlog
+ 
+-find_package(spdlog 1.9...<1.11 QUIET)
++find_package(spdlog 1.9 QUIET)
+ if (NOT spdlog_FOUND)
+   message(STATUS "spdlog not found, adding with FetchContent")
+   function(add_spdlog)
