From: "Thomas Watson" <twatson52@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.editableInstallHook: init
Date: Sat, 04 Nov 2023 03:20:04 +0000
Message-ID: <265375.patch.9d98aa3a9b4a@nixpkgs.nixlore.dev>
In-Reply-To: <265375@nixpkgs.nixlore.dev>
References: <265375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265375/commits/9d98aa3a9b4a3b6145c7313b588a5fa6fff1fe59
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Serves as a replacement for the old and busted `setuptoolsShellHook`. It
needs to be added manually to reduce the magic factor.

Supports `pyproject.toml`-based projects in addition to `setup.py`.
Always runs (vs. detecting the existence of these files) to reduce the
magic factor. If no suitable project is found, then a big red error
message is displayed by `pip` but shell initialization nonetheless
continues as normal.

Documentation is updated to describe existence and usage.
---
 doc/languages-frameworks/python.section.md    | 40 +++++++++++--------
 .../interpreters/python/hooks/default.nix     |  9 +++++
 .../python/hooks/editable-install-hook.sh     | 30 ++++++++++++++
 3 files changed, 62 insertions(+), 17 deletions(-)
 create mode 100644 pkgs/development/interpreters/python/hooks/editable-install-hook.sh

diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
index 19d4496eef51..2d2d2b3658f8 100644
--- a/doc/languages-frameworks/python.section.md
+++ b/doc/languages-frameworks/python.section.md
@@ -458,6 +458,8 @@ Python 2 namespace packages may provide `__init__.py` that collide. In that case
 The following are setup hooks specifically for Python packages. Most of these
 are used in [`buildPythonPackage`](#buildpythonpackage-function).
 
+- `editableInstallHook` to use `pip install -e .` to install the current package
+  in development/editable mode.
 - `eggUnpackhook` to move an egg to the correct folder so it can be installed
   with the `eggInstallHook`
 - `eggBuildHook` to skip building for eggs.
@@ -487,11 +489,9 @@ are used in [`buildPythonPackage`](#buildpythonpackage-function).
 
 ### Development mode {#development-mode}
 
-Development or editable mode is supported. To develop Python packages
-[`buildPythonPackage`](#buildpythonpackage-function) has additional logic inside `shellPhase` to run `pip
-install -e . --prefix $TMPDIR/`for the package.
-
-Warning: `shellPhase` is executed only if `setup.py` exists.
+Development or editable mode is supported. To develop Python packages,
+`editableInstallHook` is required. This adds a `shellPhase` to run `pip
+install -e .` into a temporary prefix for the package.
 
 Given a `default.nix`:
 
@@ -500,7 +500,7 @@ with import <nixpkgs> {};
 
 python3Packages.buildPythonPackage {
   name = "myproject";
-  buildInputs = with python3Packages; [ pyramid ];
+  buildInputs = with python3Packages; [ editableInstallHook pyramid ];
 
   src = ./.;
 }
@@ -1445,23 +1445,26 @@ referencing it using `sphinxHook` from top-level.
 
 ### Develop local package {#develop-local-package}
 
-As a Python developer you're likely aware of [development mode](http://setuptools.readthedocs.io/en/latest/setuptools.html#development-mode)
-(`python setup.py develop`); instead of installing the package this command
-creates a special link to the project code. That way, you can run updated code
-without having to reinstall after each and every change you make. Development
-mode is also available. Let's see how you can use it.
+As a Python developer you're likely aware of
+[development mode](https://setuptools.pypa.io/en/latest/userguide/development_mode.html)
+(`pip install -e`). Instead of installing the package this command creates a
+special link to the project code. That way, you can run updated code without
+having to reinstall after each and every change you make. Development mode is
+also available in Nix. Let's see how you can use it.
 
 In the previous Nix expression the source was fetched from a url. We can also
 refer to a local source instead using `src = ./path/to/source/tree;`
 
-If we create a `shell.nix` file which calls [`buildPythonPackage`](#buildpythonpackage-function), and if `src`
-is a local source, and if the local source has a `setup.py`, then development
-mode is activated.
+If we create a `shell.nix` file which calls
+[`buildPythonPackage`](#buildpythonpackage-function) and if
+`editableInstallHook` is added, then development mode will be activated when
+`nix-shell` is run using that file.
 
 In the following example, we create a simple environment that has a Python 3.11
 version of our package in it, as well as its dependencies and other packages we
-like to have in the environment, all specified with [`propagatedBuildInputs`](#var-stdenv-propagatedBuildInputs).
-Indeed, we can just add any package we like to have in our environment to
+like to have in the environment, all specified with
+[`propagatedBuildInputs`](#var-stdenv-propagatedBuildInputs). Indeed, we can
+just add any package we like to have in our environment to
 [`propagatedBuildInputs`](#var-stdenv-propagatedBuildInputs).
 
 ```nix
@@ -1471,6 +1474,8 @@ with python311Packages;
 buildPythonPackage rec {
   name = "mypackage";
   src = ./path/to/package/source;
+  nativeBuildInputs = [ editableInstallHook ];
+
   propagatedBuildInputs = [
     pytest
     numpy
@@ -1480,7 +1485,8 @@ buildPythonPackage rec {
 ```
 
 It is important to note that due to how development mode is implemented on Nix
-it is not possible to have multiple packages simultaneously in development mode.
+it is not possible to have multiple packages simultaneously in development mode
+using this method.
 
 ### Organising your packages {#organising-your-packages}
 
diff --git a/pkgs/development/interpreters/python/hooks/default.nix b/pkgs/development/interpreters/python/hooks/default.nix
index 84943cc73c3b..ab3d2c44350f 100644
--- a/pkgs/development/interpreters/python/hooks/default.nix
+++ b/pkgs/development/interpreters/python/hooks/default.nix
@@ -24,6 +24,15 @@ in {
       propagatedBuildInputs = [];
     } ./conda-unpack-hook.sh) {};
 
+  editableInstallHook = disabledIf (!isPy3k) (callPackage ({ makePythonHook, pip, setuptools, wheel }:
+    makePythonHook {
+      name = "editable-install-hook";
+      propagatedBuildInputs = [ pip setuptools wheel ];
+      substitutions = {
+        inherit pythonInterpreter pythonSitePackages;
+      };
+    } ./editable-install-hook.sh) {});
+
   eggBuildHook = callPackage ({ makePythonHook }:
     makePythonHook {
       name = "egg-build-hook.sh";
diff --git a/pkgs/development/interpreters/python/hooks/editable-install-hook.sh b/pkgs/development/interpreters/python/hooks/editable-install-hook.sh
new file mode 100644
index 000000000000..7c6e0e69a536
--- /dev/null
+++ b/pkgs/development/interpreters/python/hooks/editable-install-hook.sh
@@ -0,0 +1,30 @@
+editableInstallHook() {
+    echo "Executing editableInstallHook"
+    runHook preShellHook
+
+    # We make a temporary directory to hold the editable install. We don't
+    # really have a way to clean it up as it must exist past the shell lifetime
+    # for tools like direnv to work properly. However, the total contents are
+    # only a few kilobytes (independent of the size of the edited package) and
+    # the operating system will clean it up e.g. on reboot.
+    tmp_path=$(mktemp -d)
+    export PATH="$tmp_path/bin:$PATH"
+    export PYTHONPATH="$tmp_path/@pythonSitePackages@:$PYTHONPATH"
+    mkdir -p "$tmp_path/@pythonSitePackages@"
+    eval "@pythonInterpreter@ -m pip install -e . --prefix $tmp_path \
+      --no-build-isolation >&2"
+
+    # Process pth file installed in tmp path. This allows one to actually import
+    # the editable installation. Note site.addsitedir appends, not prepends,
+    # new paths. Hence, it is not possible to override an existing installation
+    # of the package. https://github.com/pypa/setuptools/issues/2612
+    export NIX_PYTHONPATH="$tmp_path/@pythonSitePackages@:${NIX_PYTHONPATH-}"
+
+    runHook postShellHook
+    echo "Finished executing editableInstallHook"
+}
+
+if [ -z "${dontUseEditableInstallHook:-}" ] && [ -z "${shellHook-}" ]; then
+    echo "Using editableInstallHook"
+    shellHook=editableInstallHook
+fi
