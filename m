From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/13] Make layers overridable
Date: Sun, 17 Mar 2024 21:58:25 +0000
Message-ID: <296769.patch.1560545fba9f@nixpkgs.nixlore.dev>
In-Reply-To: <296769@nixpkgs.nixlore.dev>
References: <296769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296769/commits/1560545fba9f17b0919f39c5e8f2e7f7615f5c99
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also makes the old `mkPackageWithDeps` style the default, and
improves error reporting a bit.
---
 pkgs/build-support/package/make-package.nix | 78 +++++++++++++++++++--
 pkgs/by-name/he/hello/package.nix           |  5 +-
 pkgs/top-level/all-packages.nix             |  1 -
 3 files changed, 75 insertions(+), 9 deletions(-)

diff --git a/pkgs/build-support/package/make-package.nix b/pkgs/build-support/package/make-package.nix
index fba77cca659b..723c24023d06 100644
--- a/pkgs/build-support/package/make-package.nix
+++ b/pkgs/build-support/package/make-package.nix
@@ -85,6 +85,7 @@ let
             }
           );
 
+        # TODO: Support legacy attrs like passthru?
         overrideAttrs =
           f:
           this.extend (
@@ -150,7 +151,7 @@ let
     };
 
   layers.withDeps =
-    f: this: old:
+    f: externalArgs: this: old:
     let
       fargs = lib.functionArgs f;
       spy = lib.setFunctionArgs (args: { inherit args; }) (
@@ -162,11 +163,21 @@ let
         ) fargs
       );
       # TODO: make callPackage a parameter?
-      values = (callPackage spy { }).args;
+      values = (callPackage spy externalArgs).args;
       old2 = old // {
         deps = old.deps or { } // values;
+        inherit values;
       };
-      r = f (lib.mapAttrs (name: value: this.deps.${name}) fargs);
+      r = f (
+        lib.mapAttrs (
+          name: hasDefault:
+          builtins.addErrorContext "while evaluating the package function argument `${name}`" (
+            externalArgs.${name} or (this.deps.${name}
+              or (throw "Dependency ${name} went missing from the package internal `deps` attribute. Did you forget to preserve previous deps? Write e.g. `deps = prev.deps // { ... }`")
+            )
+          )
+        ) fargs
+      );
       r' = if lib.isList r then lib.composeManyExtensions r else r;
     in
     old2 // r' this old2;
@@ -177,13 +188,68 @@ let
   # TODO: layers.pkg-config
   # TODO: layers.<some language>
 
-  mkPackage = f: lib.encapsulate (lib.extends f baseLayer);
-  mkPackageWithDeps = f: mkPackage (layers.withDeps f);
+  layers.noop = _this: _old: { };
+
+  mkPackageWith =
+    {
+      # these are not overridable by the layer implementations - not suited for `deps`
+      externalDeps ? { inherit layers; },
+    }:
+    f:
+    lib.encapsulate (
+      this:
+      let
+        baseLayer' =
+          x:
+          baseLayer x
+          // {
+            /**
+              Extend the package layers with the given function.
+            */
+            extend =
+              f:
+              this.extend (
+                this: old: {
+                  userLayer = lib.composeExtensions old.userLayer f;
+                }
+              );
+          };
+      in
+      # The root of the mkPackage fixpoint is responsible for managing the deps,
+      # and combining the layers (without adding an extra fixpoint).
+      # Virtually all package logic happens in userLayer.
+      {
+        userLayer =
+          final: prev:
+          this.externalDeps.layers.withDeps f (
+            this.externalDeps
+            // {
+              # Package attributes
+              inherit final prev;
+              # Dependencies
+              /**
+                Override the package dependencies that are not overridable by the individual layer implementations,
+                Notably, the `layers` attribute.
+              */
+              overrideExternalDeps =
+                newDeps:
+                this.extend (
+                  this: old: {
+                    externalDeps = old.externalDeps // newDeps;
+                  }
+                );
+            }
+          ) final prev;
+        inherit externalDeps;
+        package = lib.extends this.userLayer baseLayer' this.package;
+        inherit (this.package) public;
+      }
+    );
+  mkPackage = mkPackageWith { };
 in
 {
   inherit
     layers
     mkPackage
-    mkPackageWithDeps
     ;
 }
diff --git a/pkgs/by-name/he/hello/package.nix b/pkgs/by-name/he/hello/package.nix
index 1074a37c53d3..d26b31a739e8 100644
--- a/pkgs/by-name/he/hello/package.nix
+++ b/pkgs/by-name/he/hello/package.nix
@@ -1,9 +1,10 @@
-{ mkPackageWithDeps, layers }:
-mkPackageWithDeps (
+{ mkPackage }:
+mkPackage (
   {
     stdenv,
     fetchurl,
     testers,
+    layers,
     lib,
     callPackage,
     versionCheckHook,
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d0efff0227c9..4b3168230b0a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -118,7 +118,6 @@ with pkgs;
   inherit (import ../build-support/package/make-package.nix { inherit callPackage config lib stdenv; })
     layers
     mkPackage
-    mkPackageWithDeps
     ;
 
   ### Nixpkgs maintainer tools
