From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/22] lib/contracts: set the default `result` in `mkContract`
Date: Fri, 03 Apr 2026 16:53:49 +0000
Message-ID: <506343.patch.eaca1695b456@nixpkgs.nixlore.dev>
In-Reply-To: <506343@nixpkgs.nixlore.dev>
References: <506343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506343/commits/eaca1695b456523f5ed3e957d6310f5fcf4cd6ea
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add `config.contracts.<contract>.mkContract path overrides`. It sets
the default of each `result` field to the value at `path` in
`config.contracts.<contract>.results`. Thus a consumer sets only the
`request`. A `result` field that sets its own `default` keeps it.
If `path` is not in `results`, evaluation stops with an error that
names the path.

Rename the plain function to `_mkContract`. Use it for consumers that
do not have the contracts module, for example cross-node consumers.
`lib.contract.forModule` gives `mkContract`. If the contracts module is
not imported, a `result` default that is used gives an error.

Use `mkContract` in `nixos/stash`, the chaining test and the docs.

Assisted-by: Claude:claude-fable-5-2
---
 lib/contracts/definition-type.nix             | 19 ++---
 lib/contracts/helpers.nix                     | 59 +++++++++++++++-
 lib/contracts/module.nix                      | 69 +++++++++++++------
 lib/tests/modules.sh                          |  8 ++-
 lib/tests/modules/contracts-mkcontract.nix    |  6 +-
 .../modules/contracts-result-default.nix      | 19 ++++-
 nixos/doc/manual/development/contracts.md     | 12 ++--
 nixos/modules/contracts/default.nix           |  2 +-
 nixos/modules/services/web-apps/stash.nix     |  9 +--
 nixos/tests/contracts/chaining.nix            |  5 +-
 .../contracts/cross-node-modular-services.nix |  2 +-
 11 files changed, 151 insertions(+), 59 deletions(-)

diff --git a/lib/contracts/definition-type.nix b/lib/contracts/definition-type.nix
index 79f6284c1da0..24ff02d94681 100644
--- a/lib/contracts/definition-type.nix
+++ b/lib/contracts/definition-type.nix
@@ -73,11 +73,15 @@ submodule (contract: {
           };
         };
     };
-    mkContract = mkOption {
+    _mkContract = mkOption {
       description = ''
         Augment the contract interface's type using a set of overrides.
 
-        `contract.mkContract :: attrs -> optionType`
+        Note that this does not set a default for the `result`.
+        For consumers on the node of the provider, use `config.contracts.<contract>.mkContract` instead,
+        which sets the default of each `result` field from `config.contracts.<contract>.results`.
+
+        `contract._mkContract :: attrs -> optionType`
 
         **Inputs:**
 
@@ -95,13 +99,12 @@ submodule (contract: {
         {
           options.foo = mkOption {
             default = { };
-            type = config.contractType."<contract>".mkContract
-              {
-                bar = {
-                  default = 10;
-                  defaultText = "10";
-                };
+            type = config.contractDefinitions."<contract>"._mkContract {
+              request.bar = {
+                default = 10;
+                defaultText = "10";
               };
+            };
           };
         }
         ```
diff --git a/lib/contracts/helpers.nix b/lib/contracts/helpers.nix
index d12b728c0bc2..12483b3caad7 100644
--- a/lib/contracts/helpers.nix
+++ b/lib/contracts/helpers.nix
@@ -20,7 +20,7 @@
   isInstance = v: lib.isAttrs v && v ? result;
 
   /**
-    Rebind every contract's `mkProviderType` against a NixOS module's `config`,
+    Rebind every contract's `mkProviderType` and `mkContract` against a NixOS module's `config`,
     returning an attrset shaped like `lib.contracts` extended with any
     contracts defined inline on `config.contractDefinitions`.
 
@@ -37,13 +37,18 @@
     version produces an identical option type shape, only without runtime want
     forwarding, which is irrelevant to rendered docs.
 
+    For each contract, `mkContract` is the bridge `config.contracts.<name>.mkContract`,
+    which sets the default of each `result` field from `config.contracts.<name>.results`.
+    When `config.contracts` is absent, the fallback gives the same `defaultText`,
+    but its `default` fails when evaluated.
+
     Use this in provider modules to bind one or more contracts at once,
     including contracts defined inline on `config.contractDefinitions`:
 
     ```nix
     inherit (lib.contract.forModule config) fileSecrets databaseConnection;
     # then: type = fileSecrets.mkProviderType { ... };
-    #       type = databaseConnection.mkProviderType { ... };
+    #       type = databaseConnection.mkContract [ "<consumer>" "<option>" ] { ... };
     ```
 
     lib.contract.forModule :: moduleConfig -> { <contractName> = contract; ... }
@@ -58,9 +63,59 @@
       contract
       // {
         mkProviderType = moduleConfig.contracts.${name}.mkProviderType or contract._mkProviderType;
+        mkContract =
+          moduleConfig.contracts.${name}.mkContract or (lib.contract._mkContractAt {
+            inherit contract;
+            contractName = name;
+            results = throw "contracts.${name}: `results` is not available, because the contracts module is not imported.";
+          });
       }
     ) contracts;
 
+  /**
+    Internal. Make the consumer type of `config.contracts.<contract>.mkContract`.
+
+    For each field of the `result` of the contract interface, set the default
+    to the field at `path` in `results`. A field in `overrides.result` that sets
+    `default` replaces the generated field. Other fields in `overrides.result`
+    extend the generated field.
+
+    lib.contract._mkContractAt :: { contract, contractName, results } -> [ str ] -> attrs -> optionType
+  */
+  _mkContractAt =
+    {
+      contract,
+      contractName,
+      results,
+    }:
+    path: overrides:
+    let
+      pathText = lib.showAttrPath path;
+      userResult = overrides.result or { };
+      leaf =
+        let
+          v = lib.attrByPath path null results;
+        in
+        if v == null then
+          throw "contracts.${contractName}: `results.${pathText}` does not exist. Make sure that the path given to `mkContract` is the path of the option in `contracts.${contractName}.want`."
+        else
+          v;
+      generated = k: {
+        default = leaf.${k};
+        defaultText = lib.literalExpression "config.contracts.${contractName}.results.${pathText}.${k}";
+      };
+    in
+    contract._mkContract (
+      overrides
+      // {
+        result =
+          userResult
+          // lib.mapAttrs (
+            k: _: if (userResult.${k} or { }) ? default then userResult.${k} else generated k // userResult.${k} or { }
+          ) contract.interface.result;
+      }
+    );
+
   /**
     Generic skeleton for a contract `behaviorTest`.
 
diff --git a/lib/contracts/module.nix b/lib/contracts/module.nix
index 5f9bbc17db1b..9e76bddf18df 100644
--- a/lib/contracts/module.nix
+++ b/lib/contracts/module.nix
@@ -262,12 +262,14 @@ in
                       { lib, config, ... }:
                       let
                         cfg = config.services."<consumer>";
-                        inherit (lib.contracts) ${contractName};
+                        inherit (lib.contract.forModule config) ${contractName};
                       in
                       {
                         options.services."<consumer>"."<option>" = lib.mkOption {
-                          default = config.contracts.${contractName}.requests;
-                          type = ${contractName}.mkContract {
+                          default = { };
+                          # The default of each `result` field comes from
+                          # `config.contracts.${contractName}.results."<consumer>"."<option>"`.
+                          type = ${contractName}.mkContract [ "<consumer>" "<option>" ] {
                             request = {
                               # "<attr>".default = ...;
                             };
@@ -279,9 +281,6 @@ in
                           contracts.${contractName}.want."<consumer>" = {
                             inherit (cfg) <option>;
                           };
-
-                          services."<consumer>"."<option>".result =
-                            config.contracts.${contractName}.results."<consumer>"."<option>";
                         };
                       }
                       ```
@@ -419,9 +418,9 @@ in
                       Used in the consumer like:
 
                       ```nix
-                      { lib, ... }:
+                      { lib, config, ... }:
                       let
-                        inherit (lib.contracts) ${contractName};
+                        inherit (lib.contract.forModule config) ${contractName};
                       in
                       {
                         options = {
@@ -437,12 +436,10 @@ in
                               ```
                             ${"'"}';
                             default = { };
-                            type = ${contractName}.mkContract {
-                              # The user can define a part of the option, and this default stays.
-                              result."<attr>" = {
-                                default = config.contracts.${contractName}.results."<consumer>"."<instance>"."<attr>";
-                                defaultText = lib.literalExpression "config.contracts.${contractName}.results.\"<consumer>\".\"<instance>\".\"<attr>\"";
-                              };
+                            # The default of each `result` field comes from
+                            # `config.contracts.${contractName}.results."<consumer>"."<instance>"`.
+                            # The user can define a part of the option, and this default stays.
+                            type = ${contractName}.mkContract [ "<consumer>" "<instance>" ] {
                               request = {
                                 # "<attr>".default = ...;
                               };
@@ -555,7 +552,7 @@ in
                       ```nix
                       { lib, config, ... }:
                       let
-                        inherit (lib.contracts) ${contractName};
+                        inherit (lib.contract.forModule config) ${contractName};
                       in
                       {
                         options.services."<consumer>"."<option>" = lib.mkOption {
@@ -570,12 +567,10 @@ in
                             ```
                           ${"'"}';
                           default = { };
-                          type = ${contractName}.mkContract {
-                            # The user can define a part of the option, and this default stays.
-                            result."<attr>" = {
-                              default = config.contracts.${contractName}.results."<consumer>"."<option>"."<attr>";
-                              defaultText = lib.literalExpression "config.contracts.${contractName}.results.\"<consumer>\".\"<option>\".\"<attr>\"";
-                            };
+                          # The default of each `result` field comes from
+                          # `config.contracts.${contractName}.results."<consumer>"."<option>"`.
+                          # The user can define a part of the option, and this default stays.
+                          type = ${contractName}.mkContract [ "<consumer>" "<option>" ] {
                             request = {
                               # "<attr>".default = ...;
                             };
@@ -671,6 +666,38 @@ in
                     readOnly = true;
                     default = args: contractType._mkProviderType (args // { _requests = contract.config.requests; });
                   };
+                  mkContract = mkOption {
+                    description = ''
+                      Make the type for an option of a consumer of the ${contractName} contract.
+
+                      Note that, for options that must work in the sandbox of the NixOS manual builds,
+                      one should instead use `(lib.contract.forModule config).${contractName}.mkContract`.
+
+                      Unlike `contractDefinitions.${contractName}._mkContract`, sets the default of each
+                      `result` field from `config.contracts.${contractName}.results` at `path`.
+                      Thus the user sets only the `request`.
+
+                      `config.contracts.<contract>.mkContract :: [ str ] -> attrs -> optionType`
+
+                      **Inputs:**
+
+                      `path`
+
+                      : 1\. The path of the option in `contracts.${contractName}.want`, e.g. `[ "<consumer>" "<option>" ]`.
+
+                      `overrides`
+
+                      : 2\. Overrides for `{ request, result }` submodule types (to e.g. add defaults).
+                      A `result` field that sets `default` replaces the default from `results`.
+                    '';
+                    type = types.functionTo (types.functionTo types.optionType);
+                    readOnly = true;
+                    default = lib.contract._mkContractAt {
+                      contract = contractType;
+                      inherit contractName;
+                      inherit (contract.config) results;
+                    };
+                  };
                 };
                 # Provide the asserting default for `instances` via config rather
                 # than on the option itself: the docs build sandbox evaluates option
diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index 8eda63eec8e8..a68275a2aad6 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -925,10 +925,10 @@ checkConfigOutput '^"5"$' config.routed.incrementValue ./contracts-provider-sele
 # (regression for the `_requests` re-application at `mkDefault` in mkProviderType).
 checkConfigOutput '^12$' config.contracts.wantForwarding.results.consumer.instance.value ./contracts-partial-overrides.nix
 
-# contracts: mkContract propagates request option defaults via extendSubmodule
+# contracts: _mkContract propagates request option defaults via extendSubmodule
 checkConfigOutput '^42$' config.result ./contracts-mkcontract.nix
 
-# contracts: a consumer sends its full options to `want`, and sets the default of each `result` from `results`
+# contracts: a consumer sends its full options to `want`, and `mkContract` sets the default of each `result` from `results`
 checkConfigOutput '^6$' config.consumer.routed.result.value ./contracts-result-default.nix
 # a partial definition of an option keeps the default `result`
 checkConfigOutput '^43$' config.consumer.partial.result.value ./contracts-result-default.nix
@@ -938,6 +938,10 @@ checkConfigOutput '^100$' config.consumer.unrouted.result.value ./contracts-resu
 checkConfigError 'contracts\.number: an instance is .want.ed but routed to no provider' config.consumer.noProvider.result.value ./contracts-result-default.nix
 # a consumer whose options all have a path or `null` sends no request to the default provider
 STRICT_EVAL=1 checkConfigOutput '^{}$' config.increment ./contracts-result-default.nix ./contracts-result-default-no-request.nix
+# the path given to `mkContract` must be the path in `want`
+checkConfigError 'contracts\.number: .results\.app\.elsewhere. does not exist' config.mismatched.result.value ./contracts-result-default.nix
+# a `result` default in the overrides of `mkContract` replaces the default from `results`
+checkConfigOutput '^7$' config.overridden.result.value ./contracts-result-default.nix
 
 # contracts: varying nesting depths in want (flat, grouped, deeply nested)
 checkConfigOutput '^2$' config.contracts.arithmetic.results.myapp.simple.value ./contracts-nesting-consumer.nix
diff --git a/lib/tests/modules/contracts-mkcontract.nix b/lib/tests/modules/contracts-mkcontract.nix
index b32faddc2c31..7a9d4ceeb00f 100644
--- a/lib/tests/modules/contracts-mkcontract.nix
+++ b/lib/tests/modules/contracts-mkcontract.nix
@@ -1,5 +1,5 @@
-# Tests that mkContract applies request option overrides correctly.
-# `mkContract { request = { value.default = 42; }; }` must propagate the
+# Tests that _mkContract applies request option overrides correctly.
+# `_mkContract { request = { value.default = 42; }; }` must propagate the
 # default through extendSubmodule to the generated option type.
 {
   lib,
@@ -15,7 +15,7 @@ in
   options = {
     consumer.myOpt = mkOption {
       default = { };
-      type = config.contractDefinitions.arithmetic.mkContract {
+      type = config.contractDefinitions.arithmetic._mkContract {
         request = {
           value.default = 42;
         };
diff --git a/lib/tests/modules/contracts-result-default.nix b/lib/tests/modules/contracts-result-default.nix
index 7517c6cc264c..0ba60652b346 100644
--- a/lib/tests/modules/contracts-result-default.nix
+++ b/lib/tests/modules/contracts-result-default.nix
@@ -1,4 +1,4 @@
-# A consumer sends its full contract options to `want`, and sets the default of each `result` from `results`.
+# A consumer sends its full contract options to `want`, and `mkContract` sets the default of each `result` from `results`.
 # Thus the user sets only the `request`.
 {
   config,
@@ -16,9 +16,8 @@ let
     mkOption {
       type = types.nullOr (
         types.either types.path (
-          config.contractDefinitions.number.mkContract {
+          number.mkContract [ "app" name ] {
             request.value.default = 42;
-            result.value.default = number.results.app.${name}.value;
           }
         )
       );
@@ -50,6 +49,20 @@ in
       };
       default = number.providerRequests.increment;
     };
+
+    # The path given to `mkContract` is not the path in `want`.
+    mismatched = mkOption {
+      type = number.mkContract [ "app" "elsewhere" ] { };
+      default = { };
+    };
+
+    # A `result` field that sets `default` replaces the default from `results`.
+    overridden = mkOption {
+      type = number.mkContract [ "app" "routed" ] {
+        result.value.default = 7;
+      };
+      default = { };
+    };
   };
 
   config = {
diff --git a/nixos/doc/manual/development/contracts.md b/nixos/doc/manual/development/contracts.md
index 04e90b50702a..125d416e5c6d 100644
--- a/nixos/doc/manual/development/contracts.md
+++ b/nixos/doc/manual/development/contracts.md
@@ -30,17 +30,13 @@ A consumer registers entries under `contracts.<type>.want` and reads from `contr
 { lib, config, ... }:
 let
   cfg = config.services.stash;
-  inherit (lib.contracts) fileSecrets;
+  inherit (lib.contract.forModule config) fileSecrets;
 in
 {
   options.services.stash = {
     passwordFile = lib.mkOption {
       type = lib.types.nullOr (
-        fileSecrets.mkContract {
-          result.path = {
-            default = config.contracts.fileSecrets.results.stash.passwordFile.path;
-            defaultText = lib.literalExpression "config.contracts.fileSecrets.results.stash.passwordFile.path";
-          };
+        fileSecrets.mkContract [ "stash" "passwordFile" ] {
           request = {
             owner.default = cfg.user;
             group.default = cfg.group;
@@ -73,7 +69,7 @@ The default of the option is `null`, thus the consumer sends no request until th
 
 If no provider is selected, the evaluation of the `result` fails with an error that tells which option to set. A `result` that the user defines replaces the default.
 
-`mkContract` returns a `submodule` type with the contract's `request` and `result` fields. `nestedAttrsOf` lets `want` be flat (`want.stash.secret`), grouped (`want.stash.db.primary`), or arbitrarily deep — `results` mirrors the same structure.
+`mkContract` returns a `submodule` type with the contract's `request` and `result` fields. Its first argument is the path of the option in `want`, here `[ "stash" "passwordFile" ]`. The default of each `result` field comes from `results` at this path. A consumer whose `want` is on another node uses `contractDefinitions.<type>._mkContract`, which sets no default for the `result`. `nestedAttrsOf` lets `want` be flat (`want.stash.secret`), grouped (`want.stash.db.primary`), or arbitrarily deep — `results` mirrors the same structure.
 
 ## Providers {#contracts-providers}
 
@@ -89,7 +85,7 @@ A provider implements `mkProviderType` and registers itself under `contracts.<ty
   ...
 }:
 let
-  inherit (lib.contracts) fileSecrets;
+  inherit (lib.contract.forModule config) fileSecrets;
 in
 {
   options.testing.hardcoded-secret = lib.mkOption {
diff --git a/nixos/modules/contracts/default.nix b/nixos/modules/contracts/default.nix
index 2bc93fd74c6c..be6deb21bcab 100644
--- a/nixos/modules/contracts/default.nix
+++ b/nixos/modules/contracts/default.nix
@@ -26,7 +26,7 @@
   meta.doc = ./contracts.md;
   # Seed nixpkgs-shipped contract types so they appear in `config.contractDefinitions`
   # alongside any user-defined types.
-  # Only settable fields are listed here; `_mkProviderType` and `mkContract` are
+  # Only settable fields are listed here; `_mkProviderType` and `_mkContract` are
   # `readOnly` options whose defaults must not be overridden from config.
   config.contractDefinitions = lib.mapAttrs (_: contract: {
     inherit (contract) meta interface behaviorTest;
diff --git a/nixos/modules/services/web-apps/stash.nix b/nixos/modules/services/web-apps/stash.nix
index 8586a7c1b29f..f66e009d4b92 100644
--- a/nixos/modules/services/web-apps/stash.nix
+++ b/nixos/modules/services/web-apps/stash.nix
@@ -6,7 +6,6 @@
 }:
 let
   inherit (lib)
-    contracts
     getExe
     literalExpression
     mkEnableOption
@@ -17,7 +16,7 @@ let
     toUpper
     types
     ;
-  inherit (contracts) fileSecrets;
+  inherit (lib.contract.forModule config) fileSecrets;
 
   cfg = config.services.stash;
 
@@ -372,11 +371,7 @@ let
   secretOptionType =
     name:
     let
-      contractSecretsType = fileSecrets.mkContract {
-        result.path = {
-          default = config.contracts.fileSecrets.results.stash.${name}.path;
-          defaultText = literalExpression "config.contracts.fileSecrets.results.stash.${name}.path";
-        };
+      contractSecretsType = fileSecrets.mkContract [ "stash" name ] {
         request = {
           owner.default = cfg.user;
           group.default = cfg.group;
diff --git a/nixos/tests/contracts/chaining.nix b/nixos/tests/contracts/chaining.nix
index 5f1f899348ab..cb9999918642 100644
--- a/nixos/tests/contracts/chaining.nix
+++ b/nixos/tests/contracts/chaining.nix
@@ -64,7 +64,7 @@ in
 
       options.services.webapp.db = mkOption {
         description = "Database connection for the webapp.";
-        type = databaseConnection.mkContract {
+        type = databaseConnection.mkContract [ "webapp" "db" ] {
           request.dbName.default = "webappdb";
         };
       };
@@ -86,9 +86,8 @@ in
       config = {
         contractDefinitions.databaseConnection = dbContractDef;
 
-        # Consumer wiring: register want, read result.
+        # Consumer wiring: register want. The default of `result` comes from `results`.
         contracts.databaseConnection.want.webapp.db = config.services.webapp.db;
-        services.webapp.db.result = config.contracts.databaseConnection.results.webapp.db;
 
         # Provider wiring: register provider.
         contracts.databaseConnection.providers.pgProvider.module =
diff --git a/nixos/tests/contracts/cross-node-modular-services.nix b/nixos/tests/contracts/cross-node-modular-services.nix
index 4709aa154f8d..789076b19627 100644
--- a/nixos/tests/contracts/cross-node-modular-services.nix
+++ b/nixos/tests/contracts/cross-node-modular-services.nix
@@ -23,7 +23,7 @@ let
       imports = [ arithmeticContract ];
       options.consumer.operation = lib.mkOption {
         default.result = config.contracts.arithmetic.results.operation;
-        type = config.contractDefinitions.arithmetic.mkContract { };
+        type = config.contractDefinitions.arithmetic._mkContract { };
       };
       config = {
         consumer.operation.request.value = 5;
