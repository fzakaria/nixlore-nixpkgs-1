From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.composeExtensions: unify the api to use overlays
Date: Fri, 09 Aug 2024 07:45:20 +0000
Message-ID: <333389.patch.7dfbdaaf7cb9@nixpkgs.nixlore.dev>
In-Reply-To: <333389@nixpkgs.nixlore.dev>
References: <333389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333389/commits/7dfbdaaf7cb9fa1998428b4b7967fd09373e2645
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/fixed-points.nix                           | 18 ++++++++++++------
 pkgs/applications/misc/octoprint/default.nix   |  4 ++--
 .../networking/cluster/nixops/default.nix      |  2 +-
 .../compilers/ghcjs/8.10/default.nix           |  2 +-
 .../haskell-modules/make-package-set.nix       |  9 ++++++---
 .../interpreters/python/passthrufun.nix        |  6 +++---
 pkgs/servers/mail/mailman/python.nix           | 11 ++++++-----
 pkgs/test/overriding.nix                       | 15 +++++++++------
 pkgs/top-level/haskell-packages.nix            |  5 +++--
 9 files changed, 43 insertions(+), 29 deletions(-)

diff --git a/lib/fixed-points.nix b/lib/fixed-points.nix
index 2a31b44f27c1..c08dd3f568e0 100644
--- a/lib/fixed-points.nix
+++ b/lib/fixed-points.nix
@@ -1,4 +1,13 @@
 { lib, ... }:
+let
+  # Internal helper function to compose two overlay functions
+  # The public API is `composeManyExtensions` which uses this operation in a fold manner
+  _composeExtensions =
+    f: g: final: prev:
+      let fApplied = f final prev;
+          prev' = prev // fApplied;
+      in fApplied // g final prev';
+in
 rec {
   /**
     `fix f` computes the fixed point of the given function `f`. In other words, the return value is `x` in `x = f x`.
@@ -334,11 +343,7 @@ rec {
 
     : 4\. Function argument
   */
-  composeExtensions =
-    f: g: final: prev:
-      let fApplied = f final prev;
-          prev' = prev // fApplied;
-      in fApplied // g final prev';
+  composeExtensions = lib.warn "'composeManyExtensions a b' is deprecated. Use 'composeManyExtensions [a b]' instead." _composeExtensions;
 
   /**
     Compose several extending functions of the type expected by 'extends' into
@@ -351,7 +356,8 @@ rec {
     ```
   */
   composeManyExtensions =
-    lib.foldr (x: y: composeExtensions x y) (final: prev: {});
+    lib.foldr (x: y: _composeExtensions x y) (final: prev: {});
+
 
   /**
     Create an overridable, recursive attribute set. For example:
diff --git a/pkgs/applications/misc/octoprint/default.nix b/pkgs/applications/misc/octoprint/default.nix
index 18369b8827b5..353b15e8a173 100644
--- a/pkgs/applications/misc/octoprint/default.nix
+++ b/pkgs/applications/misc/octoprint/default.nix
@@ -16,7 +16,7 @@ let
 
   py = python3.override {
     self = py;
-    packageOverrides = lib.foldr lib.composeExtensions (self: super: { }) ([
+    packageOverrides = lib.composeManyExtensions [
       (
         # Due to flask > 2.3 the login will not work
         self: super: {
@@ -271,7 +271,7 @@ let
       })
       (callPackage ./plugins.nix { })
       packageOverrides
-    ]);
+    ];
   };
 in
 with py.pkgs;
diff --git a/pkgs/applications/networking/cluster/nixops/default.nix b/pkgs/applications/networking/cluster/nixops/default.nix
index 5cbd49e2f562..d506d32f511d 100644
--- a/pkgs/applications/networking/cluster/nixops/default.nix
+++ b/pkgs/applications/networking/cluster/nixops/default.nix
@@ -89,7 +89,7 @@ let
        * them with the `withPlugins` method.
        */
       addAvailablePlugins = newPlugins: this.extend (finalThis: oldThis: {
-        plugins = lib.composeExtensions oldThis.plugins newPlugins;
+        plugins = lib.composeManyExtensions [oldThis.plugins newPlugins];
       });
 
       # For those who need or dare.
diff --git a/pkgs/development/compilers/ghcjs/8.10/default.nix b/pkgs/development/compilers/ghcjs/8.10/default.nix
index 9a648f838406..4edcb8bb613d 100644
--- a/pkgs/development/compilers/ghcjs/8.10/default.nix
+++ b/pkgs/development/compilers/ghcjs/8.10/default.nix
@@ -29,7 +29,7 @@ let
       inherit (bootGhcjs) version;
       happy = bootPkgs.happy_1_19_12;
     };
-    bootPkgs = bootPkgs.extend (lib.foldr lib.composeExtensions (_:_:{}) [
+    bootPkgs = bootPkgs.extend (lib.composeManyExtensions [
       (self: _: import stage0 {
         inherit (passthru) configuredSrc;
         inherit (self) callPackage;
diff --git a/pkgs/development/haskell-modules/make-package-set.nix b/pkgs/development/haskell-modules/make-package-set.nix
index b07196db9b7f..176cbb78794e 100644
--- a/pkgs/development/haskell-modules/make-package-set.nix
+++ b/pkgs/development/haskell-modules/make-package-set.nix
@@ -273,9 +273,12 @@ in package-set { inherit pkgs lib callPackage; } self // {
       , cabal2nixOptions ? "" }:
       let drv =
         (extensible-self.extend
-           (pkgs.lib.composeExtensions
-              (self.packageSourceOverrides source-overrides)
-              overrides))
+           (pkgs.lib.composeManyExtensions
+              [
+                (self.packageSourceOverrides source-overrides)
+                overrides
+              ]
+           ))
         .callCabal2nixWithOptions name root cabal2nixOptions {};
       in if returnShellEnv
            then (modifier drv).envFunc {inherit withHoogle;}
diff --git a/pkgs/development/interpreters/python/passthrufun.nix b/pkgs/development/interpreters/python/passthrufun.nix
index b06433113b6b..4a72227eab36 100644
--- a/pkgs/development/interpreters/python/passthrufun.nix
+++ b/pkgs/development/interpreters/python/passthrufun.nix
@@ -51,18 +51,18 @@
       optionalExtensions = cond: as: lib.optionals cond as;
       pythonExtension = import ../../../top-level/python-packages.nix;
       python2Extension = import ../../../top-level/python2-packages.nix;
-      extensions = lib.composeManyExtensions ([
+      extensions = [
         hooks
         pythonExtension
       ] ++ (optionalExtensions (!self.isPy3k) [
         python2Extension
       ]) ++ pythonPackagesExtensions ++ [
         overrides
-      ]);
+      ];
       aliases = self: super: lib.optionalAttrs config.allowAliases (import ../../../top-level/python-aliases.nix lib self super);
     in makeScopeWithSplicing' {
       inherit otherSplices keep;
-      f = lib.extends (lib.composeExtensions aliases extensions) pythonPackagesFun;
+      f = lib.extends (lib.composeManyExtensions ([aliases] ++ extensions)) pythonPackagesFun;
     }) {
       overrides = packageOverrides;
       python = self;
diff --git a/pkgs/servers/mail/mailman/python.nix b/pkgs/servers/mail/mailman/python.nix
index 258cba0ab8b6..7de6a160b387 100644
--- a/pkgs/servers/mail/mailman/python.nix
+++ b/pkgs/servers/mail/mailman/python.nix
@@ -2,8 +2,9 @@
 
 lib.fix (self: python3.override {
   inherit self;
-  packageOverrides = lib.composeExtensions
-    (self: super: {
+  packageOverrides = lib.composeManyExtensions
+    [
+      (self: super: {
       /*
         This overlay can be used whenever we need to override
         dependencies specific to the mailman ecosystem: in the past
@@ -29,7 +30,7 @@ lib.fix (self: python3.override {
           hash = "sha256-WF3FFrnrBCphnvCjnD19Vf6BvbTfCaUsnN3g0Hvxqn0=";
         };
       });
-    })
-
-    overlay;
+      })
+      overlay
+    ];
 })
diff --git a/pkgs/test/overriding.nix b/pkgs/test/overriding.nix
index e4c1f257c819..68c5186f35b3 100644
--- a/pkgs/test/overriding.nix
+++ b/pkgs/test/overriding.nix
@@ -31,12 +31,15 @@ let
 
   addEntangled = origOverrideAttrs: f:
     origOverrideAttrs (
-      lib.composeExtensions f (self: super: {
-        passthru = super.passthru // {
-          entangled = super.passthru.entangled.overrideAttrs f;
-          overrideAttrs = addEntangled self.overrideAttrs;
-        };
-      })
+      lib.composeManyExtensions [
+        f
+        (self: super: {
+          passthru = super.passthru // {
+            entangled = super.passthru.entangled.overrideAttrs f;
+            overrideAttrs = addEntangled self.overrideAttrs;
+          };
+        })
+      ]
     );
 
   entangle = pkg1: pkg2: pkg1.overrideAttrs (self: super: {
diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
index 6193d9d217ae..cd612963fae8 100644
--- a/pkgs/top-level/haskell-packages.nix
+++ b/pkgs/top-level/haskell-packages.nix
@@ -595,9 +595,10 @@ in {
             ghc = bh.compiler.integer-simple.${name};
             buildHaskellPackages = bh.packages.integer-simple.${name};
             overrides =
-              pkgs.lib.composeExtensions
+              pkgs.lib.composeManyExtensions [
                 (oldAttrs.overrides or (_: _: {}))
-                (_: _: { integer-simple = null; });
+                (_: _: { integer-simple = null; })
+              ];
           })
         );
 
