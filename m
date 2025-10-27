From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildPython*: support fixed-point arguments
Date: Mon, 27 Oct 2025 08:48:38 +0000
Message-ID: <271387.c3450108690@nixpkgs.nixlore.dev>
In-Reply-To: <271387@nixpkgs.nixlore.dev>
References: <271387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271387#issuecomment-3450108690
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was working locally to implement backwards compatibility for the deprecated `stdenv`-override method when using fp-args.

This is possible if we add a `passthru.__stdenv` attr representing the "requested" stdenv, which we can then compare against the "actual" `stdenv`. This does mean we need to fully evaluate the package with the "wrong" stdenv, then re-evaluate it with the correct one, but on the other hand we can implement full backwards compatibility, warnings, etc.

My patch also includes a few example test cases I was using, and overlay-style extension-function arg support for `overridePythonAttrs`:

```diff
diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
index 052d8f01f983..9a8415956764 100644
--- a/pkgs/development/interpreters/python/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/mk-python-derivation.nix
@@ -421,7 +421,11 @@ lib.extendMkDerivation {
       // {
         updateScript = nix-update-script { };
       }
-      // attrs.passthru or { };
+      // attrs.passthru or { }
+      // lib.optionalAttrs (attrs ? stdenv) {
+        # Preserve the requested stdenv to enable the backwards compatibility implemented in makeOverridablePythonPackage
+        __stdenv = attrs.stdenv;
+      };
 
       meta = {
         # default to python's platforms
diff --git a/pkgs/development/interpreters/python/python-packages-base.nix b/pkgs/development/interpreters/python/python-packages-base.nix
index d77e9df06578..960013b30acc 100644
--- a/pkgs/development/interpreters/python/python-packages-base.nix
+++ b/pkgs/development/interpreters/python/python-packages-base.nix
@@ -23,30 +23,25 @@ let
       origArgs:
       let
         result = f origArgs;
-
-        # Ensuring that stdenvCompat works by:
-        # 1. Let fixed-point arguments remain fixed-point arguments
-        #    and plain arguments remain plain.
-        # 2. Making overridePythonAttrs always reject extension-like newArgs.
-        overrideWith =
-          newArgs:
-          if lib.isFunction origArgs then
-            # Explicitly reject extension-like newArgs.
-            lib.extend (_: lib.toFunction newArgs) origArgs
+        # Now, stdenv should be overriden by doing `buildPythonPackage.override { stdenv }`, but previously it was done like `buildPythonPackage { stdenv }`.
+        # For backwards compatibility, if the 'requested' stdenv doesn't match the 'actual' stdenv, override and reapply.
+        result' =
+          if result ? __stdenv && result.__stdenv != result.stdenv then
+            lib.warnIf (lib.oldestSupportedReleaseIsAtLeast 2511) ''
+              Passing `stdenv` directly to `buildPythonPackage` or `buildPythonApplication` is deprecated. You should use their `.override` function instead, e.g:
+                buildPythonPackage.override { stdenv = customStdenv; } { }
+            '' (f.override { stdenv = result.__stdenv; } origArgs)
           else
-            origArgs // lib.toFunction newArgs origArgs;
-
-        # Change the result of the function call by applying `transform` to it
-        overrideResult = transform: makeOverridablePythonPackage (args: transform (f args)) origArgs;
+            result;
       in
-      if lib.isAttrs result then
-        result
-        // {
-          overridePythonAttrs = newArgs: makeOverridablePythonPackage f (overrideWith newArgs);
-          overrideAttrs = newArgs': overrideResult (drv: drv.overrideAttrs newArgs');
-        }
-      else
-        result
+      result'
+      // {
+        overridePythonAttrs =
+          newArgs:
+          makeOverridablePythonPackage f (lib.extends (lib.toExtension newArgs) (lib.toFunction origArgs));
+        overrideAttrs =
+          newArgs: makeOverridablePythonPackage (args: (f args).overrideAttrs newArgs) origArgs;
+      }
     )
     // {
       # Support overriding `f` itself, e.g. `buildPythonPackage.override { }`.
@@ -54,44 +49,23 @@ let
       override = lib.mirrorFunctionArgs f.override (fdrv: makeOverridablePythonPackage (f.override fdrv));
     };
 
-  overrideStdenvCompat =
-    f:
-    lib.setFunctionArgs (
-      args:
-      if !(lib.isFunction args) && (args ? stdenv) then
-        lib.warnIf (lib.oldestSupportedReleaseIsAtLeast 2511) ''
-          Passing `stdenv` directly to `buildPythonPackage` or `buildPythonApplication` is deprecated. You should use their `.override` function instead, e.g:
-            buildPythonPackage.override { stdenv = customStdenv; } { }
-        '' (f.override { stdenv = args.stdenv; } args)
-      else
-        f args
-    ) (removeAttrs (lib.functionArgs f) [ "stdenv" ])
-    // {
-      # Intentionally drop the effect of overrideStdenvCompat when calling `buildPython*.override`.
-      inherit (f) override;
-    };
-
   mkPythonDerivation =
     if python.isPy3k then ./mk-python-derivation.nix else ./python2/mk-python-derivation.nix;
 
   buildPythonPackage = makeOverridablePythonPackage (
-    overrideStdenvCompat (
-      callPackage mkPythonDerivation {
-        inherit namePrefix; # We want Python libraries to be named like e.g. "python3.6-${name}"
-        inherit toPythonModule; # Libraries provide modules
-        inherit (python) stdenv;
-      }
-    )
+    callPackage mkPythonDerivation {
+      inherit namePrefix; # We want Python libraries to be named like e.g. "python3.6-${name}"
+      inherit toPythonModule; # Libraries provide modules
+      inherit (python) stdenv;
+    }
   );
 
   buildPythonApplication = makeOverridablePythonPackage (
-    overrideStdenvCompat (
-      callPackage mkPythonDerivation {
-        namePrefix = ""; # Python applications should not have any prefix
-        toPythonModule = x: x; # Application does not provide modules.
-        inherit (python) stdenv;
-      }
-    )
+    callPackage mkPythonDerivation {
+      namePrefix = ""; # Python applications should not have any prefix
+      toPythonModule = x: x; # Application does not provide modules.
+      inherit (python) stdenv;
+    }
   );
 
   # Check whether a derivation provides a Python module.
diff --git a/pkgs/development/interpreters/python/python2/mk-python-derivation.nix b/pkgs/development/interpreters/python/python2/mk-python-derivation.nix
index 4bdda1506290..4a5c251e9bad 100644
--- a/pkgs/development/interpreters/python/python2/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/python2/mk-python-derivation.nix
@@ -275,6 +275,13 @@ let
           isBuildPythonPackage = python.meta.platforms;
         }
         // meta;
+
+        passthru =
+          attrs.passthru or { }
+          // lib.optionalAttrs (attrs ? stdenv) {
+            # Preserve the requested stdenv to enable the backwards compatibility implemented in makeOverridablePythonPackage
+            __stdenv = attrs.stdenv;
+          };
       }
       // lib.optionalAttrs (attrs ? checkPhase) {
         # If given use the specified checkPhase, otherwise use the setup hook.
diff --git a/pkgs/test/overriding.nix b/pkgs/test/overriding.nix
index 946157e66667..0d5a5318959d 100644
--- a/pkgs/test/overriding.nix
+++ b/pkgs/test/overriding.nix
@@ -351,6 +351,66 @@ let
           == (overrideAttrsFooBar (applyOverridePythonAttrs python-package-stub));
         expected = true;
       };
+      buildPythonPackage-set-stdenv = {
+        expr =
+          let
+            p = pkgs.python3.pkgs.callPackage (
+              {
+                buildPythonPackage,
+                emptyDirectory,
+              }:
+              buildPythonPackage {
+                pname = "python-package-stub";
+                version = "0.1.0";
+                pyproject = true;
+                src = emptyDirectory;
+                stdenv = pkgs.clangStdenv;
+              }
+            ) { };
+          in
+          p.stdenv == pkgs.clangStdenv;
+        expected = true;
+      };
+      buildPythonPackage-set-stdenv-fp = {
+        expr =
+          let
+            p = pkgs.python3.pkgs.callPackage (
+              {
+                buildPythonPackage,
+                emptyDirectory,
+              }:
+              buildPythonPackage (finalAttrs: {
+                pname = "python-package-stub";
+                version = "0.1.0";
+                pyproject = true;
+                src = emptyDirectory;
+                stdenv = pkgs.clangStdenv;
+              })
+            ) { };
+          in
+          p.stdenv == pkgs.clangStdenv;
+        expected = true;
+      };
+      overridePythonAttrs-set-stdenv = {
+        expr =
+          let
+            p = python-package-stub.overridePythonAttrs {
+              stdenv = pkgs.clangStdenv;
+            };
+          in
+          p.stdenv == pkgs.clangStdenv;
+        expected = true;
+      };
+      overridePythonAttrs-set-stdenv-fp = {
+        expr =
+          let
+            p = python-package-stub.overridePythonAttrs (finalAttrs: {
+              stdenv = pkgs.clangStdenv;
+            });
+          in
+          p.stdenv == pkgs.clangStdenv;
+        expected = true;
+      };
     };
 
 in
```

(My patch is based on this PR, but with it rebased on the current `master`.)
