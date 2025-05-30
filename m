From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 52/74] symforce: fix build against real nixpkgs symengine, drop vendored subbuilds
Date: Fri, 30 May 2025 07:00:11 +0000
Message-ID: <412266.patch.c2a4af50f530@nixpkgs.nixlore.dev>
In-Reply-To: <412266@nixpkgs.nixlore.dev>
References: <412266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412266/commits/c2a4af50f5306079a580c95e728144503e3078a5
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

third_party/symengine[py] and cc_sym were being vendor-built from scratch via
ExternalProject_Add purely to get a Python symengine package (symenginepy's
own vendored cmake/FindPython.cmake uses distutils.sysconfig, removed in
Python 3.12+) - use the real python3Packages.symengine instead, which needs
three functions symforce's own vendored symengine.py snapshot had added
itself and were never real upstream symengine APIs (confirmed via
symforce-org/symforce's git history): Mod, SignNoZero/CopysignNoZero, and
DataBuffer. Define all three locally in symforce/internal/symbolic.py -
Mod and SignNoZero/CopysignNoZero using the exact algebraic identities the
sympy-backend classes already use for their own numeric fallback; DataBuffer
as a plain Symbol subclass, since DataBufferElement (buffer indexing) isn't
actually used anywhere in symforce's own codegen.

Also fixes two more fmt-9 formatter gaps found while getting this to build:
values.cc's MatrixFormatHelper formats an Eigen::Map over a dynamic vector,
which fmt's range detection doesn't pick up the same way it does a plain
Eigen::Matrix; and values.tcc calls fmt::format on a sym::key_t without ever
including fmt_formatters.h.

setup.py's own install step and ext_modules list also assumed symengine/
cc_sym are always vendor-built, and its packages/package_dir declarations
bundled a redundant copy of the symengine Python package from the
now-unused vendored tree, colliding with the real nixpkgs symengine in a
shared environment.

Assisted-By: Claude Sonnet 5 <noreply@anthropic.com>
---
 .../python-modules/symforce/default.nix       | 80 ++++++++++++++++++-
 .../python-modules/symforce/fmt-9.patch       | 25 +++++-
 .../symforce/setup-py-deps.patch              | 80 +++++++++++++++++++
 .../symforce/symengine-databuffer-shim.patch  | 30 +++++++
 .../symforce/symengine-mod-shim.patch         | 20 +++++
 .../symforce/symengine-signnozero-shim.patch  | 27 +++++++
 6 files changed, 259 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/development/python-modules/symforce/setup-py-deps.patch
 create mode 100644 pkgs/development/python-modules/symforce/symengine-databuffer-shim.patch
 create mode 100644 pkgs/development/python-modules/symforce/symengine-mod-shim.patch
 create mode 100644 pkgs/development/python-modules/symforce/symengine-signnozero-shim.patch

diff --git a/pkgs/development/python-modules/symforce/default.nix b/pkgs/development/python-modules/symforce/default.nix
index a6455b8eb0c6..166cfe663cc5 100644
--- a/pkgs/development/python-modules/symforce/default.nix
+++ b/pkgs/development/python-modules/symforce/default.nix
@@ -19,7 +19,15 @@
   pybind11,
   cython,
   skymarshal,
-  gmp,
+  symengine,
+  symforce-sym,
+  jinja2,
+  graphviz,
+  ruff,
+  scipy,
+  sympy,
+  sortedcontainers,
+  llvmPackages,
 }:
 
 # TODO: This is WIP
@@ -46,6 +54,27 @@ buildPythonPackage rec {
     substituteInPlace setup.py \
       --replace-fail '"cython>=3,<3.1.0"' '"cython>=3"'
 
+    # third_party/symengine[py] gets vendor-built from scratch via
+    # ExternalProject_Add (network-dependent, and symenginepy's own vendored
+    # cmake/FindPython.cmake uses distutils.sysconfig, removed in Python
+    # 3.12+) even though nothing in the C++/pybind build actually links
+    # against it - it's purely there to also install a Python symengine
+    # package for symforce's own Python code to import. Use the real
+    # nixpkgs python3Packages.symengine instead.
+    substituteInPlace CMakeLists.txt \
+      --replace-fail 'option(SYMFORCE_BUILD_SYMENGINE "Build symengine[py]" ON)' \
+        'option(SYMFORCE_BUILD_SYMENGINE "Build symengine[py]" OFF)'
+
+    # symforce/pybind (cc_sym) is a separate, optional C++ Python-extension
+    # acceleration layer gated behind its own option - not needed for
+    # symforce's core (pure-Python) symbolic/codegen functionality that
+    # px4-uorb-headers actually uses, and it has its own, separate set of
+    # fmt-9/pybind11-version compile issues (see setup-py-deps.patch below
+    # for the matching setup.py side of this).
+    substituteInPlace CMakeLists.txt \
+      --replace-fail 'option(SYMFORCE_BUILD_CC_SYM "Build cc_sym and related targets for python wrapping" ON)' \
+        'option(SYMFORCE_BUILD_CC_SYM "Build cc_sym and related targets for python wrapping" OFF)'
+
     substituteInPlace symforce/opt/CMakeLists.txt \
       --replace-fail 'function(add_metis)' \
       'function(add_metis)
@@ -64,6 +93,41 @@ buildPythonPackage rec {
     ./latest-cmake.patch
     ./fmt-9.patch
     ./spdlog-newer.patch
+    # setup.py unconditionally declares a "cc_sym" extension module and a
+    # custom install step that copies the vendored symenginepy's compiled
+    # symengine_wrapper.so and runs a second `cmake --install` for cc_sym's
+    # extra libraries - none of which get built now that
+    # SYMFORCE_BUILD_SYMENGINE/SYMFORCE_BUILD_CC_SYM are off above (real
+    # nixpkgs python3Packages.symengine is used instead, and cc_sym - a
+    # separate, optional C++ Python-extension acceleration layer with its
+    # own set of fmt-9/pybind11-version compile issues - isn't needed for
+    # symforce's core Python symbolic/codegen functionality). Also drops
+    # the "clang-format<21.1.3" upper bound from install_requires: no
+    # python3Packages.clang-format wrapper exists, and format_util.py's
+    # own clang_format import already falls back to a bare "clang-format"
+    # PATH lookup when that module isn't installed (see
+    # llvmPackages.clang-tools in propagatedBuildInputs below), so pinning
+    # a python-level version for it isn't meaningful here anyway.
+    ./setup-py-deps.patch
+    # symforce/internal/symbolic.py's `from symengine import Mod` was never
+    # a real symengine API: it's purely a long-standing symforce-internal
+    # patch to their own now-unused vendored symenginepy snapshot (see
+    # symforce-org/symforce@cd05477, "TODO(hayk): Actually put into C++"),
+    # reapplied across vendored-copy version bumps rather than ever having
+    # existed upstream. Define it locally with the identical formula
+    # instead, now that the real nixpkgs symengine is used.
+    ./symengine-mod-shim.patch
+    # Same situation as symengine-mod-shim.patch above, for SignNoZero/
+    # CopysignNoZero (symforce-org/symforce@d0203757, "Custom functions for
+    # (copy)sign_no_zero") - not real symengine APIs either. Defined here
+    # using the exact algebraic identities the sympy-backend classes
+    # already use for their own numeric fallback.
+    ./symengine-signnozero-shim.patch
+    # Same situation as symengine-mod-shim.patch above, for DataBuffer
+    # (symforce-org/symforce's own DataBuffer/DataBufferElement additions
+    # to their now-unused vendored symenginepy snapshot) - not a real
+    # symengine API.
+    ./symengine-databuffer-shim.patch
   ];
 
   # setup.py drives its own cmake invocation internally (there's no
@@ -103,10 +167,22 @@ buildPythonPackage rec {
     fmt
     spdlog
     tl-optional
-    gmp # linked by the vendored third_party/symengine subbuild
     metis
+    symengine
+    symforce-sym
+    jinja2
+    graphviz
+    ruff
+    scipy
+    sympy
+    sortedcontainers
   ];
 
+  # format_util.py's format_cpp() shells out to a bare "clang-format" on
+  # PATH when the (unpackaged) clang_format PyPI module isn't importable -
+  # see setup-py-deps.patch.
+  propagatedBuildInputs = [ llvmPackages.clang-tools ];
+
   meta = {
     description = "Fast symbolic computation, code generation, and nonlinear optimization for robotics";
     homepage = "https://github.com/symforce-org/symforce";
diff --git a/pkgs/development/python-modules/symforce/fmt-9.patch b/pkgs/development/python-modules/symforce/fmt-9.patch
index 325b9e6f1f21..dc11999c69c5 100644
--- a/pkgs/development/python-modules/symforce/fmt-9.patch
+++ b/pkgs/development/python-modules/symforce/fmt-9.patch
@@ -84,7 +84,7 @@ new file mode 100644
 index 0000000..e537d66
 --- /dev/null
 +++ b/symforce/opt/internal/fmt_formatters.h
-@@ -0,0 +1,159 @@
+@@ -0,0 +1,170 @@
 +/* ----------------------------------------------------------------------------
 + * SymForce - Copyright 2022, Skydio, Inc.
 + * This source code is under the Apache 2.0 license found in the LICENSE file.
@@ -204,6 +204,17 @@ index 0000000..e537d66
 +template <>
 +struct fmt::formatter<Eigen::SparseMatrix<float>> : fmt::ostream_formatter {};
 +
++// values.cc formats an Eigen::Map over a dynamic vector (values.cc's MatrixFormatHelper); unlike
++// a plain vector-shaped Eigen type, fmt's range detection doesn't pick this up as formattable
++// (its iterator type differs enough from a plain Eigen::Matrix's that whatever condition lets
++// VectorXd etc. format fine as ranges doesn't hold here), so it needs the same explicit opt-in.
++template <>
++struct fmt::formatter<Eigen::Map<const Eigen::Matrix<double, Eigen::Dynamic, 1>>>
++    : fmt::ostream_formatter {};
++template <>
++struct fmt::formatter<Eigen::Map<const Eigen::Matrix<float, Eigen::Dynamic, 1>>>
++    : fmt::ostream_formatter {};
++
 +// Plain (non-range) symforce types with their own `operator<<`.
 +template <>
 +struct fmt::formatter<sym::Key> : fmt::ostream_formatter {};
@@ -328,3 +339,15 @@ index 543049f..535ca75 100644
  #include <symforce/opt/key.h>
  #include <symforce/opt/values.h>
  
+diff --git a/symforce/opt/values.tcc b/symforce/opt/values.tcc
+index 19a804e..21396fc 100644
+--- a/symforce/opt/values.tcc
++++ b/symforce/opt/values.tcc
+@@ -11,6 +11,7 @@
+ #include <fmt/ostream.h>
+ 
+ #include "./assert.h"
++#include "./internal/fmt_formatters.h"
+ #include "./values.h"
+ 
+ /**
diff --git a/pkgs/development/python-modules/symforce/setup-py-deps.patch b/pkgs/development/python-modules/symforce/setup-py-deps.patch
new file mode 100644
index 000000000000..bd1b0aaf634a
--- /dev/null
+++ b/pkgs/development/python-modules/symforce/setup-py-deps.patch
@@ -0,0 +1,80 @@
+diff --git a/setup.py b/setup.py
+index 2ea059f..60b461f 100644
+--- a/setup.py
++++ b/setup.py
+@@ -255,46 +255,6 @@ class InstallWithExtras(install):
+     def run(self) -> None:
+         super().run()
+ 
+-        build_ext_obj = self.distribution.get_command_obj("build_ext")
+-        assert isinstance(build_ext_obj, CMakeBuild)
+-        build_dir = Path(build_ext_obj.build_temp)
+-
+-        # NOTE: types-setuptools>=83 types install_platlib as `str | None`; it is populated by
+-        # super().run() above, so narrow it to str for the path arithmetic below.
+-        assert self.install_platlib is not None
+-
+-        # Install symengine
+-        # NOTE(aaron): We add symenginepy as a package down below, and the only remaining thing we
+-        # need is the compiled symengine_wrapper.so, which we move into place here.  This doesn't
+-        # include the additional Cython sources that symenginepy includes in their distributions,
+-        # but I'm honestly not sure why they include them or why you'd need them.
+-        self.copy_file(
+-            str(
+-                find_symengine_wrapper(
+-                    build_dir, build_ext_obj.get_ext_filename("symengine_wrapper")
+-                )
+-            ),
+-            Path.cwd()
+-            / self.install_platlib
+-            / "symengine"
+-            / "lib"
+-            / build_ext_obj.get_ext_filename("symengine_wrapper"),
+-        )
+-
+-        # Configure with install prefix
+-        subprocess.run(
+-            ["cmake", str(SOURCE_DIR), f"-DCMAKE_INSTALL_PREFIX={self.prefix}"],
+-            cwd=build_dir,
+-            check=True,
+-        )
+-
+-        # Install other libraries needed for cc_sym.so
+-        subprocess.run(
+-            ["cmake", "--build", ".", "--target", "install"],
+-            cwd=build_dir,
+-            check=True,
+-        )
+-
+ 
+ setup_requirements = [
+     "setuptools>=62.3.0",  # For package data globs
+@@ -371,11 +331,9 @@ if __name__ == "__main__":
+         # specifically).  We could also treat the others as namespace packages, but that makes it
+         # more annoying to exclude non-package directories.
+         packages=find_namespace_packages(where=".", include=["symforce*"])
+-        + find_packages(where=".", exclude=["symforce*"])
+-        + find_packages(where="third_party/symenginepy"),
++        + find_packages(where=".", exclude=["symforce*"]),
+         package_dir={
+             "symforce": "symforce",
+-            "symengine": "third_party/symenginepy/symengine",
+             "lcmtypes": "lcmtypes_build/lcmtypes",
+         },
+         package_data={
+@@ -400,14 +358,11 @@ if __name__ == "__main__":
+             develop=PatchDevelop,
+         ),
+         # Build C++ extension module
+-        ext_modules=[CMakeExtension("cc_sym"), CMakeExtension("lcmtypes")],
++        ext_modules=[CMakeExtension("lcmtypes")],
+         # Barebones packages needed to run symforce
+         install_requires=maybe_rewrite_local_dependencies(
+             [
+                 "ruff",
+-                # clang-format 21.1.3 and newer have this issue:
+-                # https://github.com/llvm/llvm-project/issues/170573
+-                "clang-format<21.1.3",
+                 "graphviz",
+                 "jinja2",
+                 "numpy",
diff --git a/pkgs/development/python-modules/symforce/symengine-databuffer-shim.patch b/pkgs/development/python-modules/symforce/symengine-databuffer-shim.patch
new file mode 100644
index 000000000000..c478dc39c7b2
--- /dev/null
+++ b/pkgs/development/python-modules/symforce/symengine-databuffer-shim.patch
@@ -0,0 +1,30 @@
+diff --git a/symforce/internal/symbolic.py b/symforce/internal/symbolic.py
+index 0fb08ac..4b6317b 100644
+--- a/symforce/internal/symbolic.py
++++ b/symforce/internal/symbolic.py
+@@ -822,7 +822,25 @@ else:
+ # --------------------------------------------------------------------------------
+
+ if sympy.__package__ == "symengine":
+-    from symengine import DataBuffer
++    # Not a real symengine API: symforce's own (no longer used) vendored
++    # fork of symengine.py added DataBuffer/DataBufferElement as dedicated
++    # C++-backed node types itself, rather than them ever being part of
++    # upstream symengine. DataBufferElement (indexing into a buffer) isn't
++    # actually used anywhere in symforce's own codegen, so a plain
++    # Function call stands in for it; DataBuffer itself (used as a
++    # whole-buffer parameter type) only needs the name/shape a Symbol
++    # subclass already gives for free.
++    class DataBuffer(sympy.Symbol):  # type: ignore[misc, no-redef]
++        def __new__(cls, name: str, rows: T.Optional[T.Scalar] = None) -> DataBuffer:
++            return sympy.Symbol.__new__(cls, name)
++
++        def __init__(self, name: str, rows: T.Optional[T.Scalar] = None) -> None:
++            super().__init__(name)
++            self.shape = (rows, 1)
++
++        def __getitem__(self, i: T.Any) -> T.Any:
++            return Function(self.name)(i)
++
+ elif sympy.__package__ == "sympy":
+     from symforce.databuffer import DataBuffer
diff --git a/pkgs/development/python-modules/symforce/symengine-mod-shim.patch b/pkgs/development/python-modules/symforce/symengine-mod-shim.patch
new file mode 100644
index 000000000000..2c7b592cfb0a
--- /dev/null
+++ b/pkgs/development/python-modules/symforce/symengine-mod-shim.patch
@@ -0,0 +1,20 @@
+diff --git a/symforce/internal/symbolic.py b/symforce/internal/symbolic.py
+index 9e7ba1a..886da7b 100644
+--- a/symforce/internal/symbolic.py
++++ b/symforce/internal/symbolic.py
+@@ -89,7 +89,14 @@ if not T.TYPE_CHECKING and symforce.get_symbolic_api() == "symengine":
+     from symengine import LeviCivita
+     from symengine import Max
+     from symengine import Min
+-    from symengine import Mod
++
++    # Not a real symengine API: symforce's own (no longer used) vendored
++    # fork of symengine.py defined this itself (symengine_wrapper.in.pyx,
++    # "TODO(hayk): Actually put into C++") rather than it ever being part
++    # of upstream symengine.
++    def Mod(number: T.Any, divisor: T.Any) -> T.Any:
++        return number - (floor(number / divisor) * divisor)
++
+     from symengine import Mul
+     from symengine import Number
+     from symengine import Piecewise
diff --git a/pkgs/development/python-modules/symforce/symengine-signnozero-shim.patch b/pkgs/development/python-modules/symforce/symengine-signnozero-shim.patch
new file mode 100644
index 000000000000..06e9256e13f3
--- /dev/null
+++ b/pkgs/development/python-modules/symforce/symengine-signnozero-shim.patch
@@ -0,0 +1,27 @@
+diff --git a/symforce/internal/symbolic.py b/symforce/internal/symbolic.py
+index 9e7ba1a..0fb08ac 100644
+--- a/symforce/internal/symbolic.py
++++ b/symforce/internal/symbolic.py
+@@ -677,8 +677,20 @@ SymPyCopysignNoZero = CopysignNoZero
+ if not T.TYPE_CHECKING and sympy.__package__ == "symengine":
+     del SignNoZero
+     del CopysignNoZero
+-    from symengine import CopysignNoZero
+-    from symengine import SignNoZero
++
++    # Not real symengine APIs: symforce's own (no longer used) vendored
++    # fork of symengine.py added these as C++-backed Function classes
++    # itself (symengine_wrapper.in.pyx) rather than them ever being part
++    # of upstream symengine. Reuse the exact algebraic identities the
++    # sympy-backend classes above already use for their own _eval_evalf
++    # numeric fallback - these hold for every real x (not just as a
++    # numeric approximation), so they work as the primary definition here.
++    def SignNoZero(x: T.Any) -> T.Any:
++        return 2 * Min(sign(x), 0) + 1
++
++    def CopysignNoZero(x: T.Any, y: T.Any) -> T.Any:
++        return Abs(x) * SignNoZero(y)
++
+ elif sympy.__package__ == "sympy":
+     pass
+ else:
