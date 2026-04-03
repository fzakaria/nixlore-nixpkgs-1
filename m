From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/20] lib: add module system extensions for contracts
Date: Fri, 03 Apr 2026 16:53:30 +0000
Message-ID: <506343.patch.fe2762b3abad@nixpkgs.nixlore.dev>
In-Reply-To: <506343@nixpkgs.nixlore.dev>
References: <506343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506343/commits/fe2762b3abad5c049a384f14cbd552b474ee63cd
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260403165330.IvkKEsq2W61_DOVFLoTqc6GP4S5DfrVzmmFIiC_0wQ8@z>

Adds module system helper functions intended to facilitate contracts:

- `lib.evalOption`: evaluate config in the context of an option,
  which allows using the type checks (and calculated options) of the
  module system as a function, e.g. for use in `lib`.

Further adds two functions intended to facilitate extending submodule options/types,
so as to resolve contracts' challenge of deduplicating
types that may differ largely in overriding `default` values.

- `lib.extendOption`: extend a submodule option with overrides
- `lib.extendSubmodule`: extend a submodule type with overrides

Signed-off-by: cinereal <cinereal@riseup.net>
---
 lib/default.nix                       |   3 +
 lib/modules.nix                       | 150 ++++++++++++++++++++++++++
 lib/tests/modules.sh                  |   4 +
 lib/tests/modules/evalOption.nix      |  29 +++++
 lib/tests/modules/extendOption.nix    |  21 ++++
 lib/tests/modules/extendSubmodule.nix |  21 ++++
 6 files changed, 228 insertions(+)
 create mode 100644 lib/tests/modules/evalOption.nix
 create mode 100644 lib/tests/modules/extendOption.nix
 create mode 100644 lib/tests/modules/extendSubmodule.nix

diff --git a/lib/default.nix b/lib/default.nix
index ff4c89321f4c..302f28b91073 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -478,6 +478,9 @@ let
         ;
       inherit (self.modules)
         evalModules
+        evalOption
+        extendOption
+        extendSubmodule
         setDefaultModuleLocation
         unifyModuleSyntax
         applyModuleArgsIfFunction
diff --git a/lib/modules.nix b/lib/modules.nix
index 5de5f6f5b135..42e5e761057f 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -2185,6 +2185,153 @@ let
     config = lib.importTOML file;
   };
 
+  /**
+    Evaluate a configuration in the context of a corresponding module system option.
+
+    lib.evalOption :: option -> attrs -> attrs
+
+    # Inputs
+
+    `option`
+
+    : 1\. Module system option in which to evaluate the configuration
+
+    `conf`
+
+    : 2\. Configuration to evaluate within the option
+
+    # Example
+
+    ```nix
+    lib.evalOption
+      (lib.mkOption {
+        default = { };
+        type = lib.types.submodule {
+          options.foo = lib.mkOption { type = lib.types.int; };
+        };
+      })
+      { foo = 1; }
+    # => { foo = 1; }
+    ```
+  */
+  evalOption =
+    option: conf:
+    (evalModules {
+      modules = [
+        {
+          options.opt = option;
+          config.opt = conf;
+        }
+      ];
+    }).config.opt;
+
+  /**
+    Extend a (sub-)module option with a set of overrides.
+
+    lib.extendOption :: attrs -> option -> option
+
+    # Inputs
+
+    `overrides`
+
+    : 1\. A (recursive) attrset of fields to add to the option
+
+    `opt`
+
+    : 2\. Option to extend with `overrides`
+
+    # Example
+
+    ```nix
+    lib.extendOption
+      { bar.default = 10; }
+      (lib.mkOption {
+        type = lib.types.submodule {
+          options.bar = lib.mkOption { type = lib.types.int; };
+        };
+      })
+    ```
+  */
+  extendOption =
+    overrides: opt:
+    let
+      inherit (opt) type;
+      isSubmodule = lib.isOptionType type && type.name == "submodule";
+      # (deduplicated) keys from submodules to iterate over
+      # we don't need the values, but attrset offers O(1) containment checks
+      subOptions = optionalAttrs isSubmodule (
+        lib.attrsets.mergeAttrsList (map (mod: mod.options or { }) type.getSubModules)
+      );
+      subOverrides = lib.filterAttrs (k: _: subOptions ? ${k}) overrides;
+      directOverrides = lib.filterAttrs (k: _: !(subOptions ? ${k})) overrides;
+    in
+    mkOption (
+      # re-wrap existing option attributes
+      (removeAttrs opt [ "_type" ])
+      # if we are annotating something that isn't a sub-module,
+      # just override relevant attributes on the option
+      // directOverrides
+      # to annotate a sub-module, presume we should just annotate its sub-options,
+      # which we iterate over to reconstruct with relevant annotations.
+      // optionalAttrs isSubmodule {
+        default = { };
+        type = lib.types.submoduleWith (
+          # meta we will not change
+          type.functor.payload
+          # modules are the parameter that will change as per our overrides
+          // {
+            modules = [
+              {
+                options = mapAttrs (
+                  k: _:
+                  let
+                    # option for the attribute in question: for now presume just one sub-module had it
+                    attrOpt = (head (filter (m: (m.options or { }) ? ${k}) type.getSubModules)).options.${k};
+                    # any overrides for the attribute in question
+                    attrOverrides = subOverrides.${k} or { };
+                  in
+                  # recurse until we have no more overrides to annotate the option with
+                  if attrOverrides != { } then extendOption attrOverrides attrOpt else attrOpt
+                ) subOptions;
+              }
+            ];
+          }
+        );
+      }
+    );
+
+  /**
+    Extend a (sub-)module type with a set of overrides.
+
+    lib.extendSubmodule :: attrs -> optionType -> optionType
+
+    # Inputs
+
+    `overrides`
+
+    : 1\. A (recursive) attrset of fields to add to the option
+
+    `mod`
+
+    : 2\. A (sub-)module type to extend with `overrides`
+
+    # Example
+
+    ```nix
+    lib.extendSubmodule
+      { bar.default = 10; }
+      (lib.types.submodule {
+        options.bar = lib.mkOption { type = lib.types.int; };
+      })
+    ```
+  */
+  extendSubmodule =
+    overrides: mod:
+    (extendOption overrides (mkOption {
+      default = { };
+      type = mod;
+    })).type;
+
   private =
     mapAttrs
       (
@@ -2339,7 +2486,10 @@ private
     defaultOverridePriority
     doRename
     evalModules
+    evalOption
     evalOptionValue # for use by lib.types
+    extendOption
+    extendSubmodule
     filterOverrides
     filterOverrides'
     fixMergeModules
diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index 011c766ec607..a3763a3a6374 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -792,6 +792,10 @@ checkConfigOutput '^true$' config.viaConfig ./mkDefinition.nix
 checkConfigOutput '^true$' config.mkMerge ./mkDefinition.nix
 checkConfigOutput '^true$' config.mkForce ./mkDefinition.nix
 
+checkConfigOutput '2' config.bar.baz ./evalOption.nix
+checkConfigError 'not of type' config.foo.boo.bar ./extendOption.nix
+checkConfigError 'not of type' config.foo.boo.bar ./extendSubmodule.nix
+
 # specialArgs._class
 checkConfigOutput '"nixos"' config.nixos.config.foo ./specialArgs-class.nix
 checkConfigOutput '"bar"' config.conditionalImportAsNixos.config.foo ./specialArgs-class.nix
diff --git a/lib/tests/modules/evalOption.nix b/lib/tests/modules/evalOption.nix
new file mode 100644
index 000000000000..d3c4ae0f60c5
--- /dev/null
+++ b/lib/tests/modules/evalOption.nix
@@ -0,0 +1,29 @@
+{ lib, ... }:
+let
+  inherit (lib) mkOption types;
+in
+{
+  options.bar = mkOption {
+    default =
+      lib.evalOption
+        (mkOption {
+          default = { };
+          type = types.submodule (
+            { config, ... }:
+            {
+              options = {
+                foo = mkOption {
+                  type = types.int;
+                };
+                baz = mkOption {
+                  default = config.foo + 1;
+                };
+              };
+            }
+          );
+        })
+        {
+          foo = 1;
+        };
+  };
+}
diff --git a/lib/tests/modules/extendOption.nix b/lib/tests/modules/extendOption.nix
new file mode 100644
index 000000000000..b69db158067c
--- /dev/null
+++ b/lib/tests/modules/extendOption.nix
@@ -0,0 +1,21 @@
+{ lib, ... }:
+{
+  options.foo =
+    lib.extendOption
+      {
+        boo.bar.default = "baz";
+      }
+      (
+        lib.mkOption {
+          default = { };
+          type = lib.types.submodule {
+            options.boo = lib.mkOption {
+              default = { };
+              type = lib.types.submodule {
+                options.bar = lib.mkOption { type = lib.types.int; };
+              };
+            };
+          };
+        }
+      );
+}
diff --git a/lib/tests/modules/extendSubmodule.nix b/lib/tests/modules/extendSubmodule.nix
new file mode 100644
index 000000000000..cf2700881244
--- /dev/null
+++ b/lib/tests/modules/extendSubmodule.nix
@@ -0,0 +1,21 @@
+{ lib, ... }:
+{
+  options.foo = lib.mkOption {
+    default = { };
+    type =
+      lib.extendSubmodule
+        {
+          boo.bar.default = "baz";
+        }
+        (
+          lib.types.submodule {
+            options.boo = lib.mkOption {
+              default = { };
+              type = lib.types.submodule {
+                options.bar = lib.mkOption { type = lib.types.int; };
+              };
+            };
+          }
+        );
+  };
+}
