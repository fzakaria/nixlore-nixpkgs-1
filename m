From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3Packages.buildPythonPackage: redirect pre/postCheck to pre/postInstallCheck
Date: Wed, 05 Feb 2025 15:17:22 +0000
Message-ID: <379637.patch.8da48e1628ad@nixpkgs.nixlore.dev>
In-Reply-To: <379637@nixpkgs.nixlore.dev>
References: <379637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379637/commits/8da48e1628ada7c90228032a234621384488db8e
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Goal: Unify the <pkg>.overrideAttrs interface for Python packages.

Concatenate check arguments to installCheck arguments
if the former is specified
except for installCheckPhase and doInstallCheck.

Use preInstallCheck/postInstallCheck in buildPython* setup hooks.

When both installCheckPhase and checkPhase are specified,
take only installCheckPhase with a warning.

When the checkPhase argument is specified instead of installCheckPhase,
replace `runHook pre/postCheck` with `runHook pre/postInstallCheck`
before passing as `installCheckPhase`.

Always specify installCheckPhase, preInstallCheck, postInstallCheck
for stdenv.mkDerivation;
use empty string ("") as default value
(for pytestCheckHook and unittestCheckHook).
---
 .../python/hooks/pytest-check-hook.sh         |  4 +-
 .../python/hooks/unittest-check-hook.sh       |  4 +-
 .../python/mk-python-derivation.nix           | 38 +++++++++++++++++--
 3 files changed, 39 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh b/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh
index 84643a3b50ca..6af363cf4a6c 100644
--- a/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh
+++ b/pkgs/development/interpreters/python/hooks/pytest-check-hook.sh
@@ -22,7 +22,7 @@ function _pytestIncludeExcludeExpr() {
 
 function pytestCheckPhase() {
     echo "Executing pytestCheckPhase"
-    runHook preCheck
+    runHook preInstallCheck
 
     # Compose arguments
     local -a flagsArray=(-m pytest)
@@ -90,7 +90,7 @@ EOF
     echoCmd 'pytest flags' "${flagsArray[@]}"
     @pythonCheckInterpreter@ "${flagsArray[@]}"
 
-    runHook postCheck
+    runHook postInstallCheck
     echo "Finished executing pytestCheckPhase"
 }
 
diff --git a/pkgs/development/interpreters/python/hooks/unittest-check-hook.sh b/pkgs/development/interpreters/python/hooks/unittest-check-hook.sh
index 3ee947e278e6..0fa8ee5203f6 100644
--- a/pkgs/development/interpreters/python/hooks/unittest-check-hook.sh
+++ b/pkgs/development/interpreters/python/hooks/unittest-check-hook.sh
@@ -5,7 +5,7 @@ echo "Sourcing unittest-check-hook"
 
 unittestCheckPhase() {
     echo "Executing unittestCheckPhase"
-    runHook preCheck
+    runHook preInstallCheck
 
     local -a flagsArray=()
 
@@ -16,7 +16,7 @@ unittestCheckPhase() {
     echoCmd 'unittest flags' "${flagsArray[@]}"
     @pythonCheckInterpreter@ -m unittest discover "${flagsArray[@]}"
 
-    runHook postCheck
+    runHook postInstallCheck
     echo "Finished executing unittestCheckPhase"
 }
 
diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
index eee99a70d25c..260c0b298fc7 100644
--- a/pkgs/development/interpreters/python/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/mk-python-derivation.nix
@@ -104,6 +104,9 @@ let
   bootstrappedRuntimeDepsCheckHook = pythonRuntimeDepsCheckHook.override {
     inherit (python.pythonOnBuildForHost.pkgs.bootstrap) packaging;
   };
+
+  appendToNonEmptyString =
+    prefix: string: if lib.isString string && string != "" then prefix + string else string;
 in
 
 lib.extendMkDerivation {
@@ -112,6 +115,8 @@ lib.extendMkDerivation {
   excludeDrvArgNames = [
     "disabled"
     "checkPhase"
+    "preCheck"
+    "postCheck"
     "checkInputs"
     "nativeCheckInputs"
     "doCheck"
@@ -440,11 +445,38 @@ lib.extendMkDerivation {
         isBuildPythonPackage = python.meta.platforms;
       }
       // meta;
-    }
-    // optionalAttrs (attrs ? checkPhase) {
       # If given use the specified checkPhase, otherwise use the setup hook.
       # Longer-term we should get rid of `checkPhase` and use `installCheckPhase`.
-      installCheckPhase = attrs.checkPhase;
+      installCheckPhase =
+        if lib.defaultTo "" args.checkPhase or null != "" then
+          if lib.defaultTo "" args.installCheckPhase or null != "" then
+            lib.warn ''
+              buildPythonPackgae: Both `installCheckPhase` and `checkPhase` are specified, taking only `installCheckPhase`.
+                The check -> installCheck mapping is being deprecated in favour of specifying the installCheck arguments.
+            '' args.installCheckPhase
+          else
+            lib.replaceStrings
+              [ "runHook preCheck\n" "runHook postCheck\n" ]
+              [ "runHook preInstallCheck\n" "runHook postInstallCheck\n" ]
+              (lib.defaultTo "" attrs.checkPhase or null)
+        else
+          lib.defaultTo "" args.installCheckPhase or null;
+      preInstallCheck =
+        appendToNonEmptyString "\n" (lib.defaultTo "" attrs.preCheck or null)
+        + lib.defaultTo "" attrs.preInstallCheck or null
+        # Backward compatibility to user-defined preCheckHooks
+        # TODO(@ShamrockLee): Remove after Nixpkgs 26.05 EOL.
+        + ''
+          runHook preCheck
+        '';
+      postInstallCheck =
+        appendToNonEmptyString "\n" (lib.defaultTo "" attrs.postCheck or null)
+        + lib.defaultTo "" attrs.postInstallCheck or null
+        # Backward compatibility to user-defined postCheckHooks
+        # TODO(@ShamrockLee): Remove after Nixpkgs 26.05 EOL.
+        + ''
+          runHook postCheck
+        '';
     }
     // (
       let
