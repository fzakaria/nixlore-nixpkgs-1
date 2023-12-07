From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildPythonPackage: Reimplement `format = "setuptools"` in terms of `format = "pyproject"`.
Date: Thu, 07 Dec 2023 13:09:49 +0000
Message-ID: <272678.patch.83d0431d46b0@nixpkgs.nixlore.dev>
In-Reply-To: <272678@nixpkgs.nixlore.dev>
References: <272678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272678/commits/83d0431d46b0bbd2991f6ddeb5d23dfcc74fa807
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change reimplements the behaviour of `format = "setuptools"` to use `pypaBuildHook`, allowing us to deprecate `setuptoolsBuildHook`.

To accomplish compatibility with the any unchanged expressions `pyprojectSetuptoolsLegacyHook` was created.

The hook is responsible for three things:
- Remaps `setupPyGlobalFlags` to `pypaBuildFlags`
- Remaps `setupPyBuildFlags` to `pypaBuildFlags`
- Patches `pyproject.toml` to opt out of the build-system declared and to use setuptools's legacy backend instead.
  Tools such as Flit and older versions of Poetry generates setup.py files for backwards compatibility with older pre PEP-517 tooling.
  Such behaviour causes issues when we're building in PEP-517 mode, because `build` will try to import the defined build backend which was never added as a build input when `format = "setuptools"` was set.
  When `format = "setuptools"` is passed to `buildPythonPackage` it will forcibly use setuptools PEP-517 legacy backend.
---
 .../interpreters/python/hooks/default.nix     | 27 +++++++++++++
 .../pyproject-setuptools-legacy-hook-patch.py | 40 +++++++++++++++++++
 .../hooks/pyproject-setuptools-legacy-hook.sh | 28 +++++++++++++
 .../python/mk-python-derivation.nix           | 11 +++--
 4 files changed, 102 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/development/interpreters/python/hooks/pyproject-setuptools-legacy-hook-patch.py
 create mode 100644 pkgs/development/interpreters/python/hooks/pyproject-setuptools-legacy-hook.sh

diff --git a/pkgs/development/interpreters/python/hooks/default.nix b/pkgs/development/interpreters/python/hooks/default.nix
index c61cd77fc7ec..f7c5b5d20dca 100644
--- a/pkgs/development/interpreters/python/hooks/default.nix
+++ b/pkgs/development/interpreters/python/hooks/default.nix
@@ -97,6 +97,33 @@ in {
       inherit (pythonOnBuildForHost.pkgs) installer;
     };
 
+  # Patches pyproject.toml to point use setuptools in legacy mode as documented in https://pip.pypa.io/en/stable/reference/build-system/pyproject-toml/#fallback-behaviour
+  # Tools such as Flit and older versions of Poetry generates setup.py files for backwards compatibility with older pre PEP-517 tooling.
+  # We rely on this file when passing using `buildPythonPackage { format = "setuptools"; }`.
+  #
+  # This hook exists to opt out of whatever the project has defined as their build system when `buildPythonPackage` is called with `format = "setuptools"`,
+  # avoiding having to add PEP-517 build systems in the transition period where we standardize on building with `pypaBuildHook`.
+  pyprojectSetuptoolsLegacyHook = callPackage ({ makePythonHook, stdenvNoCC, substituteAll, tomlkit }:
+    makePythonHook {
+      name = "pyproject-setuptools-legacy-hook";
+      substitutions = {
+        inherit pythonInterpreter;
+        patchScript = substituteAll {
+          src = ./pyproject-setuptools-legacy-hook-patch.py;
+          # Use only sources from tomlkit to avoid infinite recursion.
+          # It's a pure Python package that we can just import.
+          tomlkit = stdenvNoCC.mkDerivation {
+            pname = "tomlkit-src";
+            inherit (tomlkit) src version;
+            dontConfigure = true;
+            dontBuild = true;
+            dontFixup = true;
+            installPhase = "mkdir $out && cp -r tomlkit $out";
+          };
+        };
+      };
+    } ./pyproject-setuptools-legacy-hook.sh) {};
+
   pytestCheckHook = callPackage ({ makePythonHook, pytest }:
     makePythonHook {
       name = "pytest-check-hook";
diff --git a/pkgs/development/interpreters/python/hooks/pyproject-setuptools-legacy-hook-patch.py b/pkgs/development/interpreters/python/hooks/pyproject-setuptools-legacy-hook-patch.py
new file mode 100644
index 000000000000..f78c28f8cd35
--- /dev/null
+++ b/pkgs/development/interpreters/python/hooks/pyproject-setuptools-legacy-hook-patch.py
@@ -0,0 +1,40 @@
+# Patch pyproject.toml to use setuptools in legacy mode as a PEP-517 builder.
+#
+# https://pip.pypa.io/en/stable/reference/build-system/pyproject-toml/#fallback-behaviour
+
+import sys; sys.path.append("@tomlkit@")
+import tomlkit
+
+
+BUILD_BACKEND = "setuptools.build_meta:__legacy__"
+
+
+if __name__ == "__main__":
+    # If package has no pyproject.toml fallback behaviour is already in effect.
+    try:
+        with open("pyproject.toml") as fd:
+            pyproject = tomlkit.load(fd)
+    except FileNotFoundError:
+        exit(0)
+
+    # If package has no build-system legacy fallback behaviour is already in effect.
+    try:
+        build_system = pyproject["build-system"]
+    except KeyError:
+        exit(0)
+
+    # Some packages (like skia-pathops) defines build-system.requires but not build-system.build-backend.
+    # This signifies that it's building using the setuptools legacy builder, but with additional requirements like cython.
+    # Skia-pathops in particular parses pyproject.toml at build time to check it's minimum cython version, meaning that
+    # it's unsafe simply always apply this patching, so we only do so when strictly necessary.
+    try:
+        if build_system["build-backend"] == BUILD_BACKEND:
+            exit(0)
+    except KeyError:
+        exit(0)
+
+    build_system["requires"] = ["setuptools>=40.8.0", "wheel"]
+    build_system["build-backend"] = BUILD_BACKEND
+
+    with open("pyproject.toml", "w") as fd:
+        tomlkit.dump(pyproject, fd)
diff --git a/pkgs/development/interpreters/python/hooks/pyproject-setuptools-legacy-hook.sh b/pkgs/development/interpreters/python/hooks/pyproject-setuptools-legacy-hook.sh
new file mode 100644
index 000000000000..b493efe6a90d
--- /dev/null
+++ b/pkgs/development/interpreters/python/hooks/pyproject-setuptools-legacy-hook.sh
@@ -0,0 +1,28 @@
+pyprojectSetuptoolsLegacyFlagsHook() {
+    echo "Executing pyprojectSetuptoolsLegacyFlagsHook"
+
+    if [ -n "$setupPyGlobalFlags" ]; then
+        for f in $setupPyGlobalFlags; do
+            pypaBuildFlags+=" --config-setting=--global-option=$f"
+        done
+    fi
+
+    if [ -n "$setupPyBuildFlags" ]; then
+        for f in $setupPyBuildFlags; do
+            pypaBuildFlags+=" --config-setting=--build-option=$f"
+        done
+    fi
+}
+
+pyprojectSetuptoolsLegacyPatchHook() {
+    echo "Executing setuptoolsPyprojectLegacyPatchHook"
+
+    if ! test -f pyproject.toml; then
+        return
+    fi
+
+    @pythonInterpreter@ @patchScript@
+}
+
+postPatchHooks+=(pyprojectSetuptoolsLegacyPatchHook)
+preConfigureHooks+=(pyprojectSetuptoolsLegacyFlagsHook)
diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
index 0d6ab2224991..5185230a323e 100644
--- a/pkgs/development/interpreters/python/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/mk-python-derivation.nix
@@ -11,8 +11,10 @@
 , namePrefix
 , update-python-libraries
 , setuptools
+, wheel
 , pypaBuildHook
 , pypaInstallHook
+, pyprojectSetuptoolsLegacyHook
 , pythonCatchConflictsHook
 , pythonImportsCheckHook
 , pythonNamespacesHook
@@ -21,7 +23,6 @@
 , pythonRemoveBinBytecodeHook
 , pythonRemoveTestsDirHook
 , pythonRuntimeDepsCheckHook
-, setuptoolsBuildHook
 , setuptoolsCheckHook
 , wheelUnpackHook
 , eggUnpackHook
@@ -259,9 +260,11 @@ let
       pythonRemoveBinBytecodeHook
     ] ++ optionals (hasSuffix "zip" (attrs.src.name or "")) [
       unzip
-    ] ++ optionals (format' == "setuptools") [
-      setuptoolsBuildHook
-    ] ++ optionals (format' == "pyproject") [(
+    ] ++ lib.optionals (format' == "setuptools") [
+      pyprojectSetuptoolsLegacyHook
+      setuptools
+      wheel
+    ] ++ lib.optionals (format' == "pyproject" || format' == "setuptools") [(
       if isBootstrapPackage then
         pypaBuildHook.override {
           inherit (python.pythonOnBuildForHost.pkgs.bootstrap) build;
