From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] format: apply nixfmt
Date: Fri, 09 Aug 2024 13:28:38 +0000
Message-ID: <333450.patch.19e0e936c8ef@nixpkgs.nixlore.dev>
In-Reply-To: <333450@nixpkgs.nixlore.dev>
References: <333450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333450/commits/19e0e936c8ef5d2669410159f694805b2950250d
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python/python-packages-base.nix           | 155 +++++++++++-------
 1 file changed, 100 insertions(+), 55 deletions(-)

diff --git a/pkgs/development/interpreters/python/python-packages-base.nix b/pkgs/development/interpreters/python/python-packages-base.nix
index cf5d52b0d54c..b06d59d2a90f 100644
--- a/pkgs/development/interpreters/python/python-packages-base.nix
+++ b/pkgs/development/interpreters/python/python-packages-base.nix
@@ -1,7 +1,8 @@
-{ pkgs
-, stdenv
-, lib
-, python
+{
+  pkgs,
+  stdenv,
+  lib,
+  python,
 }:
 
 self:
@@ -13,47 +14,65 @@ let
 
   # Derivations built with `buildPythonPackage` can already be overridden with `override`, `overrideAttrs`, and `overrideDerivation`.
   # This function introduces `overridePythonAttrs` and it overrides the call to `buildPythonPackage`.
-  makeOverridablePythonPackage = f: lib.mirrorFunctionArgs f (origArgs:
-    let
-      args = lib.fix (lib.extends
-        (_: previousAttrs: {
-          passthru = (previousAttrs.passthru or { }) // {
-            overridePythonAttrs = newArgs: makeOverridablePythonPackage f (overrideWith newArgs);
-          };
-        })
-        (_: origArgs));
-      result = f args;
-      overrideWith = newArgs: args // (if pkgs.lib.isFunction newArgs then newArgs args else newArgs);
-    in
-      if builtins.isAttrs result then result
-      else if builtins.isFunction result then {
-        overridePythonAttrs = newArgs: makeOverridablePythonPackage f (overrideWith newArgs);
-        __functor = self: result;
+  makeOverridablePythonPackage =
+    f:
+    lib.mirrorFunctionArgs f (
+      origArgs:
+      let
+        args = lib.fix (
+          lib.extends (_: previousAttrs: {
+            passthru = (previousAttrs.passthru or { }) // {
+              overridePythonAttrs = newArgs: makeOverridablePythonPackage f (overrideWith newArgs);
+            };
+          }) (_: origArgs)
+        );
+        result = f args;
+        overrideWith = newArgs: args // (if pkgs.lib.isFunction newArgs then newArgs args else newArgs);
+      in
+      if builtins.isAttrs result then
+        result
+      else if builtins.isFunction result then
+        {
+          overridePythonAttrs = newArgs: makeOverridablePythonPackage f (overrideWith newArgs);
+          __functor = self: result;
+        }
+      else
+        result
+    );
+
+  mkPythonDerivation =
+    if python.isPy3k then ./mk-python-derivation.nix else ./python2/mk-python-derivation.nix;
+
+  buildPythonPackage = makeOverridablePythonPackage (
+    lib.makeOverridable (
+      callPackage mkPythonDerivation {
+        inherit namePrefix; # We want Python libraries to be named like e.g. "python3.6-${name}"
+        inherit toPythonModule; # Libraries provide modules
       }
-      else result);
-
-  mkPythonDerivation = if python.isPy3k then
-    ./mk-python-derivation.nix
-  else
-    ./python2/mk-python-derivation.nix;
-
-  buildPythonPackage = makeOverridablePythonPackage (lib.makeOverridable (callPackage mkPythonDerivation {
-    inherit namePrefix;     # We want Python libraries to be named like e.g. "python3.6-${name}"
-    inherit toPythonModule; # Libraries provide modules
-  }));
-
-  buildPythonApplication = makeOverridablePythonPackage (lib.makeOverridable (callPackage mkPythonDerivation {
-    namePrefix = "";        # Python applications should not have any prefix
-    toPythonModule = x: x;  # Application does not provide modules.
-  }));
+    )
+  );
+
+  buildPythonApplication = makeOverridablePythonPackage (
+    lib.makeOverridable (
+      callPackage mkPythonDerivation {
+        namePrefix = ""; # Python applications should not have any prefix
+        toPythonModule = x: x; # Application does not provide modules.
+      }
+    )
+  );
 
   # Check whether a derivation provides a Python module.
-  hasPythonModule = drv: drv?pythonModule && drv.pythonModule == python;
+  hasPythonModule = drv: drv ? pythonModule && drv.pythonModule == python;
 
   # Get list of required Python modules given a list of derivations.
-  requiredPythonModules = drvs: let
-    modules = lib.filter hasPythonModule drvs;
-  in lib.unique ([python] ++ modules ++ lib.concatLists (lib.catAttrs "requiredPythonModules" modules));
+  requiredPythonModules =
+    drvs:
+    let
+      modules = lib.filter hasPythonModule drvs;
+    in
+    lib.unique (
+      [ python ] ++ modules ++ lib.concatLists (lib.catAttrs "requiredPythonModules" modules)
+    );
 
   # Create a PYTHONPATH from a list of derivations. This function recurses into the items to find derivations
   # providing Python modules.
@@ -98,23 +117,24 @@ let
     ```
     :::
   */
-  toPythonModule = drv:
-    drv.overrideAttrs( oldAttrs: {
+  toPythonModule =
+    drv:
+    drv.overrideAttrs (oldAttrs: {
       # Use passthru in order to prevent rebuilds when possible.
-      passthru = (oldAttrs.passthru or {})// {
+      passthru = (oldAttrs.passthru or { }) // {
         pythonModule = python;
         pythonPath = [ ]; # Deprecated, for compatibility.
-        requiredPythonModules =
-          builtins.addErrorContext
-          "while calculating requiredPythonModules for ${drv.name or drv.pname}:"
-          (requiredPythonModules drv.propagatedBuildInputs);
+        requiredPythonModules = builtins.addErrorContext "while calculating requiredPythonModules for ${drv.name or drv.pname}:" (
+          requiredPythonModules drv.propagatedBuildInputs
+        );
       };
     });
 
   # Convert a Python library to an application.
-  toPythonApplication = drv:
-    drv.overrideAttrs( oldAttrs: {
-      passthru = (oldAttrs.passthru or {}) // {
+  toPythonApplication =
+    drv:
+    drv.overrideAttrs (oldAttrs: {
+      passthru = (oldAttrs.passthru or { }) // {
         # Remove Python prefix from name so we have a "normal" name.
         # While the prefix shows up in the store path, it won't be
         # used by `nix-env`.
@@ -123,20 +143,45 @@ let
       };
     });
 
-  disabled = drv: throw "${removePythonPrefix (drv.pname or drv.name)} not supported for interpreter ${python.executable}";
+  disabled =
+    drv:
+    throw "${
+      removePythonPrefix (drv.pname or drv.name)
+    } not supported for interpreter ${python.executable}";
 
   disabledIf = x: drv: if x then disabled drv else drv;
 
-in {
+in
+{
   inherit lib pkgs stdenv;
-  inherit (python.passthru) isPy27 isPy37 isPy38 isPy39 isPy310 isPy311 isPy312 isPy3k isPyPy pythonAtLeast pythonOlder;
+  inherit (python.passthru)
+    isPy27
+    isPy37
+    isPy38
+    isPy39
+    isPy310
+    isPy311
+    isPy312
+    isPy3k
+    isPyPy
+    pythonAtLeast
+    pythonOlder
+    ;
   inherit buildPythonPackage buildPythonApplication;
-  inherit hasPythonModule requiredPythonModules makePythonPath disabled disabledIf;
+  inherit
+    hasPythonModule
+    requiredPythonModules
+    makePythonPath
+    disabled
+    disabledIf
+    ;
   inherit toPythonModule toPythonApplication;
 
   python = toPythonModule python;
 
   # Don't take pythonPackages from "global" pkgs scope to avoid mixing python versions.
   # Prevent `pkgs/top-level/release-attrpaths-superset.nix` from recursing more than one level here.
-  pythonPackages = self // { __attrsFailEvaluation = true; };
+  pythonPackages = self // {
+    __attrsFailEvaluation = true;
+  };
 }
