From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/74] python3Packages.symforce: fix fmt 9/Eigen formatter compat, add deps
Date: Fri, 30 May 2025 06:59:56 +0000
Message-ID: <412266.patch.2c3db36abb6e@nixpkgs.nixlore.dev>
In-Reply-To: <412266@nixpkgs.nixlore.dev>
References: <412266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412266/commits/2c3db36abb6e12b152438ab46fbbd14433d8c635
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- fmt-9.patch: full rewrite of the fmt-9 compatibility patch. fmt 9
  only auto-formats a type via its operator<< when the (off-by-default)
  FMT_DEPRECATED_OSTREAM macro is defined, so every symforce/Eigen type
  that relies on operator<< now needs an explicit
  fmt::formatter<T> : fmt::ostream_formatter opt-in; added a new
  symforce/opt/internal/fmt_formatters.h providing that opt-in for every
  affected type. Separately, fmt 9's <fmt/ranges.h> range auto-detection
  wrongly treats non-vector Eigen matrix types as ranges (their
  begin()/end() are declared but aliased to void for non-vector shapes),
  hard-erroring when it tries to dereference that void result; giving
  those matrix types their own full fmt::formatter specialization
  sidesteps the broken range detection, since an explicit specialization
  always wins over fmt/ranges.h's partial one.
- latest-cmake.patch: drop its two CMakeLists.txt hunks (the CMake
  >=3.27 FATAL_ERROR removal and the symengine ExternalProject_Add
  UPDATE_COMMAND additions) - verified against the actual pinned
  v0.12.0 tag that neither applies any more (upstream's own
  CMakeLists.txt already supports CMake up to 4.0 and already has
  those UPDATE_COMMAND lines), so keep only the still-needed
  third_party/skymarshal/cmake/parse_types.py hunk.
- Drop fix-pythonpath.patch: its fix is already present verbatim in
  the pinned v0.12.0 tag, so the patch no longer has anything to do.
- setup.py's own declared build dependency ("cython>=3,<3.1.0") predates
  this nixpkgs' cython; loosen it via postPatch instead of pinning
  cython backward.
- Add gmp (linked by the vendored third_party/symengine subbuild,
  whose default INTEGER_CLASS is gmp) and skymarshal (now a real
  nixpkgs package rather than built from the vendored
  third_party/skymarshal copy) as dependencies/build-system inputs.
- Add pybind11_DIR in preConfigure, since symforce/pybind's bare
  find_package(pybind11) can't find pybind11's CMake config (it lives
  under site-packages, not lib/cmake) without it, and would otherwise
  fall back to a sandbox-incompatible FetchContent.
- Set dontUseCmakeConfigure: setup.py drives cmake internally via a
  legacy (non-pyproject) build; letting cmake's setup hook take over
  configurePhase instead leaves the build stuck inside the throwaway
  build/ directory it cd's into.

Verified all three remaining patches (latest-cmake.patch, fmt-9.patch,
spdlog-newer.patch) apply cleanly in sequence against the actual
pinned v0.12.0 source tree, and that both postPatch substitutions
(setup.py's cython bound, symforce/opt/CMakeLists.txt's add_metis)
match real content in that tree.

Assisted-By: Claude Sonnet 5 <noreply@anthropic.com>
---
 .../python-modules/symforce/default.nix       |  36 +-
 .../symforce/fix-pythonpath.patch             |  13 -
 .../python-modules/symforce/fmt-9.patch       | 327 +++++++++++++++---
 .../symforce/latest-cmake.patch               |  33 --
 4 files changed, 308 insertions(+), 101 deletions(-)
 delete mode 100644 pkgs/development/python-modules/symforce/fix-pythonpath.patch

diff --git a/pkgs/development/python-modules/symforce/default.nix b/pkgs/development/python-modules/symforce/default.nix
index 9248a809d44d..b625b47c976f 100644
--- a/pkgs/development/python-modules/symforce/default.nix
+++ b/pkgs/development/python-modules/symforce/default.nix
@@ -16,6 +16,10 @@
   spdlog,
   tl-optional,
   metis,
+  pybind11,
+  cython,
+  skymarshal,
+  gmp,
 }:
 
 # TODO: This is WIP
@@ -36,24 +40,48 @@ buildPythonPackage rec {
   };
 
   postPatch = ''
+    # setup.py's own declared build-dependency bound ("cython>=3,<3.1.0")
+    # predates this nixpkgs' cython; use whatever's actually packaged instead
+    # of pinning backward to satisfy a stale upper bound.
+    substituteInPlace setup.py \
+      --replace-fail '"cython>=3,<3.1.0"' '"cython>=3"'
+
     substituteInPlace symforce/opt/CMakeLists.txt \
       --replace-fail 'function(add_metis)' \
       'function(add_metis)
         find_package(METIS REQUIRED)
-        target_link_libraries(''${TARGET} PRIVATE METIS::METIS)
+        # Downstream (e.g. symforce_cholesky below) links against a plain
+        # "metis" target, matching the name METIS'"'"'s own CMakeLists.txt
+        # gives it when built via the FetchContent path this replaces; alias
+        # that name to the METIS::METIS imported target find_package() gives
+        # us so the rest of this file does not need to change.
+        add_library(metis ALIAS METIS::METIS)
       endfunction()
       function(hacky_mchackface)'
   '';
 
   patches = [
     ./latest-cmake.patch
-    ./fix-pythonpath.patch
     ./fmt-9.patch
     ./spdlog-newer.patch
   ];
 
+  # setup.py drives its own cmake invocation internally (there's no
+  # pyproject.toml [build-system], so this is a plain legacy setup.py build);
+  # letting cmake's setup hook take over configurePhase instead just leaves
+  # the build stuck inside the throwaway build/ dir it cd's into, breaking
+  # the subsequent pypa build step.
+  dontUseCmakeConfigure = true;
+
   preConfigure = ''
     export CMAKE_LIBRARY_PATH="${fmt.dev}/:$CMAKE_LIBRARY_PATH"
+    # symforce/pybind/CMakeLists.txt does a bare find_package(pybind11 ...),
+    # falling back to FetchContent (blocked in the sandbox) if that fails.
+    # pybind11's own CMake config isn't under a standard find_package search
+    # path (it lives under the Python package's site-packages, not
+    # lib/cmake), so point at it directly the same way pybind11's own docs
+    # recommend doing via pybind11.get_cmake_dir().
+    export pybind11_DIR="${pybind11}/${pybind11.pythonModule.sitePackages}/pybind11/share/cmake/pybind11"
   '';
 
   build-system = [
@@ -62,6 +90,9 @@ buildPythonPackage rec {
     pip
     setuptools-scm
     git # TODO: Upstream patch that also catches FileNotFoundError when git not installed
+    pybind11
+    cython
+    skymarshal
   ];
   dependencies = [
     argh
@@ -72,6 +103,7 @@ buildPythonPackage rec {
     fmt
     spdlog
     tl-optional
+    gmp # linked by the vendored third_party/symengine subbuild
     metis
   ];
 
diff --git a/pkgs/development/python-modules/symforce/fix-pythonpath.patch b/pkgs/development/python-modules/symforce/fix-pythonpath.patch
deleted file mode 100644
index 5a349e28e624..000000000000
--- a/pkgs/development/python-modules/symforce/fix-pythonpath.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/third_party/skymarshal/cmake/skymarshal.cmake b/third_party/skymarshal/cmake/skymarshal.cmake
-index 0f797356..6ec073d6 100644
---- a/third_party/skymarshal/cmake/skymarshal.cmake
-+++ b/third_party/skymarshal/cmake/skymarshal.cmake
-@@ -88,7 +88,7 @@ function(add_skymarshal_bindings target_name bindings_dir lcmtypes_dir)
-   endif()
- 
-   # NOTE(aaron):  Who knows if this'll work if there are spaces in the PYTHONPATH?  I don't
--  set(SKYMARSHAL_PYTHON env PYTHONPATH=$ENV{PYTHONPATH}:${CMAKE_CURRENT_FUNCTION_LIST_DIR}/../.. ${SYMFORCE_PYTHON})
-+  set(SKYMARSHAL_PYTHON env PYTHONPATH=$ENV{PYTHONPATH}:${CMAKE_CURRENT_FUNCTION_LIST_DIR}/.. ${SYMFORCE_PYTHON})
- 
-   execute_process(
-     COMMAND ${SKYMARSHAL_PYTHON} ${CMAKE_CURRENT_FUNCTION_LIST_DIR}/parse_types.py ${lcmtypes_dir}
diff --git a/pkgs/development/python-modules/symforce/fmt-9.patch b/pkgs/development/python-modules/symforce/fmt-9.patch
index 74c2cd17d6e1..325b9e6f1f21 100644
--- a/pkgs/development/python-modules/symforce/fmt-9.patch
+++ b/pkgs/development/python-modules/symforce/fmt-9.patch
@@ -1,17 +1,23 @@
 diff --git a/gen/cpp/sym/util/type_ops.h b/gen/cpp/sym/util/type_ops.h
-index b681ab85..e78113e4 100644
+index b681ab8..e801e7b 100644
 --- a/gen/cpp/sym/util/type_ops.h
 +++ b/gen/cpp/sym/util/type_ops.h
-@@ -8,7 +8,6 @@
+@@ -30,6 +30,13 @@
+ #include <sym/util/typedefs.h>
+ #include <symforce/opt/assert.h>
  
- #include <Eigen/Core>
- #include <Eigen/SparseCore>
--#include <fmt/ostream.h>
++// fmt 9 only auto-formats a type via its `operator<<` when FMT_DEPRECATED_OSTREAM is defined
++// (which it isn't here), so `type_t` (a plain LCM-generated enum wrapper with its own
++// `operator<<`, no `fmt::formatter<type_t>` of its own) needs an explicit opt-in; see the big
++// comment in symforce/opt/internal/fmt_formatters.h for the full story.
++template <>
++struct fmt::formatter<sym::type_t> : fmt::ostream_formatter {};
++
+ namespace sym {
  
- // Import all the known types.
- #include <lcmtypes/sym/type_t.hpp>
+ template <typename T>
 diff --git a/symforce/opt/CMakeLists.txt b/symforce/opt/CMakeLists.txt
-index 3c3feff3..2a42dbb8 100644
+index 1c15557..5d4e1ad 100644
 --- a/symforce/opt/CMakeLists.txt
 +++ b/symforce/opt/CMakeLists.txt
 @@ -12,7 +12,7 @@ include(FetchContent)
@@ -23,35 +29,250 @@ index 3c3feff3..2a42dbb8 100644
  if (NOT fmt_FOUND)
    message(STATUS "fmt not found, adding with FetchContent")
    function(add_fmt)
+diff --git a/symforce/opt/dump_graph.h b/symforce/opt/dump_graph.h
+index 420dcfa..ca95840 100644
+--- a/symforce/opt/dump_graph.h
++++ b/symforce/opt/dump_graph.h
+@@ -9,8 +9,10 @@
+ #include <vector>
+ 
+ #include <fmt/format.h>
++#include <fmt/ostream.h>
+ 
+ #include "./factor.h"
++#include "./internal/fmt_formatters.h"
+ #include "./key.h"
+ 
+ namespace sym {
 diff --git a/symforce/opt/factor.cc b/symforce/opt/factor.cc
-index b423249c..78db61ff 100644
+index c8b34b6..9cdf117 100644
 --- a/symforce/opt/factor.cc
 +++ b/symforce/opt/factor.cc
-@@ -6,7 +6,6 @@
- #include "./factor.h"
- 
- #include <fmt/format.h>
--#include <fmt/ostream.h>
- #include <fmt/ranges.h>
+@@ -11,6 +11,7 @@
  
  #include "./assert.h"
-diff --git a/symforce/opt/internal/tic_toc.cc b/symforce/opt/internal/tic_toc.cc
-index a734695c..c84d42e7 100644
---- a/symforce/opt/internal/tic_toc.cc
-+++ b/symforce/opt/internal/tic_toc.cc
-@@ -8,7 +8,6 @@
- #include <algorithm>
+ #include "./internal/factor_utils.h"
++#include "./internal/fmt_formatters.h"
  
- #include <fmt/format.h>
--#include <fmt/ostream.h>
- #include <spdlog/spdlog.h>
+ namespace sym {
+ 
+diff --git a/symforce/opt/internal/derivative_checker.h b/symforce/opt/internal/derivative_checker.h
+index e071ed0..ea2cba0 100644
+--- a/symforce/opt/internal/derivative_checker.h
++++ b/symforce/opt/internal/derivative_checker.h
+@@ -65,7 +65,7 @@ bool CheckDerivatives(LinearizerType& linearizer, const Values<Scalar>& values,
+             "Numerical Jacobian:\n{}\n"
+             "Additive Difference:\n{}",
+             linearization.jacobian, numerical_jacobian,
+-            linearization.jacobian - numerical_jacobian);
++            MatrixX<Scalar>(linearization.jacobian - numerical_jacobian));
+       }
+ 
+       success = false;
+@@ -88,7 +88,8 @@ bool CheckDerivatives(LinearizerType& linearizer, const Values<Scalar>& values,
+             "Symbolic (sym::Linearizer) Hessian:\n{}\n"
+             "Numerical (J^T * J) Hessian:\n{}\n"
+             "Additive Difference:\n{}",
+-            full_hessian, numerical_hessian, full_hessian - numerical_hessian);
++            full_hessian, numerical_hessian,
++            MatrixX<Scalar>(full_hessian - numerical_hessian));
+       }
+ 
+       success = false;
+diff --git a/symforce/opt/internal/fmt_formatters.h b/symforce/opt/internal/fmt_formatters.h
+new file mode 100644
+index 0000000..e537d66
+--- /dev/null
++++ b/symforce/opt/internal/fmt_formatters.h
+@@ -0,0 +1,159 @@
++/* ----------------------------------------------------------------------------
++ * SymForce - Copyright 2022, Skydio, Inc.
++ * This source code is under the Apache 2.0 license found in the LICENSE file.
++ * ---------------------------------------------------------------------------- */
++
++#pragma once
++
++// fmt 9 stopped automatically formatting any type with an `operator<<` the moment
++// <fmt/ostream.h> is included -- that implicit behavior now lives behind the
++// (off-by-default) FMT_DEPRECATED_OSTREAM macro (see detail::has_fallback_formatter in
++// fmt/core.h). Without it, every type that should be formatted via its `operator<<` needs its
++// own explicit opt-in:
++//
++//   template <> struct fmt::formatter<T> : fmt::ostream_formatter {};
++//
++// This header provides that opt-in for every symforce type that gets passed directly to
++// fmt::format/fmt::print (as opposed to one of its fields/members) somewhere in symforce/opt or
++// symforce/pybind.
++//
++// Separately, fmt 9's <fmt/ranges.h> auto-detects "range-like" types by checking that
++// `.begin()`/`.end()` are callable (via decltype), and then separately computes a "range
++// reference type" as `decltype(*range_begin(...))` to decide how to format each element.
++// Eigen::DenseBase<Derived> unconditionally declares `begin()`/`end()` member functions for
++// every dense expression (see Eigen/src/Core/DenseBase.h), but their return type is aliased to
++// `void` for anything that isn't a compile-time vector (Eigen's STL-style iterators are only
++// supported for vectors; a dynamically-sized MxN matrix has `IsVectorAtCompileTime == false`).
++// `decltype(obj.begin())` is still perfectly well-formed when `begin()` returns `void`, so fmt's
++// range detection wrongly concludes these matrix types are ranges. It then hard-errors (this is
++// *not* a SFINAE-friendly failure -- it happens while computing a type alias, not while checking
++// an enable_if) trying to dereference that `void` result, which is exactly the "void value not
++// ignored as it ought to be" compile error.
++//
++// (Eigen types that genuinely are vector-shaped at compile time -- e.g. `VectorXd`, or the
++// `Eigen::Transpose<...>` of one -- really do have working begin()/end() iterators over their
++// scalar elements, and format fine as fmt ranges; they're deliberately left alone below.)
++//
++// For the (non-vector) Eigen matrix types, giving them an explicit `fmt::formatter<T>`
++// specialization backed by their `operator<<` also fixes this: an explicit (full) specialization
++// always wins over fmt/ranges.h's partial specialization regardless of whether the range
++// detection above would succeed or hard-error for T, so this sidesteps the broken detection
++// entirely for exactly these types instead of trying to suppress it more broadly. This only works
++// for a *full* specialization (concrete Scalar); see the note below about why these aren't
++// templated on Scalar like the others.
++//
++// All the other types forward-declared below are plain (non-range) classes with their own
++// `operator<<`, so a single specialization templated on Scalar covers both the double and float
++// instantiation without the ranges.h ambiguity concern above.
++
++#include <fmt/ostream.h>
++
++#include <Eigen/Core>
++#include <Eigen/SparseCore>
++
++// Forward declarations only -- every file that includes this header to format one of these
++// already includes the real definition first for other reasons.
++namespace eigen_lcm {
++class MatrixXd;
++class MatrixXf;
++}  // namespace eigen_lcm
++
++namespace sym {
++class Key;
++class key_t;
++class optimization_status_t;
++class levenberg_marquardt_solver_failure_reason_t;
++
++template <typename Scalar>
++class Factor;
++
++template <typename Scalar>
++class Values;
++
++template <typename ScalarType>
++class Rot2;
++template <typename ScalarType>
++class Rot3;
++template <typename ScalarType>
++class Pose2;
++template <typename ScalarType>
++class Pose3;
++template <typename ScalarType>
++class Unit3;
++template <typename ScalarType>
++class ATANCameraCal;
++template <typename ScalarType>
++class DoubleSphereCameraCal;
++template <typename ScalarType>
++class EquirectangularCameraCal;
++template <typename ScalarType>
++class LinearCameraCal;
++template <typename ScalarType>
++class PolynomialCameraCal;
++template <typename ScalarType>
++class SphericalCameraCal;
++template <typename ScalarType>
++class OrthographicCameraCal;
++}  // namespace sym
++
++// Non-vector Eigen matrix types that get formatted directly (see the big comment above for why
++// these need to be full specializations on a concrete Scalar rather than templated on Scalar).
++template <>
++struct fmt::formatter<Eigen::Matrix<double, Eigen::Dynamic, Eigen::Dynamic>>
++    : fmt::ostream_formatter {};
++template <>
++struct fmt::formatter<Eigen::Matrix<float, Eigen::Dynamic, Eigen::Dynamic>>
++    : fmt::ostream_formatter {};
++template <>
++struct fmt::formatter<eigen_lcm::MatrixXd> : fmt::ostream_formatter {};
++template <>
++struct fmt::formatter<eigen_lcm::MatrixXf> : fmt::ostream_formatter {};
++
++// Eigen::SparseMatrix doesn't have the range-detection problem described above (it has no
++// begin()/end() members at all), but it still needs the explicit opt-in like every other
++// streamable type under fmt 9.
++template <>
++struct fmt::formatter<Eigen::SparseMatrix<double>> : fmt::ostream_formatter {};
++template <>
++struct fmt::formatter<Eigen::SparseMatrix<float>> : fmt::ostream_formatter {};
++
++// Plain (non-range) symforce types with their own `operator<<`.
++template <>
++struct fmt::formatter<sym::Key> : fmt::ostream_formatter {};
++template <>
++struct fmt::formatter<sym::key_t> : fmt::ostream_formatter {};
++template <>
++struct fmt::formatter<sym::optimization_status_t> : fmt::ostream_formatter {};
++template <>
++struct fmt::formatter<sym::levenberg_marquardt_solver_failure_reason_t> : fmt::ostream_formatter {
++};
++
++template <typename Scalar>
++struct fmt::formatter<sym::Factor<Scalar>> : fmt::ostream_formatter {};
++template <typename Scalar>
++struct fmt::formatter<sym::Values<Scalar>> : fmt::ostream_formatter {};
++
++template <typename ScalarType>
++struct fmt::formatter<sym::Rot2<ScalarType>> : fmt::ostream_formatter {};
++template <typename ScalarType>
++struct fmt::formatter<sym::Rot3<ScalarType>> : fmt::ostream_formatter {};
++template <typename ScalarType>
++struct fmt::formatter<sym::Pose2<ScalarType>> : fmt::ostream_formatter {};
++template <typename ScalarType>
++struct fmt::formatter<sym::Pose3<ScalarType>> : fmt::ostream_formatter {};
++template <typename ScalarType>
++struct fmt::formatter<sym::Unit3<ScalarType>> : fmt::ostream_formatter {};
++template <typename ScalarType>
++struct fmt::formatter<sym::ATANCameraCal<ScalarType>> : fmt::ostream_formatter {};
++template <typename ScalarType>
++struct fmt::formatter<sym::DoubleSphereCameraCal<ScalarType>> : fmt::ostream_formatter {};
++template <typename ScalarType>
++struct fmt::formatter<sym::EquirectangularCameraCal<ScalarType>> : fmt::ostream_formatter {};
++template <typename ScalarType>
++struct fmt::formatter<sym::LinearCameraCal<ScalarType>> : fmt::ostream_formatter {};
++template <typename ScalarType>
++struct fmt::formatter<sym::PolynomialCameraCal<ScalarType>> : fmt::ostream_formatter {};
++template <typename ScalarType>
++struct fmt::formatter<sym::SphericalCameraCal<ScalarType>> : fmt::ostream_formatter {};
++template <typename ScalarType>
++struct fmt::formatter<sym::OrthographicCameraCal<ScalarType>> : fmt::ostream_formatter {};
+diff --git a/symforce/opt/internal/linearizer_utils.h b/symforce/opt/internal/linearizer_utils.h
+index 4d4a919..e859447 100644
+--- a/symforce/opt/internal/linearizer_utils.h
++++ b/symforce/opt/internal/linearizer_utils.h
+@@ -17,6 +17,7 @@
+ #include <lcmtypes/sym/linearization_sparse_factor_helper_t.hpp>
+ 
+ #include "../factor.h"
++#include "./fmt_formatters.h"
+ #include "./hash_combine.h"
  
  namespace sym {
+diff --git a/symforce/opt/internal/optimizer_utils.h b/symforce/opt/internal/optimizer_utils.h
+index 5a21524..8fa1d8e 100644
+--- a/symforce/opt/internal/optimizer_utils.h
++++ b/symforce/opt/internal/optimizer_utils.h
+@@ -9,6 +9,7 @@
+ 
+ #include "../optimization_stats.h"
+ #include "../tic_toc.h"
++#include "./fmt_formatters.h"
+ 
+ namespace sym {
+ 
 diff --git a/symforce/opt/tic_toc.h b/symforce/opt/tic_toc.h
-index ffeced74..1f87f201 100644
+index 477033b..7962500 100644
 --- a/symforce/opt/tic_toc.h
 +++ b/symforce/opt/tic_toc.h
-@@ -34,7 +34,6 @@
+@@ -38,7 +38,6 @@
  
  #else  // if !defined(SYMFORCE_TIC_TOC_HEADER)
  #include <fmt/format.h>
@@ -60,50 +281,50 @@ index ffeced74..1f87f201 100644
  #include "./internal/tic_toc.h"
  
 diff --git a/symforce/opt/values.cc b/symforce/opt/values.cc
-index 5f2a67f1..1cb663da 100644
+index 70885c8..0b82c20 100644
 --- a/symforce/opt/values.cc
 +++ b/symforce/opt/values.cc
-@@ -6,7 +6,6 @@
- #include "./values.h"
- 
- #include <fmt/format.h>
--#include <fmt/ostream.h>
+@@ -9,6 +9,7 @@
+ #include <fmt/ostream.h>
  
  #include "./assert.h"
++#include "./internal/fmt_formatters.h"
+ 
+ namespace sym {
  
 diff --git a/symforce/pybind/cc_factor.cc b/symforce/pybind/cc_factor.cc
-index 910649c3..2ea5dbf5 100644
+index 910649c..06ad270 100644
 --- a/symforce/pybind/cc_factor.cc
 +++ b/symforce/pybind/cc_factor.cc
-@@ -10,7 +10,6 @@
+@@ -17,6 +17,7 @@
+ #include <pybind11/stl.h>
+ 
+ #include <symforce/opt/factor.h>
++#include <symforce/opt/internal/fmt_formatters.h>
+ #include <symforce/opt/key.h>
+ #include <symforce/opt/values.h>
  
- #include <Eigen/Core>
- #include <fmt/format.h>
--#include <fmt/ostream.h>
- #include <pybind11/eigen.h>
- #include <pybind11/functional.h>
- #include <pybind11/pybind11.h>
 diff --git a/symforce/pybind/cc_key.cc b/symforce/pybind/cc_key.cc
-index d6ca564f..a3566194 100644
+index d6ca564..551de90 100644
 --- a/symforce/pybind/cc_key.cc
 +++ b/symforce/pybind/cc_key.cc
-@@ -6,7 +6,6 @@
- #include "./cc_key.h"
- 
+@@ -8,6 +8,7 @@
  #include <fmt/format.h>
--#include <fmt/ostream.h>
+ #include <fmt/ostream.h>
  
++#include <symforce/opt/internal/fmt_formatters.h>
  #include <symforce/opt/key.h>
  
+ #include "./lcm_type_casters.h"
 diff --git a/symforce/pybind/cc_values.cc b/symforce/pybind/cc_values.cc
-index 5258047f..151d7614 100644
+index 543049f..535ca75 100644
 --- a/symforce/pybind/cc_values.cc
 +++ b/symforce/pybind/cc_values.cc
-@@ -11,7 +11,6 @@
+@@ -24,6 +24,7 @@
+ #include <sym/all_cam_types.h>
+ #include <sym/all_geo_types.h>
+ #include <sym/util/type_ops.h>
++#include <symforce/opt/internal/fmt_formatters.h>
+ #include <symforce/opt/key.h>
+ #include <symforce/opt/values.h>
  
- #include <Eigen/Core>
- #include <fmt/format.h>
--#include <fmt/ostream.h>
- #include <pybind11/eigen.h>
- #include <pybind11/pybind11.h>
- #include <pybind11/stl.h>
diff --git a/pkgs/development/python-modules/symforce/latest-cmake.patch b/pkgs/development/python-modules/symforce/latest-cmake.patch
index ee61080a6b26..8d1d25764fd5 100644
--- a/pkgs/development/python-modules/symforce/latest-cmake.patch
+++ b/pkgs/development/python-modules/symforce/latest-cmake.patch
@@ -1,36 +1,3 @@
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index bbacd229..773738bd 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -8,12 +8,6 @@
- # be the maximum tested CMake version, matching requirements/dev_py38.txt
- cmake_minimum_required(VERSION 3.19...3.25)
- 
--if(CMAKE_VERSION VERSION_GREATER_EQUAL 3.27)
--  message(FATAL_ERROR
--    "SymForce does not support CMake >=3.27: https://github.com/symforce-org/symforce/issues/356"
--    )
--endif()
--
- project(symforce)
- 
- set(CMAKE_CXX_STANDARD 17)
-@@ -369,6 +363,7 @@ if(SYMFORCE_BUILD_SYMENGINE)
-                -DCMAKE_OSX_ARCHITECTURES=${CMAKE_OSX_ARCHITECTURES}
-                -DCMAKE_POLICY_DEFAULT_CMP0074=NEW
-                -DCMAKE_PREFIX_PATH=${EXTERNAL_PREFIX_PATH}
-+    UPDATE_COMMAND ${CMAKE_COMMAND} -E echo "No update step"
-   )
- 
-   # ------------------------------------------------------------------------------
-@@ -393,6 +388,7 @@ if(SYMFORCE_BUILD_SYMENGINE)
-         install
-         --prefix ${SYMFORCE_SYMENGINE_INSTALL_PREFIX}
-         --define CMAKE_OSX_ARCHITECTURES=${CMAKE_OSX_ARCHITECTURES}
-+    UPDATE_COMMAND ${CMAKE_COMMAND} -E echo "No update step"
-   )
- 
-   # Rebuild symengine[py] on changed files
 diff --git a/third_party/skymarshal/cmake/parse_types.py b/third_party/skymarshal/cmake/parse_types.py
 index 978e6daa..31eb2ddb 100644
 --- a/third_party/skymarshal/cmake/parse_types.py
