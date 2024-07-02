From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] doc python.section.md: specify installCheck-related attributes directly
Date: Tue, 02 Jul 2024 19:13:05 +0000
Message-ID: <324124.patch.744988756530@nixpkgs.nixlore.dev>
In-Reply-To: <324124@nixpkgs.nixlore.dev>
References: <324124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324124/commits/744988756530f18c6f2a8c5b33d508f9292fd8be
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Change checkPhase to installCehckPhase, doCheck to doInstallCheck, ...,
to reflect the fact that the specification goes to the
installCheck-related attributes and that buildPython* build helpers now
takes the installCheck-related attributes directly in addition to
indirectly specify them thourgh the check-related arguments.

Co-authored-by: Alexis Hildebrandt <afh@surryhill.net>
---
 doc/languages-frameworks/python.section.md | 69 +++++++++++-----------
 1 file changed, 36 insertions(+), 33 deletions(-)

diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
index 61c211c0dfcb..3cd3b35d253a 100644
--- a/doc/languages-frameworks/python.section.md
+++ b/doc/languages-frameworks/python.section.md
@@ -127,7 +127,7 @@ buildPythonPackage rec {
     pluggy
   ];
 
-  nativeCheckInputs = [ hypothesis ];
+  nativeInstallCheckInputs = [ hypothesis ];
 
   meta = {
     changelog = "https://github.com/pytest-dev/pytest/releases/tag/${version}";
@@ -153,8 +153,11 @@ The `buildPythonPackage` mainly does four things:
   environment variable and add dependent libraries to script's `sys.path`.
 * In the [`installCheck`](#ssec-installCheck-phase) phase, `${python.interpreter} -m pytest` is run.
 
-By default tests are run because [`doCheck = true`](#var-stdenv-doCheck). Test dependencies, like
-e.g. the test runner, should be added to [`nativeCheckInputs`](#var-stdenv-nativeCheckInputs).
+By default, tests are run because [`doInstallCheck = true`](#var-stdenv-doInstallCheck). Test dependencies, such as
+the test runner, should be added to [`nativeInstallCheckInputs`](#var-stdenv-nativeInstallCheckInputs).
+
+Python packages and applications constructed with `buildPythonPackage` or `buildPythonApplication` don't have [`checkPhase`](#ssec-check-phase).
+While `doCheck`, `checkPhase`, `checkInputs`, and `nativeCheckInputs` are aliases to the `installCheck`-related attributes for historical reason, we encourage using the `installCheck`-related attributes.
 
 By default `meta.platforms` is set to the same value
 as the interpreter unless overridden otherwise.
@@ -217,8 +220,8 @@ because their behaviour is different:
 * `buildInputs ? []`: Build and/or run-time dependencies that need to be
   compiled for the host machine. Typically non-Python libraries which are being
   linked.
-* `nativeCheckInputs ? []`: Dependencies needed for running the [`checkPhase`](#ssec-check-phase). These
-  are added to [`nativeBuildInputs`](#var-stdenv-nativeBuildInputs) when [`doCheck = true`](#var-stdenv-doCheck). Items listed in
+* `nativeInstallCheckInputs ? []`: Dependencies needed for running the [`installCheckPhase`](#ssec-installCheck-phase). These
+  are added to [`nativeBuildInputs`](#var-stdenv-nativeBuildInputs) when [`doInstallCheck = true`](#var-stdenv-doInstallCheck). Items listed in
   `tests_require` go here.
 * `dependencies ? []`: Aside from propagating dependencies,
   `buildPythonPackage` also injects code into and wraps executables with the
@@ -928,7 +931,7 @@ buildPythonPackage rec {
   build-system = [ setuptools ];
 
   # has no tests
-  doCheck = false;
+  doInstallCheck = false;
 
   pythonImportsCheck = [
     "toolz.itertoolz"
@@ -950,7 +953,7 @@ it accepts a set. In this case the set is a recursive set, `rec`. One of the
 arguments is the name of the package, which consists of a basename (generally
 following the name on PyPI) and a version. Another argument, `src` specifies the
 source, which in this case is fetched from PyPI using the helper function
-`fetchPypi`. The argument `doCheck` is used to set whether tests should be run
+`fetchPypi`. The argument `doInstallCheck` is used to set whether tests should be run
 when building the package. Since there are no tests, we rely on [`pythonImportsCheck`](#using-pythonimportscheck)
 to test whether the package can be imported. Furthermore, we specify some meta
 information. The output of the function is a derivation.
@@ -985,7 +988,7 @@ with import <nixpkgs> { };
       build-system = [ python313.pkgs.setuptools ];
 
       # has no tests
-      doCheck = false;
+      doInstallCheck = false;
 
       meta = {
         homepage = "https://github.com/pytoolz/toolz/";
@@ -1024,7 +1027,7 @@ Our example, `toolz`, does not have any dependencies on other Python packages or
 - `dependencies` - For Python runtime dependencies.
 - `build-system` - For Python build-time requirements.
 - [`buildInputs`](#var-stdenv-buildInputs) - For non-Python build-time requirements.
-- [`nativeCheckInputs`](#var-stdenv-nativeCheckInputs) - For test dependencies
+- [`nativeInstallCheckInputs`](#var-stdenv-nativeInstallCheckInputs) - For test dependencies
 
 Dependencies can belong to multiple arguments, for example if something is both a build time requirement & a runtime dependency.
 
@@ -1067,7 +1070,7 @@ buildPythonPackage rec {
     python-dateutil
   ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeInstallCheckInputs = [ pytestCheckHook ];
 
   meta = {
     changelog = "https://github.com/blaze/datashape/releases/tag/${version}";
@@ -1079,8 +1082,8 @@ buildPythonPackage rec {
 ```
 
 We can see several runtime dependencies, `numpy`, `multipledispatch`, and
-`python-dateutil`. Furthermore, we have [`nativeCheckInputs`](#var-stdenv-nativeCheckInputs) with `pytestCheckHook`.
-`pytestCheckHook` is a test runner hook and is only used during the [`checkPhase`](#ssec-check-phase) and is
+`python-dateutil`. Furthermore, we have [`nativeInstallCheckInputs`](#var-stdenv-nativeInstallCheckInputs) with `pytestCheckHook`.
+`pytestCheckHook` is a test runner hook and is only used during the [`installCheckPhase`](#ssec-installCheck-phase) and is
 therefore not added to `dependencies`.
 
 In the previous case we had only dependencies on other Python packages to consider.
@@ -1189,7 +1192,7 @@ buildPythonPackage rec {
   '';
 
   # Tests cannot import pyfftw. pyfftw works fine though.
-  doCheck = false;
+  doInstallCheck = false;
 
   pythonImportsCheck = [ "pyfftw" ];
 
@@ -1205,17 +1208,17 @@ buildPythonPackage rec {
 }
 ```
 
-Note also the line [`doCheck = false;`](#var-stdenv-doCheck), we explicitly disabled running the test-suite.
+Note also the line [`doInstallCheck = false;`](#var-stdenv-doInstallCheck), we explicitly disabled running the test-suite.
 
 #### Testing Python Packages {#testing-python-packages}
 
 It is highly encouraged to have testing as part of the package build. This
 helps to avoid situations where the package was able to build and install,
 but is not usable at runtime.
-Your package should provide its own [`checkPhase`](#ssec-check-phase).
+Your package should provide its own [`installCheckPhase`](#ssec-installCheck-phase).
 
 ::: {.note}
-The [`checkPhase`](#ssec-check-phase) for python maps to the `installCheckPhase` on a
+The [`installCheckPhase`](#ssec-installCheck-phase) for python maps to the `installCheckPhase` on a
 normal derivation. This is due to many python packages not behaving well
 to the pre-installed version of the package. Version info, and natively
 compiled extensions generally only exist in the install directory, and
@@ -1243,13 +1246,13 @@ test run would be:
 
 ```nix
 {
-  nativeCheckInputs = [ pytest ];
-  checkPhase = ''
-    runHook preCheck
+  nativeInstallCheckInputs = [ pytest ];
+  installCheckPhase = ''
+    runHook preInstallCheck
 
     pytest
 
-    runHook postCheck
+    runHook postInstallCheck
   '';
 }
 ```
@@ -1269,7 +1272,7 @@ We highly recommend `pytestCheckHook` for an easier and more structural setup.
 #### Using pytestCheckHook {#using-pytestcheckhook}
 
 `pytestCheckHook` is a convenient hook which will set up (or configure)
-a [`checkPhase`](#ssec-check-phase) to run `pytest`. This is also beneficial
+a [`installCheckPhase`](#ssec-installCheck-phase) to run `pytest`. This is also beneficial
 when a package may need many items disabled to run the test suite.
 Most packages use `pytest` or `unittest`, which is compatible with `pytest`,
 so you will most likely use `pytestCheckHook`.
@@ -1307,7 +1310,7 @@ The following example demonstrates usage of various `pytestCheckHook` attributes
 
 ```nix
 {
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeInstallCheckInputs = [ pytestCheckHook ];
 
   # Allow running the following test paths and test objects.
   enabledTestPaths = [
@@ -1413,14 +1416,14 @@ roughly translates to:
 
 ```nix
 {
-  postCheck = ''
+  postInstallCheck = ''
     PYTHONPATH=$out/${python.sitePackages}:$PYTHONPATH
     python -c "import requests; import urllib"
   '';
 }
 ```
 
-However, this is done in its own phase, and not dependent on whether [`doCheck = true;`](#var-stdenv-doCheck).
+However, this is done in its own phase, and not dependent on whether [`doInstallCheck = true;`](#var-stdenv-doInstallCheck).
 
 This can also be useful in verifying that the package doesn't assume commonly
 present packages (e.g. `setuptools`).
@@ -1501,11 +1504,11 @@ automatically add `pythonRelaxDepsHook` if either `pythonRelaxDeps` or
 
 #### Using unittestCheckHook {#using-unittestcheckhook}
 
-`unittestCheckHook` is a hook which will set up (or configure) a [`checkPhase`](#ssec-check-phase) to run `python -m unittest discover`:
+`unittestCheckHook` is a hook which behaves like setting up (or configuring) a [`installCheckPhase`](#ssec-installCheck-phase) to run `python -m unittest discover`:
 
 ```nix
 {
-  nativeCheckInputs = [ unittestCheckHook ];
+  nativeInstallCheckInputs = [ unittestCheckHook ];
 
   unittestFlags = [
     "-s"
@@ -1995,7 +1998,7 @@ In a `setup.py` or `setup.cfg` it is common to declare dependencies:
 
 * `setup_requires` corresponds to `build-system`
 * `install_requires` corresponds to `dependencies`
-* `tests_require` corresponds to [`nativeCheckInputs`](#var-stdenv-nativeCheckInputs)
+* `tests_require` corresponds to [`nativeInstallCheckInputs`](#var-stdenv-nativeInstallCheckInputs)
 
 ### How to enable interpreter optimizations? {#optimizations}
 
@@ -2082,18 +2085,18 @@ Both are also exported in `nix-shell`.
 It is recommended to test packages as part of the build process.
 Source distributions (`sdist`) often include test files, but not always.
 
-The best practice today is to pass a test hook (e.g. pytestCheckHook, unittestCheckHook) into nativeCheckInputs.
-This will reconfigure the checkPhase to make use of that particular test framework.
-Occasionally packages don't make use of a common test framework, which may then require a custom checkPhase.
+The best practice today is to pass a test hook (e.g. `pytestCheckHook`, `unittestCheckHook`) into [`nativeInstallCheckInputs`](#var-stdenv-nativeInstallCheckInputs).
+This will reconfigure the [`installCheckPhase`](#ssec-installCheck-phase) to make use of that particular test framework.
+Occasionally packages don't make use of a common test framework, which may then require a custom [`installCheckPhase`](#ssec-installCheck-phase).
 
 #### Common issues {#common-issues}
 
 * Tests that attempt to access `$HOME` can be fixed by using `writableTmpDirAsHomeHook` in
-  `nativeCheckInputs`, which sets up a writable temporary directory as the home directory. Alternatively,
-  you can achieve the same effect manually (e.g. in `preCheck`) with: `export HOME=$(mktemp -d)`.
+  `nativeInstallCheckInputs`, which sets up a writable temporary directory as the home directory. Alternatively,
+  you can achieve the same effect manually (e.g. in `preInstallCheck`) with: `export HOME=$(mktemp -d)`.
 * Compiling with Cython causes tests to fail with a `ModuleNotLoadedError`.
   This can be fixed with two changes in the derivation: 1) replacing `pytest` with
-  `pytestCheckHook` and 2) adding a `preCheck` containing `cd $out` to run
+  `pytestCheckHook` and 2) adding a `preInstallCheck` containing `cd $out` to run
   tests within the built output.
 
 ## Contributing {#contributing}
