From: "Mohammed Naser" <mnaser@vexxhost.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stestrCheckHook: init
Date: Thu, 01 May 2025 21:22:35 +0000
Message-ID: <403456.patch.8d6beb23f0f1@nixpkgs.nixlore.dev>
In-Reply-To: <403456@nixpkgs.nixlore.dev>
References: <403456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403456/commits/8d6beb23f0f1b8b901fccf6c44265caa80f03c85
X-GitHub-Login: mnaser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds a useful hook to be used for projects that use stestr,
it is primiative at the moment but covers most scenarios for using
it.

This PR also changes a Python module to start using it, once it
lands, follow up PRs can update all of them to use it tree-wide.
---
 doc/languages-frameworks/python.section.md    |  1 +
 .../interpreters/python/hooks/default.nix     | 13 +++++++++++++
 .../python/hooks/stestr-check-hook.sh         | 19 +++++++++++++++++++
 .../python-modules/osc-placement/default.nix  | 10 ++--------
 4 files changed, 35 insertions(+), 8 deletions(-)
 create mode 100644 pkgs/development/interpreters/python/hooks/stestr-check-hook.sh

diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
index c80cdc9ad148..e489c668d083 100644
--- a/doc/languages-frameworks/python.section.md
+++ b/doc/languages-frameworks/python.section.md
@@ -568,6 +568,7 @@ are used in [`buildPythonPackage`](#buildpythonpackage-function).
 - `pythonRemoveBinBytecode` to remove bytecode from the `/bin` folder.
 - `setuptoolsBuildHook` to build a wheel using `setuptools`.
 - `sphinxHook` to build documentation and manpages using Sphinx.
+- `stestrCheckHook` to run tests with `stestr`.
 - `venvShellHook` to source a Python 3 `venv` at the `venvDir` location. A
   `venv` is created if it does not yet exist. `postVenvCreation` can be used to
   to run commands only after venv is first created.
diff --git a/pkgs/development/interpreters/python/hooks/default.nix b/pkgs/development/interpreters/python/hooks/default.nix
index d80013fa212d..d12d0f82d345 100644
--- a/pkgs/development/interpreters/python/hooks/default.nix
+++ b/pkgs/development/interpreters/python/hooks/default.nix
@@ -438,6 +438,19 @@ in
     } ./setuptools-rust-hook.sh
   ) { };
 
+  stestrCheckHook = callPackage (
+    { makePythonHook }:
+    makePythonHook {
+      name = "stestr-check-hook";
+      propagatedBuildInputs = [
+        stestr
+      ];
+      substitutions = {
+        inherit pythonCheckInterpreter;
+      };
+    } ./stestr-check-hook.sh
+  ) { };
+
   unittestCheckHook = callPackage (
     { makePythonHook }:
     makePythonHook {
diff --git a/pkgs/development/interpreters/python/hooks/stestr-check-hook.sh b/pkgs/development/interpreters/python/hooks/stestr-check-hook.sh
new file mode 100644
index 000000000000..1965d8d05073
--- /dev/null
+++ b/pkgs/development/interpreters/python/hooks/stestr-check-hook.sh
@@ -0,0 +1,19 @@
+# Setup hook for stestr.
+# shellcheck shell=bash
+
+echo "Sourcing stestr-check-hook"
+
+stestrCheckPhase() {
+    echo "Executing stestrCheckPhase"
+    runHook preCheck
+
+    @pythonCheckInterpreter@ -m stestr run
+
+    runHook postCheck
+    echo "Finished executing stestrCheckPhase"
+}
+
+if [[ -z "${dontUseStestrCheck-}" ]] && [[ -z "${installCheckPhase-}" ]]; then
+    echo "Using stestrCheckPhase"
+    appendToVar preDistPhases stestrCheckPhase
+fi
diff --git a/pkgs/development/python-modules/osc-placement/default.nix b/pkgs/development/python-modules/osc-placement/default.nix
index 2a6e26775918..a21a8d383781 100644
--- a/pkgs/development/python-modules/osc-placement/default.nix
+++ b/pkgs/development/python-modules/osc-placement/default.nix
@@ -12,7 +12,7 @@
   pythonOlder,
   setuptools,
   sphinxHook,
-  stestr,
+  stestrCheckHook,
 }:
 
 buildPythonPackage rec {
@@ -53,15 +53,9 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     oslo-serialization
     oslotest
-    stestr
+    stestrCheckHook
   ];
 
-  checkPhase = ''
-    runHook preCheck
-    stestr run
-    runHook postCheck
-  '';
-
   pythonImportsCheck = [ "osc_placement" ];
 
   meta = {
