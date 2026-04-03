From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/20] lib/contracts: add mkContract helper
Date: Fri, 03 Apr 2026 16:53:33 +0000
Message-ID: <506343.patch.d49cf42950ac@nixpkgs.nixlore.dev>
In-Reply-To: <506343@nixpkgs.nixlore.dev>
References: <506343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506343/commits/d49cf42950ac873873f5b1ac18899bf7c146575c
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260403165333.bnK3X6fEKzXjl0mCe86Yh8XtUHm11TuvzH9HeoYNXGU@z>

---
 lib/contracts/default.nix                  |   1 +
 lib/contracts/definition-type.nix          | 175 +++++++++++++++++++++
 lib/contracts/definitions/default.nix      |   7 +-
 lib/contracts/module.nix                   |   2 +-
 lib/tests/modules.sh                       |   3 +
 lib/tests/modules/contracts-mkcontract.nix |  30 ++++
 6 files changed, 214 insertions(+), 4 deletions(-)
 create mode 100644 lib/contracts/definition-type.nix
 create mode 100644 lib/tests/modules/contracts-mkcontract.nix

diff --git a/lib/contracts/default.nix b/lib/contracts/default.nix
index 868f4c216557..6c8b098438bf 100644
--- a/lib/contracts/default.nix
+++ b/lib/contracts/default.nix
@@ -6,5 +6,6 @@ let
 in
 {
   module = ./module.nix;
+  definitionType = callLibs ./definition-type.nix;
 }
 // callLibs ./helpers.nix
diff --git a/lib/contracts/definition-type.nix b/lib/contracts/definition-type.nix
new file mode 100644
index 000000000000..80357743fce5
--- /dev/null
+++ b/lib/contracts/definition-type.nix
@@ -0,0 +1,175 @@
+{ lib, ... }:
+let
+  inherit (lib) mkOption types;
+  inherit (types)
+    attrs
+    attrsOf
+    functionTo
+    listOf
+    optionDeclaration
+    optionType
+    raw
+    str
+    submodule
+    ;
+in
+submodule (contract: {
+  options = {
+    meta = mkOption {
+      description = ''
+        Useful information about the contract and its maintenance.
+      '';
+      type = submodule {
+        options = {
+          description = mkOption {
+            description = ''
+              Description of the contract.
+            '';
+            type = str;
+          };
+          maintainers = mkOption {
+            description = ''
+              Maintainers of the contract.
+            '';
+            type = listOf attrs;
+          };
+        };
+      };
+    };
+    interface = mkOption {
+      description = ''
+        Interface describing the types used in the contract.
+      '';
+      default = { };
+      type =
+        let
+          type = attrsOf optionDeclaration;
+          default = { };
+        in
+        submodule {
+          options = {
+            request = mkOption {
+              description = "Request type of the contract.";
+              inherit type default;
+            };
+            result = mkOption {
+              description = "Result type of the contract.";
+              inherit type default;
+            };
+            extraImports = mkOption {
+              description = "Extra imports for the request and result submodules (e.g. rename shims).";
+              default = { };
+              type = submodule {
+                options = lib.genAttrs [ "request" "result" ] (
+                  k:
+                  mkOption {
+                    description = "Extra imports for the ${k} submodule.";
+                    type = listOf raw;
+                    default = [ ];
+                  }
+                );
+              };
+            };
+          };
+        };
+    };
+    mkContract = mkOption {
+      description = ''
+        Augment the contract interface's type using a set of overrides.
+
+        `contract.mkContract :: attrs -> optionType`
+
+        **Inputs:**
+
+        `overrides`
+
+        : 1\. A (recursive) attrset of fields to add to the contract interface submodule type
+
+        **Example:**
+
+        ```nix
+        { config, lib, ... }:
+        let
+          inherit (lib) mkOption contract types;
+        in
+        {
+          options.foo = mkOption {
+            default = { };
+            type = config.contractType."<contract>".mkContract
+              {
+                bar = {
+                  default = 10;
+                  defaultText = "10";
+                };
+              };
+          };
+        }
+        ```
+      '';
+      type = functionTo optionType;
+      readOnly = true;
+      default =
+        overrides:
+        let
+          inherit (contract.config) interface;
+        in
+        lib.extendSubmodule overrides (submodule {
+          options = lib.mapAttrs (
+            k: options:
+            mkOption {
+              description = "The ${k} of the contract instance.";
+              type = submodule {
+                imports = interface.extraImports.${k};
+                inherit options;
+              };
+            }
+          ) (lib.getAttrs [ "request" "result" ] interface);
+        });
+    };
+    behaviorTest = mkOption {
+      description = ''
+        Test used to ensure all `providers` of the contract behave the same way.
+
+        For an example of how to write a test for a contract,
+        see the `behaviorTest` in `lib/contracts/file-secrets.nix`.
+      '';
+      # The type should be more precise of course.
+      # There should actually be a NixOSTest type.
+      # And we can probably do something fancy with the `request` and `result` modules.
+      type = functionTo attrs;
+      default =
+        {
+          name,
+          extraModules ? [ ],
+        }:
+        {
+          name = "contracts_<contract>_${name}";
+          containers.machine =
+            { ... }:
+            {
+              imports = extraModules;
+            };
+          testScript =
+            { ... }:
+            ''
+              machine.succeed("echo 'please define a test!' >&2; exit 1")
+            '';
+        };
+      defaultText = lib.literalExpression ''
+        {
+          name,
+          extraModules ? [ ],
+        }:
+        {
+          name = "contracts_<contract>_''${name}";
+          containers.machine =
+            { ... }:
+            {
+              imports = extraModules;
+            };
+          testScript = { ... }: "";
+        }
+      '';
+    };
+  };
+})
diff --git a/lib/contracts/definitions/default.nix b/lib/contracts/definitions/default.nix
index 67d40dedcfa3..6ef05fa4a31c 100644
--- a/lib/contracts/definitions/default.nix
+++ b/lib/contracts/definitions/default.nix
@@ -1,6 +1,7 @@
 # collection of contract templates, defined in `lib` so we can still build the manual.
 # declarations of individual contracts follow the type in `./definition-type.nix`.
 { lib, ... }:
-lib.mapAttrs (_: path: import path { inherit lib; }) {
-  fileSecrets = ./file-secrets.nix;
-}
+lib.mapAttrs (
+  _: path:
+  lib.evalOption (lib.mkOption { type = lib.contract.definitionType; }) (import path { inherit lib; })
+) { fileSecrets = ./file-secrets.nix; }
diff --git a/lib/contracts/module.nix b/lib/contracts/module.nix
index a765b3067824..6056215f8c1e 100644
--- a/lib/contracts/module.nix
+++ b/lib/contracts/module.nix
@@ -85,7 +85,7 @@ in
         `nixos/modules/contracts/default.nix` for the reference implementation.
       '';
       # types are in `lib` as the docs build's sandbox has no `config`.
-      type = attrsOf raw;
+      type = attrsOf lib.contract.definitionType;
     };
     contracts = mkOption {
       description = ''
diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index 0b7b346691cb..f350b30e663e 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -871,6 +871,9 @@ checkConfigError 'The option .merged. in .*/declare-attrList-type-merge.nix. is
 # contracts: basic want -> instances -> results round-trip (no mkContract or mkProviderType)
 checkConfigOutput '^6$' config.contracts.basic.results.consumer.x.value ./contracts-basic.nix
 
+# contracts: mkContract propagates request option defaults via extendSubmodule
+checkConfigOutput '^42$' config.result ./contracts-mkcontract.nix
+
 cat <<EOF
 ====== module tests ======
 $pass Pass
diff --git a/lib/tests/modules/contracts-mkcontract.nix b/lib/tests/modules/contracts-mkcontract.nix
new file mode 100644
index 000000000000..b32faddc2c31
--- /dev/null
+++ b/lib/tests/modules/contracts-mkcontract.nix
@@ -0,0 +1,30 @@
+# Tests that mkContract applies request option overrides correctly.
+# `mkContract { request = { value.default = 42; }; }` must propagate the
+# default through extendSubmodule to the generated option type.
+{
+  lib,
+  config,
+  ...
+}:
+let
+  inherit (lib) mkOption types;
+in
+{
+  imports = [ ./contracts-arithmetic-contract.nix ];
+
+  options = {
+    consumer.myOpt = mkOption {
+      default = { };
+      type = config.contractDefinitions.arithmetic.mkContract {
+        request = {
+          value.default = 42;
+        };
+      };
+    };
+    result = mkOption {
+      type = types.int;
+    };
+  };
+
+  config.result = config.consumer.myOpt.request.value;
+}
