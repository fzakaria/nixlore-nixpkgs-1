From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/22] nixos/stash: set the default `result` from `results`
Date: Fri, 03 Apr 2026 16:53:48 +0000
Message-ID: <506343.patch.f0b1766fed00@nixpkgs.nixlore.dev>
In-Reply-To: <506343@nixpkgs.nixlore.dev>
References: <506343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506343/commits/f0b1766fed0063de57405a38a1d18f523a69e1ce
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The contract options of `stash` set the default of `result.path` in their type, from `contracts.fileSecrets.results`. Thus the default stays when the user defines a part of an option, for example only `request.mode`. A user who selects a provider sets only `services.stash.passwordFile = { };`, and does not connect the `result`. A `result` that the user defines replaces the default.

The module sends only the options that have a contract to `contracts.fileSecrets.want`. An option that has a path does not send an empty request, which a default provider cannot evaluate.

Use this form in the manual and in the `stash` test. Add tests in `lib/tests/modules.sh` for the default, for a manual `result`, for the error when there is no provider, and for a consumer that sends no request.

Assisted-by: Claude:claude-fable-5-2
---
 lib/contracts/module.nix                      |  22 ++--
 lib/tests/modules.sh                          |  11 ++
 .../contracts-result-default-no-request.nix   |   9 ++
 .../modules/contracts-result-default.nix      | 103 ++++++++++++++++++
 nixos/doc/manual/development/contracts.md     |  25 ++++-
 nixos/modules/services/web-apps/stash.nix     |  28 ++---
 nixos/tests/stash.nix                         |   2 +-
 7 files changed, 169 insertions(+), 31 deletions(-)
 create mode 100644 lib/tests/modules/contracts-result-default-no-request.nix
 create mode 100644 lib/tests/modules/contracts-result-default.nix

diff --git a/lib/contracts/module.nix b/lib/contracts/module.nix
index ecebbfc80779..5f9bbc17db1b 100644
--- a/lib/contracts/module.nix
+++ b/lib/contracts/module.nix
@@ -422,7 +422,6 @@ in
                       { lib, ... }:
                       let
                         inherit (lib.contracts) ${contractName};
-                        inherit (config.contracts.${contractName}.results."<consumer>") <instance>;
                       in
                       {
                         options = {
@@ -437,11 +436,13 @@ in
                               services."<provider>".${contractName}."<consumer>"."<instance>"."<attr>" = ...;
                               ```
                             ${"'"}';
-                            default.result = <instance>;
-                            defaultText = lib.literalExpression ${"'"}'
-                              { result = config.contracts.${contractName}.results."<consumer>"."<instance>"; }
-                            ${"'"}';
+                            default = { };
                             type = ${contractName}.mkContract {
+                              # The user can define a part of the option, and this default stays.
+                              result."<attr>" = {
+                                default = config.contracts.${contractName}.results."<consumer>"."<instance>"."<attr>";
+                                defaultText = lib.literalExpression "config.contracts.${contractName}.results.\"<consumer>\".\"<instance>\".\"<attr>\"";
+                              };
                               request = {
                                 # "<attr>".default = ...;
                               };
@@ -555,7 +556,6 @@ in
                       { lib, config, ... }:
                       let
                         inherit (lib.contracts) ${contractName};
-                        inherit (config.contracts.${contractName}.results."<consumer>") <option>;
                       in
                       {
                         options.services."<consumer>"."<option>" = lib.mkOption {
@@ -569,11 +569,13 @@ in
                             services."<provider>".${contractName}."<consumer>"."<option>"."<attr>" = ...;
                             ```
                           ${"'"}';
-                          default.result = <option>;
-                          defaultText = lib.literalExpression ${"'"}'
-                            { result = config.contracts.${contractName}.results."<consumer>"."<option>"; }
-                          ${"'"}';
+                          default = { };
                           type = ${contractName}.mkContract {
+                            # The user can define a part of the option, and this default stays.
+                            result."<attr>" = {
+                              default = config.contracts.${contractName}.results."<consumer>"."<option>"."<attr>";
+                              defaultText = lib.literalExpression "config.contracts.${contractName}.results.\"<consumer>\".\"<option>\".\"<attr>\"";
+                            };
                             request = {
                               # "<attr>".default = ...;
                             };
diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index 20f9d9f5220d..8eda63eec8e8 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -928,6 +928,17 @@ checkConfigOutput '^12$' config.contracts.wantForwarding.results.consumer.instan
 # contracts: mkContract propagates request option defaults via extendSubmodule
 checkConfigOutput '^42$' config.result ./contracts-mkcontract.nix
 
+# contracts: a consumer sends its full options to `want`, and sets the default of each `result` from `results`
+checkConfigOutput '^6$' config.consumer.routed.result.value ./contracts-result-default.nix
+# a partial definition of an option keeps the default `result`
+checkConfigOutput '^43$' config.consumer.partial.result.value ./contracts-result-default.nix
+# a `result` that the user defines replaces the default, with and without a provider
+checkConfigOutput '^100$' config.consumer.manual.result.value ./contracts-result-default.nix
+checkConfigOutput '^100$' config.consumer.unrouted.result.value ./contracts-result-default.nix
+checkConfigError 'contracts\.number: an instance is .want.ed but routed to no provider' config.consumer.noProvider.result.value ./contracts-result-default.nix
+# a consumer whose options all have a path or `null` sends no request to the default provider
+STRICT_EVAL=1 checkConfigOutput '^{}$' config.increment ./contracts-result-default.nix ./contracts-result-default-no-request.nix
+
 # contracts: varying nesting depths in want (flat, grouped, deeply nested)
 checkConfigOutput '^2$' config.contracts.arithmetic.results.myapp.simple.value ./contracts-nesting-consumer.nix
 checkConfigOutput '^11$' config.contracts.arithmetic.results.myapp.db.primary.value ./contracts-nesting-consumer.nix
diff --git a/lib/tests/modules/contracts-result-default-no-request.nix b/lib/tests/modules/contracts-result-default-no-request.nix
new file mode 100644
index 000000000000..bed8bb33e80f
--- /dev/null
+++ b/lib/tests/modules/contracts-result-default-no-request.nix
@@ -0,0 +1,9 @@
+# No options consume contracts, so the default provider gets no request.
+{ config, lib, ... }:
+{
+  consumer = lib.genAttrs [ "routed" "partial" "manual" "unrouted" "noProvider" ] (
+    _: lib.mkForce null
+  );
+
+  contracts.number.defaultProvider = config.contracts.number.providers.increment;
+}
diff --git a/lib/tests/modules/contracts-result-default.nix b/lib/tests/modules/contracts-result-default.nix
new file mode 100644
index 000000000000..7517c6cc264c
--- /dev/null
+++ b/lib/tests/modules/contracts-result-default.nix
@@ -0,0 +1,103 @@
+# A consumer sends its full contract options to `want`, and sets the default of each `result` from `results`.
+# Thus the user sets only the `request`.
+{
+  config,
+  lib,
+  options,
+  ...
+}:
+
+let
+  inherit (lib) mkOption types;
+  inherit (config.contracts) number;
+
+  consumerOption =
+    name:
+    mkOption {
+      type = types.nullOr (
+        types.either types.path (
+          config.contractDefinitions.number.mkContract {
+            request.value.default = 42;
+            result.value.default = number.results.app.${name}.value;
+          }
+        )
+      );
+      default = null;
+    };
+in
+{
+  imports = [ lib.contract.module ];
+
+  options = {
+    meta = mkOption {
+      type = types.attrs;
+      default = { };
+    };
+
+    consumer = lib.genAttrs [
+      "routed"
+      "partial"
+      "manual"
+      "unrouted"
+      "noProvider"
+      "path"
+      "unset"
+    ] consumerOption;
+
+    increment = mkOption {
+      type = number.mkProviderType {
+        fulfill = request: { value = request.value + 1; };
+      };
+      default = number.providerRequests.increment;
+    };
+  };
+
+  config = {
+    contractDefinitions.number = {
+      meta = {
+        description = "A number.";
+        maintainers = [ ];
+      };
+      interface = {
+        request.value = mkOption {
+          description = "Input value.";
+          type = types.int;
+        };
+        result.value = mkOption {
+          description = "Output value.";
+          type = types.int;
+        };
+      };
+    };
+
+    consumer = {
+      routed.request.value = 5;
+      partial = { };
+      manual = {
+        request.value = 1;
+        result.value = 100;
+      };
+      unrouted = {
+        request.value = 1;
+        result.value = 100;
+      };
+      noProvider.request.value = 1;
+      path = "/some/path";
+    };
+
+    contracts.number = {
+      want.app = lib.mapAttrs (_: v: lib.mkIf (lib.contract.isInstance v) v) config.consumer;
+      providers.increment = {
+        module = options.increment;
+        contract = [ ];
+      };
+      instances = lib.mkIf (number.defaultProvider == null) {
+        app = {
+          routed = number.providers.increment;
+          partial = number.providers.increment;
+          manual = number.providers.increment;
+        };
+      };
+    };
+  };
+}
diff --git a/nixos/doc/manual/development/contracts.md b/nixos/doc/manual/development/contracts.md
index ec559656861f..04e90b50702a 100644
--- a/nixos/doc/manual/development/contracts.md
+++ b/nixos/doc/manual/development/contracts.md
@@ -30,13 +30,17 @@ A consumer registers entries under `contracts.<type>.want` and reads from `contr
 { lib, config, ... }:
 let
   cfg = config.services.stash;
-  inherit (contracts) fileSecrets;
+  inherit (lib.contracts) fileSecrets;
 in
 {
   options.services.stash = {
     passwordFile = lib.mkOption {
       type = lib.types.nullOr (
         fileSecrets.mkContract {
+          result.path = {
+            default = config.contracts.fileSecrets.results.stash.passwordFile.path;
+            defaultText = lib.literalExpression "config.contracts.fileSecrets.results.stash.passwordFile.path";
+          };
           request = {
             owner.default = cfg.user;
             group.default = cfg.group;
@@ -47,15 +51,28 @@ in
   };
 
   config = {
-    contracts.fileSecrets.want.stash = {
+    contracts.fileSecrets.want.stash = lib.mapAttrs (_: v: lib.mkIf (lib.contract.isInstance v) v) {
       inherit (cfg) passwordFile;
     };
-
-    services.stash.passwordFile.result = config.contracts.fileSecrets.results.stash.passwordFile;
   };
 }
 ```
 
+The consumer sends its full option to `want`. The contracts module reads only the `request` of each entry, thus a `result` that comes from `results` does not cause infinite recursion.
+
+The default of the option is `null`, thus the consumer sends no request until the user sets the option. The user then selects a provider and sets the option:
+
+```nix
+{ config, ... }:
+{
+  contracts.fileSecrets.defaultProvider = config.contracts.fileSecrets.providers.hardcoded-secret;
+  services.stash.passwordFile = { };
+  testing.hardcoded-secret.fileSecrets.stash.passwordFile.content = "MyPassword";
+}
+```
+
+If no provider is selected, the evaluation of the `result` fails with an error that tells which option to set. A `result` that the user defines replaces the default.
+
 `mkContract` returns a `submodule` type with the contract's `request` and `result` fields. `nestedAttrsOf` lets `want` be flat (`want.stash.secret`), grouped (`want.stash.db.primary`), or arbitrarily deep — `results` mirrors the same structure.
 
 ## Providers {#contracts-providers}
diff --git a/nixos/modules/services/web-apps/stash.nix b/nixos/modules/services/web-apps/stash.nix
index ce4f1add6af5..8586a7c1b29f 100644
--- a/nixos/modules/services/web-apps/stash.nix
+++ b/nixos/modules/services/web-apps/stash.nix
@@ -18,7 +18,6 @@ let
     types
     ;
   inherit (contracts) fileSecrets;
-  inherit (config.contracts.fileSecrets.results.stash) jwtSecretKey sessionStoreKey;
 
   cfg = config.services.stash;
 
@@ -371,8 +370,13 @@ let
     };
 
   secretOptionType =
+    name:
     let
       contractSecretsType = fileSecrets.mkContract {
+        result.path = {
+          default = config.contracts.fileSecrets.results.stash.${name}.path;
+          defaultText = literalExpression "config.contracts.fileSecrets.results.stash.${name}.path";
+        };
         request = {
           owner.default = cfg.user;
           group.default = cfg.group;
@@ -448,7 +452,7 @@ in
       };
 
       passwordFile = mkOption {
-        type = types.nullOr secretOptionType;
+        type = types.nullOr (secretOptionType "passwordFile");
         default = null;
         example = "/path/to/password/file";
         description = ''
@@ -462,20 +466,14 @@ in
       };
 
       jwtSecretKey = mkOption {
-        type = secretOptionType;
+        type = secretOptionType "jwtSecretKey";
         description = "Path to file containing a secret used to sign JWT tokens.";
-        default.result = jwtSecretKey;
-        defaultText = ''
-          { result = config.contracts.fileSecrets.results.stash.jwtSecretKey; }
-        '';
+        default = { };
       };
       sessionStoreKey = mkOption {
-        type = secretOptionType;
+        type = secretOptionType "sessionStoreKey";
         description = "Path to file containing a secret for session store.";
-        default.result = sessionStoreKey;
-        defaultText = ''
-          { result = config.contracts.fileSecrets.results.stash.sessionStoreKey; }
-        '';
+        default = { };
       };
 
       mutableSettings = mkOption {
@@ -511,10 +509,8 @@ in
       }
     ];
 
-    contracts.fileSecrets.want.stash = {
-      passwordFile = if isInstance cfg.passwordFile then cfg.passwordFile else { };
-      jwtSecretKey = if isInstance cfg.jwtSecretKey then cfg.jwtSecretKey else { };
-      sessionStoreKey = if isInstance cfg.sessionStoreKey then cfg.sessionStoreKey else { };
+    contracts.fileSecrets.want.stash = lib.mapAttrs (_: v: mkIf (isInstance v) v) {
+      inherit (cfg) passwordFile jwtSecretKey sessionStoreKey;
     };
 
     services.stash.settings = {
diff --git a/nixos/tests/stash.nix b/nixos/tests/stash.nix
index 364ae5803c2f..da0f19ed3806 100644
--- a/nixos/tests/stash.nix
+++ b/nixos/tests/stash.nix
@@ -60,7 +60,7 @@ import ./make-test-python.nix (
 
             stash = [ { path = "/srv"; } ];
           };
-          passwordFile.result = config.contracts.fileSecrets.results.stash.passwordFile;
+          passwordFile = { };
         };
         contracts.fileSecrets.defaultProvider = config.contracts.fileSecrets.providers.hardcoded-secret;
         testing.hardcoded-secret.fileSecrets.stash = {
