From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lib.doRenames: rename multiple options at once
Date: Fri, 05 Jul 2024 22:59:39 +0000
Message-ID: <324917.patch.86b82fa99963@nixpkgs.nixlore.dev>
In-Reply-To: <324917@nixpkgs.nixlore.dev>
References: <324917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324917/commits/86b82fa9996352ecb923ccfff04e8cd71936b8c7
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test:

Co-Authored-By: DavHau <hsngrmpf+github@gmail.com>
---
 lib/default.nix                               |  2 +-
 lib/modules.nix                               | 25 +++++++++++++++++++
 lib/tests/modules.sh                          |  3 +++
 .../doRenames-nested-option-priorities.nix    | 14 +++++++++++
 4 files changed, 43 insertions(+), 1 deletion(-)
 create mode 100644 lib/tests/modules/doRenames-nested-option-priorities.nix

diff --git a/lib/default.nix b/lib/default.nix
index ef0bb60ab8c5..c2b8749bd8d2 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -137,7 +137,7 @@ let
       mkAliasAndWrapDefinitions fixMergeModules mkRemovedOptionModule
       mkRenamedOptionModule mkRenamedOptionModuleWith
       mkMergedOptionModule mkChangedOptionModule
-      mkAliasOptionModule mkDerivedConfig doRename
+      mkAliasOptionModule mkDerivedConfig doRename doRenames
       mkAliasOptionModuleMD;
     evalOptionValue = lib.warn "External use of `lib.evalOptionValue` is deprecated. If your use case isn't covered by non-deprecated functions, we'd like to know more and perhaps support your use case well, instead of providing access to these low level functions. In this case please open an issue in https://github.com/nixos/nixpkgs/issues/." self.modules.evalOptionValue;
     inherit (self.options) isOption mkEnableOption mkSinkUndeclaredOptions
diff --git a/lib/modules.nix b/lib/modules.nix
index b9e9ca1e5d78..5f1d9f2933d9 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -7,6 +7,7 @@ let
     any
     attrByPath
     attrNames
+    attrValues
     catAttrs
     concatLists
     concatMap
@@ -1366,6 +1367,29 @@ let
       ]);
     };
 
+  doRenames = {
+    from,
+    to,
+  }:
+  { options, ... }:
+  let
+    optionsFor = toOptTree:
+      if toOptTree._type or null == "option"
+      then mkOption {
+        type = types.raw;
+        description = "Alias of {option}`${showOption toOptTree}`.";
+      }
+      else mapAttrs (k: optionsFor) toOptTree;
+    configFor = fromOptTree: toOptTree:
+      if toOptTree._type or null == "option"
+      then mkAliasAndWrapDefsWithPriority (x: x) fromOptTree
+      else mapAttrs (k: v: configFor fromOptTree.${k} v) toOptTree;
+  in
+  {
+    options = setAttrByPath from (optionsFor (getAttrFromPath to options));
+    config = setAttrByPath to (configFor (getAttrFromPath from options) (getAttrFromPath to options));
+  };
+
   /* Use this function to import a JSON file as NixOS configuration.
 
      modules.importJSON :: path -> attrs
@@ -1409,6 +1433,7 @@ private //
     defaultOverridePriority
     defaultPriority
     doRename
+    doRenames
     evalModules
     evalOptionValue  # for use by lib.types
     filterOverrides
diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index 9bd04ebb33b7..69c81e953a9a 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -72,6 +72,9 @@ checkConfigError() {
     fi
 }
 
+# doRenames works with priorities on nested options
+checkConfigOutput '^1234$' config.new.foo ./doRenames-nested-option-priorities.nix
+
 # Shorthand meta attribute does not duplicate the config
 checkConfigOutput '^"one two"$' config.result ./shorthand-meta.nix
 
diff --git a/lib/tests/modules/doRenames-nested-option-priorities.nix b/lib/tests/modules/doRenames-nested-option-priorities.nix
new file mode 100644
index 000000000000..7aa8b6e7342a
--- /dev/null
+++ b/lib/tests/modules/doRenames-nested-option-priorities.nix
@@ -0,0 +1,14 @@
+{ lib, ... }: {
+  imports = [
+    (lib.doRenames { from = ["old"]; to = ["new"]; })
+  ];
+  options = {
+    new.foo = lib.mkOption {
+      type = lib.types.int;
+    };
+  };
+  config = {
+    new.foo = lib.mkDefault 42;
+    old.foo = lib.mkForce 1234;
+  };
+}
