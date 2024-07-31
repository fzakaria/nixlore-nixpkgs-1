From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] python3Packages.relaxBuildSystemRequiresHook: init
Date: Wed, 31 Jul 2024 15:02:19 +0000
Message-ID: <331315.patch.0367f20f4831@nixpkgs.nixlore.dev>
In-Reply-To: <331315@nixpkgs.nixlore.dev>
References: <331315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331315/commits/0367f20f483145fc2ab6a99dadcfdc6148b4c59e
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/python.section.md    |  53 ++++++++-
 .../interpreters/python/hooks/default.nix     |  13 +++
 .../relax-build-system-requires-hook-test.nix |  28 +++++
 .../hooks/relax-build-system-requires-hook.py | 106 ++++++++++++++++++
 .../hooks/relax-build-system-requires-hook.sh |  14 +++
 .../python/mk-python-derivation.nix           |   3 +
 6 files changed, 214 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/development/interpreters/python/hooks/relax-build-system-requires-hook-test.nix
 create mode 100644 pkgs/development/interpreters/python/hooks/relax-build-system-requires-hook.py
 create mode 100644 pkgs/development/interpreters/python/hooks/relax-build-system-requires-hook.sh

diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
index d94acf130a2c..9f821740785e 100644
--- a/doc/languages-frameworks/python.section.md
+++ b/doc/languages-frameworks/python.section.md
@@ -489,6 +489,7 @@ are used in [`buildPythonPackage`](#buildpythonpackage-function).
 - `pythonRelaxDepsHook` will relax Python dependencies restrictions for the package.
   See [example usage](#using-pythonrelaxdepshook).
 - `pythonRemoveBinBytecode` to remove bytecode from the `/bin` folder.
+- `relaxBuildSystemRequiresHook` to relax build-system restrictions defined in PEP518 for the package.
 - `setuptoolsBuildHook` to build a wheel using `setuptools`.
 - `sphinxHook` to build documentation and manpages using Sphinx.
 - `venvShellHook` to source a Python 3 `venv` at the `venvDir` location. A
@@ -1376,8 +1377,53 @@ work with any of the [existing hooks](#setup-hooks).
 
 The `pythonRelaxDepsHook` has no effect on build time dependencies, such as
 those specified in `build-system`. If a package requires incompatible build
-time dependencies, they should be removed in `postPatch` through
-`substituteInPlace` or similar.
+time dependencies, consider using `relaxBuildSystem` or `removeBuildSystem`.
+
+#### Using relaxBuildSystemRequiresHook {#using-relaxbuildsystemrequireshook}
+
+`relaxBuildSystemRequiresHook` has the same function as `pythonRelaxDepsHook`,
+but it affects `build-system` instead of `dependencies`.
+
+For example, given the following `pyproject.toml` file:
+
+```toml
+[build-system]
+requires = [
+  "pkg1<1.0",
+  "pkg2",
+  "pkg3>=1.0,<=2.0",
+]
+```
+
+we can do:
+
+```nix
+{
+  relaxBuildSystem = [
+    "pkg1"
+    "pkg3"
+  ];
+  removeBuildSystem = [
+    "pkg2"
+  ];
+}
+```
+
+which would result in the following `pyproject.toml` file:
+
+```toml
+[build-system]
+requires = [
+  "pkg1",
+  "pkg3",
+]
+```
+
+In general you should always use `relaxBuildSystem`, because `removeBuildSystem`
+will cause silent build errors. However `removeBuildSystem` may
+still be useful in exceptional cases, and also to remove dependencies wrongly
+declared by upstream (for example, declaring `pytest` as a build dependency
+instead of a test dependency).
 
 For ease of use, both `buildPythonPackage` and `buildPythonApplication` will
 automatically add `pythonRelaxDepsHook` if either `pythonRelaxDeps` or
@@ -2008,7 +2054,8 @@ The following rules are desired to be respected:
 * Only unversioned attributes (e.g. `pydantic`, but not `pypdantic_1`) can be included in `dependencies`,
   since due to `PYTHONPATH` limitations we can only ever support a single version for libraries
   without running into duplicate module name conflicts.
-* The version restrictions of `dependencies` can be relaxed by [`pythonRelaxDepsHook`](#using-pythonrelaxdepshook).
+* The version restrictions of `dependencies` can be relaxed by [`pythonRelaxDepsHook`](#using-pythonrelaxdepshook)
+  and of `build-system` can be relaxed by [`relaxBuildSystemRequiresHook`](#using-relaxbuildsystemrequireshook).
 * Make sure the tests are enabled using for example [`pytestCheckHook`](#using-pytestcheckhook) and, in the case of
   libraries, are passing for all interpreters. If certain tests fail they can be
   disabled individually. Try to avoid disabling the tests altogether. In any
diff --git a/pkgs/development/interpreters/python/hooks/default.nix b/pkgs/development/interpreters/python/hooks/default.nix
index ca70d452c808..330953cc0f49 100644
--- a/pkgs/development/interpreters/python/hooks/default.nix
+++ b/pkgs/development/interpreters/python/hooks/default.nix
@@ -189,6 +189,19 @@ in {
       };
     } ./python-runtime-deps-check-hook.sh) {};
 
+  relaxBuildSystemRequiresHook = callPackage ({ makePythonHook, packaging, tomlkit }:
+    makePythonHook {
+      name = "relax-build-system-requires-hook";
+      propagatedBuildInputs = [ packaging tomlkit ];
+      substitutions = {
+        inherit pythonInterpreter;
+        hook = ./relax-build-system-requires-hook.py;
+      };
+      passthru.tests = callPackage ./relax-build-system-requires-hook-test.nix {
+        inherit pythonOnBuildForHost;
+      };
+    } ./relax-build-system-requires-hook.sh) {};
+
   setuptoolsBuildHook = callPackage ({ makePythonHook, setuptools, wheel }:
     makePythonHook {
       name = "setuptools-build-hook";
diff --git a/pkgs/development/interpreters/python/hooks/relax-build-system-requires-hook-test.nix b/pkgs/development/interpreters/python/hooks/relax-build-system-requires-hook-test.nix
new file mode 100644
index 000000000000..19b5d7034602
--- /dev/null
+++ b/pkgs/development/interpreters/python/hooks/relax-build-system-requires-hook-test.nix
@@ -0,0 +1,28 @@
+{ pythonOnBuildForHost, runCommand }:
+let
+  # pyproject.toml which has unnecessary version constraints in build-system.requires
+  pyprojectToml = builtins.toFile "pyproject.toml" ''
+    [project]
+    name = "relax-build-system-requires-hook-test"
+    version = "1.0.0"
+    [build-system]
+    requires = ["setuptools==0.0.0", 'name[foo]>=2,<3; python_version>"2.0"']
+  '';
+  # the source of the example project
+  projectSource = runCommand "my-project-source" { } ''
+    mkdir -p $out/src
+    cp ${pyprojectToml} $out/pyproject.toml
+    touch $out/src/__init__.py
+  '';
+in
+pythonOnBuildForHost.pkgs.buildPythonPackage {
+  pname = "relax-build-system-requires-hook-test";
+  version = "1.0.0";
+  pyproject = true;
+
+  src = projectSource;
+
+  build-system = [ pythonOnBuildForHost.pkgs.setuptools ];
+  relaxBuildSystem = [ "setuptools" ];
+  removeBuildSystem = [ "name" ];
+}
diff --git a/pkgs/development/interpreters/python/hooks/relax-build-system-requires-hook.py b/pkgs/development/interpreters/python/hooks/relax-build-system-requires-hook.py
new file mode 100644
index 000000000000..a98e570c6489
--- /dev/null
+++ b/pkgs/development/interpreters/python/hooks/relax-build-system-requires-hook.py
@@ -0,0 +1,106 @@
+#!/usr/bin/env python3
+"""
+The relaxBuildSystemRequiresHook remove the `build-system.requires`
+version constraint.
+
+If there is no pyproject.toml or no build-system.requires table,
+do nothing.
+"""
+
+from __future__ import annotations
+
+import os
+import sys
+from logging import getLogger
+from pathlib import Path
+from typing import Literal
+
+from packaging.requirements import Requirement
+from tomlkit import TOMLDocument, parse, dumps
+from tomlkit.items import Array
+
+logger = getLogger(__name__)
+
+
+def parse_pyproject_toml(path: Path) -> TOMLDocument:
+    with path.open("r") as f:
+        pyproject = parse(f.read())
+    return pyproject
+
+
+def dump_pyproject_toml(path: Path, pyproject: TOMLDocument) -> None:
+    with path.open("w") as f:
+        f.write(dumps(pyproject))
+
+
+def get_build_system_requires(pyproject: TOMLDocument) -> Array | None:
+    return pyproject.get("build-system", {}).get("requires")
+
+
+def set_build_system_requires(
+    pyproject: TOMLDocument, requires: list[str]
+) -> TOMLDocument:
+    pyproject["build-system"]["requires"] = requires
+    return pyproject
+
+
+def get_relax_packages(
+    env_var: Literal["relaxBuildSystem", "removeBuildSystem"],
+) -> list[str]:
+    """Get the list of packages to relax constraints from the environment variable.
+
+    Args:
+        env_var: The name of the environment variable to be processed.
+
+    Returns:
+        A list of package names that relax constraints.
+    """
+    relax_packages = os.getenv(env_var)
+    return relax_packages.split() if (relax_packages is not None) else []
+
+
+def relax_requires(
+    build_system_requires: Array,
+    relax_packages: list[str] = [],
+    remove_packages: list[str] = [],
+) -> list[str]:
+    """Relax constraints for given packages.
+
+    Args:
+        build_system_requires: Requirements before relaxing constraints.
+        relax_packages: List of packages whose constraints should be relaxed.
+        remove_packages: List of packages that should be removed.
+
+    Returns:
+        A list of requirements with the specified packages relaxed or removed.
+    """
+    return [
+        relaxed_package if relaxed_package in relax_packages else package
+        for package in build_system_requires
+        if (relaxed_package := Requirement(package).name) not in remove_packages
+    ]
+
+
+if __name__ == "__main__":
+    pyproject_path = Path("./pyproject.toml")
+    if not pyproject_path.exists():
+        logger.warning("No pyproject.toml found")
+        sys.exit(0)
+
+    pyproject = parse_pyproject_toml(pyproject_path)
+
+    build_system_requires = get_build_system_requires(pyproject)
+    if build_system_requires is None:
+        logger.warning("No build-system.requires found in pyproject.toml")
+        sys.exit(0)
+
+    relax_packages = get_relax_packages("relaxBuildSystem")
+    remove_packages = get_relax_packages("removeBuildSystem")
+
+    relaxed_requires = relax_requires(
+        build_system_requires, relax_packages, remove_packages
+    )
+
+    relaxed_pyproject = set_build_system_requires(pyproject, relaxed_requires)
+
+    dump_pyproject_toml(pyproject_path, relaxed_pyproject)
diff --git a/pkgs/development/interpreters/python/hooks/relax-build-system-requires-hook.sh b/pkgs/development/interpreters/python/hooks/relax-build-system-requires-hook.sh
new file mode 100644
index 000000000000..4b60ae87fbd1
--- /dev/null
+++ b/pkgs/development/interpreters/python/hooks/relax-build-system-requires-hook.sh
@@ -0,0 +1,14 @@
+# Setup hook for relaxing build-system.requires constraints
+echo "Sourcing relax-build-system-requires-hook"
+
+relaxBuildSystemRequiresHook() {
+    echo "Executing relaxBuildSystemRequires"
+
+    echo "Relaxing build-system requires"
+    @pythonInterpreter@ @hook@
+
+    echo "Finished executing relaxBuildSystemRequires"
+}
+
+echo "Using relaxBuildSystemRequiresHook"
+preBuildPhases+=" relaxBuildSystemRequiresHook"
diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
index d75fea0eaef1..8a0a0a6a6868 100644
--- a/pkgs/development/interpreters/python/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/mk-python-derivation.nix
@@ -21,6 +21,7 @@
 , pythonRemoveBinBytecodeHook
 , pythonRemoveTestsDirHook
 , pythonRuntimeDepsCheckHook
+, relaxBuildSystemRequiresHook
 , setuptoolsBuildHook
 , wheelUnpackHook
 , eggUnpackHook
@@ -254,6 +255,8 @@ let
       pythonCatchConflictsHook
     ] ++ optionals (attrs ? pythonRelaxDeps || attrs ? pythonRemoveDeps) [
       pythonRelaxDepsHook
+    ] ++ optionals (attrs ? relaxBuildSystem || attrs ? removeBuildSystem) [
+      relaxBuildSystemRequiresHook
     ] ++ optionals removeBinBytecode [
       pythonRemoveBinBytecodeHook
     ] ++ optionals (hasSuffix "zip" (attrs.src.name or "")) [
