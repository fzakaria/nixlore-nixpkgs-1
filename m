From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] fixup! python3Packages.relaxBuildSystemRequiresHook: init
Date: Wed, 31 Jul 2024 15:02:24 +0000
Message-ID: <331315.patch.c97492174809@nixpkgs.nixlore.dev>
In-Reply-To: <331315@nixpkgs.nixlore.dev>
References: <331315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331315/commits/c9749217480932d6d68eee0f4336beeebe7725d8
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/python/hooks/default.nix     |   7 +-
 .../relax-build-system-requires-hook-test.nix |  28 ----
 .../hooks/relax-build-system-requires-hook.py | 106 -------------
 .../hooks/relax-build-system-requires-hook.sh |  14 --
 .../relax-build-system-requires-hook/_hook.py | 147 ++++++++++++++++++
 .../_setup_shim.py                            |  52 +++++++
 .../relax-build-system-requires-hook/hook.sh  |  15 ++
 .../relax_build_system_requires_utils.py      |  44 ++++++
 .../tests.nix                                 | 134 ++++++++++++++++
 9 files changed, 396 insertions(+), 151 deletions(-)
 delete mode 100644 pkgs/development/interpreters/python/hooks/relax-build-system-requires-hook-test.nix
 delete mode 100644 pkgs/development/interpreters/python/hooks/relax-build-system-requires-hook.py
 delete mode 100644 pkgs/development/interpreters/python/hooks/relax-build-system-requires-hook.sh
 create mode 100644 pkgs/development/interpreters/python/hooks/relax-build-system-requires-hook/_hook.py
 create mode 100644 pkgs/development/interpreters/python/hooks/relax-build-system-requires-hook/_setup_shim.py
 create mode 100644 pkgs/development/interpreters/python/hooks/relax-build-system-requires-hook/hook.sh
 create mode 100644 pkgs/development/interpreters/python/hooks/relax-build-system-requires-hook/relax_build_system_requires_utils.py
 create mode 100644 pkgs/development/interpreters/python/hooks/relax-build-system-requires-hook/tests.nix

diff --git a/pkgs/development/interpreters/python/hooks/default.nix b/pkgs/development/interpreters/python/hooks/default.nix
index 91eb6652f700..ef0f44db8e6b 100644
--- a/pkgs/development/interpreters/python/hooks/default.nix
+++ b/pkgs/development/interpreters/python/hooks/default.nix
@@ -199,12 +199,13 @@ in {
       ];
       substitutions = {
         inherit pythonInterpreter;
-        hook = ./relax-build-system-requires-hook.py;
+        hook = ./relax-build-system-requires-hook/_hook.py;
+        hookdir = ./relax-build-system-requires-hook;
       };
-      passthru.tests = callPackage ./relax-build-system-requires-hook-test.nix {
+      passthru.tests = callPackage ./relax-build-system-requires-hook/tests.nix {
         inherit pythonOnBuildForHost;
       };
-    } ./relax-build-system-requires-hook.sh) {};
+    } ./relax-build-system-requires-hook/hook.sh) {};
 
   setuptoolsBuildHook = callPackage ({ makePythonHook, setuptools, wheel }:
     makePythonHook {
diff --git a/pkgs/development/interpreters/python/hooks/relax-build-system-requires-hook-test.nix b/pkgs/development/interpreters/python/hooks/relax-build-system-requires-hook-test.nix
deleted file mode 100644
index 19b5d7034602..000000000000
--- a/pkgs/development/interpreters/python/hooks/relax-build-system-requires-hook-test.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{ pythonOnBuildForHost, runCommand }:
-let
-  # pyproject.toml which has unnecessary version constraints in build-system.requires
-  pyprojectToml = builtins.toFile "pyproject.toml" ''
-    [project]
-    name = "relax-build-system-requires-hook-test"
-    version = "1.0.0"
-    [build-system]
-    requires = ["setuptools==0.0.0", 'name[foo]>=2,<3; python_version>"2.0"']
-  '';
-  # the source of the example project
-  projectSource = runCommand "my-project-source" { } ''
-    mkdir -p $out/src
-    cp ${pyprojectToml} $out/pyproject.toml
-    touch $out/src/__init__.py
-  '';
-in
-pythonOnBuildForHost.pkgs.buildPythonPackage {
-  pname = "relax-build-system-requires-hook-test";
-  version = "1.0.0";
-  pyproject = true;
-
-  src = projectSource;
-
-  build-system = [ pythonOnBuildForHost.pkgs.setuptools ];
-  relaxBuildSystem = [ "setuptools" ];
-  removeBuildSystem = [ "name" ];
-}
diff --git a/pkgs/development/interpreters/python/hooks/relax-build-system-requires-hook.py b/pkgs/development/interpreters/python/hooks/relax-build-system-requires-hook.py
deleted file mode 100644
index a98e570c6489..000000000000
--- a/pkgs/development/interpreters/python/hooks/relax-build-system-requires-hook.py
+++ /dev/null
@@ -1,106 +0,0 @@
-#!/usr/bin/env python3
-"""
-The relaxBuildSystemRequiresHook remove the `build-system.requires`
-version constraint.
-
-If there is no pyproject.toml or no build-system.requires table,
-do nothing.
-"""
-
-from __future__ import annotations
-
-import os
-import sys
-from logging import getLogger
-from pathlib import Path
-from typing import Literal
-
-from packaging.requirements import Requirement
-from tomlkit import TOMLDocument, parse, dumps
-from tomlkit.items import Array
-
-logger = getLogger(__name__)
-
-
-def parse_pyproject_toml(path: Path) -> TOMLDocument:
-    with path.open("r") as f:
-        pyproject = parse(f.read())
-    return pyproject
-
-
-def dump_pyproject_toml(path: Path, pyproject: TOMLDocument) -> None:
-    with path.open("w") as f:
-        f.write(dumps(pyproject))
-
-
-def get_build_system_requires(pyproject: TOMLDocument) -> Array | None:
-    return pyproject.get("build-system", {}).get("requires")
-
-
-def set_build_system_requires(
-    pyproject: TOMLDocument, requires: list[str]
-) -> TOMLDocument:
-    pyproject["build-system"]["requires"] = requires
-    return pyproject
-
-
-def get_relax_packages(
-    env_var: Literal["relaxBuildSystem", "removeBuildSystem"],
-) -> list[str]:
-    """Get the list of packages to relax constraints from the environment variable.
-
-    Args:
-        env_var: The name of the environment variable to be processed.
-
-    Returns:
-        A list of package names that relax constraints.
-    """
-    relax_packages = os.getenv(env_var)
-    return relax_packages.split() if (relax_packages is not None) else []
-
-
-def relax_requires(
-    build_system_requires: Array,
-    relax_packages: list[str] = [],
-    remove_packages: list[str] = [],
-) -> list[str]:
-    """Relax constraints for given packages.
-
-    Args:
-        build_system_requires: Requirements before relaxing constraints.
-        relax_packages: List of packages whose constraints should be relaxed.
-        remove_packages: List of packages that should be removed.
-
-    Returns:
-        A list of requirements with the specified packages relaxed or removed.
-    """
-    return [
-        relaxed_package if relaxed_package in relax_packages else package
-        for package in build_system_requires
-        if (relaxed_package := Requirement(package).name) not in remove_packages
-    ]
-
-
-if __name__ == "__main__":
-    pyproject_path = Path("./pyproject.toml")
-    if not pyproject_path.exists():
-        logger.warning("No pyproject.toml found")
-        sys.exit(0)
-
-    pyproject = parse_pyproject_toml(pyproject_path)
-
-    build_system_requires = get_build_system_requires(pyproject)
-    if build_system_requires is None:
-        logger.warning("No build-system.requires found in pyproject.toml")
-        sys.exit(0)
-
-    relax_packages = get_relax_packages("relaxBuildSystem")
-    remove_packages = get_relax_packages("removeBuildSystem")
-
-    relaxed_requires = relax_requires(
-        build_system_requires, relax_packages, remove_packages
-    )
-
-    relaxed_pyproject = set_build_system_requires(pyproject, relaxed_requires)
-
-    dump_pyproject_toml(pyproject_path, relaxed_pyproject)
diff --git a/pkgs/development/interpreters/python/hooks/relax-build-system-requires-hook.sh b/pkgs/development/interpreters/python/hooks/relax-build-system-requires-hook.sh
deleted file mode 100644
index 4b60ae87fbd1..000000000000
--- a/pkgs/development/interpreters/python/hooks/relax-build-system-requires-hook.sh
+++ /dev/null
@@ -1,14 +0,0 @@
-# Setup hook for relaxing build-system.requires constraints
-echo "Sourcing relax-build-system-requires-hook"
-
-relaxBuildSystemRequiresHook() {
-    echo "Executing relaxBuildSystemRequires"
-
-    echo "Relaxing build-system requires"
-    @pythonInterpreter@ @hook@
-
-    echo "Finished executing relaxBuildSystemRequires"
-}
-
-echo "Using relaxBuildSystemRequiresHook"
-preBuildPhases+=" relaxBuildSystemRequiresHook"
diff --git a/pkgs/development/interpreters/python/hooks/relax-build-system-requires-hook/_hook.py b/pkgs/development/interpreters/python/hooks/relax-build-system-requires-hook/_hook.py
new file mode 100644
index 000000000000..4cd9690d3614
--- /dev/null
+++ b/pkgs/development/interpreters/python/hooks/relax-build-system-requires-hook/_hook.py
@@ -0,0 +1,147 @@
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
+from configparser import ConfigParser
+from logging import getLogger
+from pathlib import Path
+
+from tomlkit import TOMLDocument, parse, dumps
+from tomlkit.items import Array
+
+import relax_build_system_requires_utils
+
+
+logger = getLogger(__name__)
+
+
+def load_pyproject_toml(path: Path) -> TOMLDocument:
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
+def relax_pyproject_toml(path: Path, relax_packages, remove_packages) -> None:
+    pyproject = load_pyproject_toml(path)
+
+    build_system_requires = get_build_system_requires(pyproject)
+    if build_system_requires is None:
+        logger.warning("No build-system.requires found in pyproject.toml")
+        return
+    relaxed_requires = relax_build_system_requires_utils.relax_requires(
+        build_system_requires, relax_packages, remove_packages
+    )
+
+    relaxed_pyproject = set_build_system_requires(pyproject, relaxed_requires)
+
+    dump_pyproject_toml(path, relaxed_pyproject)
+
+
+def load_setup_cfg(path: Path) -> ConfigParser:
+    cfg = ConfigParser()
+    cfg.read(path)
+    return cfg
+
+
+def dump_setup_cfg(path: Path, cfg: ConfigParser) -> None:
+    with path.open("w") as f:
+        cfg.write(f)
+
+
+def get_setup_requires(cfg: ConfigParser) -> list[str] | None:
+    try:
+        raw_setup_requires = cfg["options"]["setup_requires"]
+        return list(filter(lambda x: x != "", raw_setup_requires.split("\n")))
+    except KeyError:
+        return None
+
+
+def set_setup_requires(cfg: ConfigParser, requires: list[str]) -> ConfigParser:
+    cfg["options"]["setup_requires"] = "\n".join([""] + requires)
+    return cfg
+
+
+def relax_setup_cfg(path: Path, relax_packages, remove_packages) -> None:
+    setup_cfg = load_setup_cfg(path)
+
+    setup_requires = get_setup_requires(setup_cfg)
+    if setup_requires is None:
+        logger.warning("No options.setup_requires found in setup.cfg")
+        return
+    relaxed_requires = relax_build_system_requires_utils.relax_requires(
+        setup_requires, relax_packages, remove_packages
+    )
+
+    relaxed_setup_cfg = set_setup_requires(setup_cfg, relaxed_requires)
+
+    if os.getenv("removeTestsRequire"):
+        try:
+            del relaxed_setup_cfg["options"]["tests_require"]
+        except KeyError:
+            logger.exception("No options.tests_require found in setup.cfg")
+
+    dump_setup_cfg(path, relaxed_setup_cfg)
+
+
+def patch_setuppy(path: Path) -> None:
+    """
+
+    Args:
+        path:
+    """
+    with path.open("r") as f:
+        setuppy = f.readlines()
+
+    setuppy.insert(0, "import _setup_shim\n")
+    with path.open("w") as f:
+        f.writelines(setuppy)
+
+
+if __name__ == "__main__":
+    pyproject_path = Path("./pyproject.toml")
+    setup_py_path = Path("./setup.py")
+    setup_cfg_path = Path("./setup.cfg")
+
+    if setup_py_path.exists():
+        patch_setuppy(setup_py_path)
+
+        if (not pyproject_path.exists()) and (not setup_cfg_path.exists()):
+            sys.exit(0)
+
+    relax_packages = relax_build_system_requires_utils.get_relax_packages(
+        "relaxBuildSystem"
+    )
+    remove_packages = relax_build_system_requires_utils.get_relax_packages(
+        "removeBuildSystem"
+    )
+
+    if pyproject_path.exists():
+        relax_pyproject_toml(pyproject_path, relax_packages, remove_packages)
+
+    if setup_cfg_path.exists():
+        relax_setup_cfg(setup_cfg_path, relax_packages, remove_packages)
diff --git a/pkgs/development/interpreters/python/hooks/relax-build-system-requires-hook/_setup_shim.py b/pkgs/development/interpreters/python/hooks/relax-build-system-requires-hook/_setup_shim.py
new file mode 100644
index 000000000000..f27890f7726e
--- /dev/null
+++ b/pkgs/development/interpreters/python/hooks/relax-build-system-requires-hook/_setup_shim.py
@@ -0,0 +1,52 @@
+""" """
+
+from __future__ import annotations
+
+import os
+from logging import getLogger
+
+import setuptools
+from setuptools import setup as _orig
+
+import relax_build_system_requires_utils
+
+
+logger = getLogger(__name__)
+
+SETUP_REQUIRES = "setup_requires"
+TESTS_REQUIRE = "tests_require"
+
+
+def setup_shim(*args, **kwargs):
+    raw_setup_requires: str | list[str] = kwargs.get(SETUP_REQUIRES, "")
+    if isinstance(raw_setup_requires, list):
+        setup_requires = raw_setup_requires
+    else:
+        setup_requires = list(filter(lambda x: x != "", raw_setup_requires.split("\n")))
+
+    relax_packages = relax_build_system_requires_utils.get_relax_packages(
+        "relaxBuildSystem"
+    )
+    logger.info(f"relaxing {relax_packages} from setup_requires")
+
+    remove_packages = relax_build_system_requires_utils.get_relax_packages(
+        "removeBuildSystem"
+    )
+    logger.info(f"removing {remove_packages} from setup_requires")
+
+    relaxed_setup_requires = relax_build_system_requires_utils.relax_requires(
+        setup_requires, relax_packages, remove_packages
+    )
+
+    kwargs[SETUP_REQUIRES] = relaxed_setup_requires
+
+    if os.getenv("removeTestsRequire"):
+        if kwargs.get(TESTS_REQUIRE):
+            del kwargs[TESTS_REQUIRE]
+        else:
+            logger.warning(f"No {TESTS_REQUIRE} found in setup.py")
+
+    _orig(*args, **kwargs)
+
+
+setuptools.setup = setup_shim
diff --git a/pkgs/development/interpreters/python/hooks/relax-build-system-requires-hook/hook.sh b/pkgs/development/interpreters/python/hooks/relax-build-system-requires-hook/hook.sh
new file mode 100644
index 000000000000..f6b9c608f372
--- /dev/null
+++ b/pkgs/development/interpreters/python/hooks/relax-build-system-requires-hook/hook.sh
@@ -0,0 +1,15 @@
+# Setup hook for relaxing build-system.requires constraints
+echo "Sourcing relax-build-system-requires-hook"
+
+relaxBuildSystemRequiresHook() {
+    echo "Executing relaxBuildSystemRequires"
+
+    echo "Relaxing build-system requires"
+    export PYTHONPATH=$PYTHONPATH:@hookdir@
+    @pythonInterpreter@ @hook@
+
+    echo "Finished executing relaxBuildSystemRequires"
+}
+
+echo "Using relaxBuildSystemRequiresHook"
+preBuildPhases+=" relaxBuildSystemRequiresHook"
diff --git a/pkgs/development/interpreters/python/hooks/relax-build-system-requires-hook/relax_build_system_requires_utils.py b/pkgs/development/interpreters/python/hooks/relax-build-system-requires-hook/relax_build_system_requires_utils.py
new file mode 100644
index 000000000000..ae15025c542a
--- /dev/null
+++ b/pkgs/development/interpreters/python/hooks/relax-build-system-requires-hook/relax_build_system_requires_utils.py
@@ -0,0 +1,44 @@
+from __future__ import annotations
+
+import os
+from collections.abc import Iterable
+from typing import Literal
+
+from packaging.requirements import Requirement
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
+    build_system_requires: Iterable[str],
+    relax_packages: Iterable[str] = [],
+    remove_packages: Iterable[str] = [],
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
diff --git a/pkgs/development/interpreters/python/hooks/relax-build-system-requires-hook/tests.nix b/pkgs/development/interpreters/python/hooks/relax-build-system-requires-hook/tests.nix
new file mode 100644
index 000000000000..c3b0be448689
--- /dev/null
+++ b/pkgs/development/interpreters/python/hooks/relax-build-system-requires-hook/tests.nix
@@ -0,0 +1,134 @@
+{ pythonOnBuildForHost, runCommand }:
+let
+  # pyproject.toml which has unnecessary version constraints in build-system.requires
+  pyprojectToml = runCommand "pyproject_toml" { } ''
+    mkdir $out
+    cat <<EOF > $out/pyproject.toml
+    [project]
+    name = "relax-build-system-requires-hook-test"
+    version = "1.0.0"
+    [build-system]
+    requires = ["setuptools==0.0.0", 'dummy[foo]>=2,<3; python_version>"2.0"']
+    EOF
+  '';
+
+  setupPy = runCommand "setup_py" { } ''
+    mkdir $out
+    cat <<EOF > $out/setup.py
+    from setuptools import setup
+
+    setup(
+      setup_requires = [ "setuptools==0.0.0", 'dummy[foo]>=2,<3; python_version>"2.0"' ],
+      name = "relax-build-system-requires-hook-test",
+      version = "1.0.0",
+      tests_require = [ "deprecated_arg" ],
+    )
+    EOF
+  '';
+
+  setupPyWithRequirementsFile = runCommand "setup_py-with-requirements-file" { } ''
+    mkdir $out
+    cat <<EOF > $out/setup_requirements.txt
+    setuptools==0.0.0
+    dummy[foo]>=2,<3; python_version>"2.0"
+    EOF
+
+    cat <<EOF > $out/setup.py
+    import pathlib
+
+    from setuptools import setup
+
+    setup_requires = pathlib.Path("setup_requirements.txt").read_text()
+
+    setup(
+      setup_requires = setup_requires,
+      name = "relax-build-system-requires-hook-test",
+      version = "1.0.0",
+    )
+    EOF
+  '';
+
+  setupCfg = runCommand "setup_cfg" { } ''
+    mkdir $out
+    cat <<EOF > $out/setup.py
+    from setuptools import setup
+
+    setup()
+    EOF
+
+    cat <<EOF > $out/setup.cfg
+    [metadata]
+    name = relax-build-system-requires-hook-test
+    version = 1.0.0
+
+    [options]
+    setup_requires =
+      setuptools==0.0.0
+      dummy[foo]>=2,<3; python_version>"2.0"
+    tests_require =
+      deprecated_arg
+    EOF
+  '';
+
+  # the source of the example project
+  projectSource =
+    config:
+    runCommand "my-project-source" { } ''
+      mkdir -p $out/src
+      install ${config}/* -t $out
+      touch $out/src/__init__.py
+    '';
+in
+{
+  pyproject = pythonOnBuildForHost.pkgs.buildPythonPackage {
+    pname = "relax-build-system-requires-hook-pyproject-test";
+    version = "1.0.0";
+    pyproject = true;
+
+    src = projectSource pyprojectToml;
+
+    build-system = [ pythonOnBuildForHost.pkgs.setuptools ];
+    relaxBuildSystem = [ "setuptools" ];
+    removeBuildSystem = [ "dummy" ];
+  };
+
+  setuppy = pythonOnBuildForHost.pkgs.buildPythonPackage {
+    # list[str] is expected as setup_requires
+    pname = "relax-build-system-requires-hook-setuppy-test";
+    version = "1.0.0";
+    pyproject = true;
+
+    src = projectSource setupPy;
+
+    build-system = [ pythonOnBuildForHost.pkgs.setuptools ];
+    relaxBuildSystem = [ "setuptools" ];
+    removeBuildSystem = [ "dummy" ];
+    removeTestsRequire = true;
+  };
+
+  setuppyWithRequirementsFile = pythonOnBuildForHost.pkgs.buildPythonPackage {
+    # str is expected as setup_requires
+    pname = "relax-build-system-requires-hook-setuppy-with-requirements-file-test";
+    version = "1.0.0";
+    pyproject = true;
+
+    src = projectSource setupPyWithRequirementsFile;
+
+    build-system = [ pythonOnBuildForHost.pkgs.setuptools ];
+    relaxBuildSystem = [ "setuptools" ];
+    removeBuildSystem = [ "dummy" ];
+  };
+
+  setupcfg = pythonOnBuildForHost.pkgs.buildPythonPackage {
+    pname = "relax-build-system-requires-hook-setupcfg-test";
+    version = "1.0.0";
+    pyproject = true;
+
+    src = projectSource setupCfg;
+
+    build-system = [ pythonOnBuildForHost.pkgs.setuptools ];
+    relaxBuildSystem = [ "setuptools" ];
+    removeBuildSystem = [ "dummy" ];
+    removeTestsRequire = true;
+  };
+}
