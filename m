From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/19] lib/contracts: add `forModule` helper
Date: Fri, 03 Apr 2026 16:53:36 +0000
Message-ID: <506343.patch.b06d61aa1d2d@nixpkgs.nixlore.dev>
In-Reply-To: <506343@nixpkgs.nixlore.dev>
References: <506343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506343/commits/b06d61aa1d2d9d938e29e0d888f16b3c1b2e46c8
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`lib.contract.forModule config` rebinds every contract's
`mkProviderType` and `mkContract` against the module's `config`,
returning an attrset shaped like `lib.contracts` and extended with any
inline contracts on `config.contractDefinitions`. For each contract, it
prefers the bridges (`config.contracts.<name>.mkProviderType` and
`config.contracts.<name>.mkContract`) when available and falls back to
the raw lib functions -- so modules built inside the NixOS-manual
sandbox (where `contracts` is absent) still get a valid type. The
`mkContract` fallback gives the same `defaultText`, but its `default`
fails when evaluated.

The consumer examples in the option documentation use `forModule` and
`mkContract` with the path of the option in `want`.

Switches the submodule-request test to consume `mkProviderType`
through `forModule`.

Assisted-by: Claude:claude-opus-4-7[1m]
Assisted-by: Claude:claude-fable-5-2
---
 lib/contracts/helpers.nix                     | 53 +++++++++++++++++++
 lib/contracts/module.nix                      | 39 +++++++-------
 .../modules/contracts-submodule-request.nix   |  7 ++-
 3 files changed, 74 insertions(+), 25 deletions(-)

diff --git a/lib/contracts/helpers.nix b/lib/contracts/helpers.nix
index f407b48ff539..7066d6a9a4c2 100644
--- a/lib/contracts/helpers.nix
+++ b/lib/contracts/helpers.nix
@@ -19,6 +19,59 @@
   */
   isInstance = v: lib.isAttrs v && v ? result;
 
+  /**
+    Rebind every contract's `mkProviderType` and `mkContract` against a NixOS module's `config`,
+    returning an attrset shaped like `lib.contracts` extended with any
+    contracts defined inline on `config.contractDefinitions`.
+
+    This makes for the idiomatic way to access `mkProviderType` for providers subject
+    to the sandboxing used in builds of the NixOS manual.
+    In other cases, one may instead use `config.contracts.<contract>.mkProviderType`.
+
+    For each contract, prefers the bridge (`config.contracts.<name>.mkProviderType`)
+    when available - the bridge pre-binds `_requests` so consumer `want` request
+    data is forwarded into each leaf (see `_mkProviderType`'s `_requests`
+    parameter in `./definition-type.nix`). Falls back to the pure lib function
+    when `config.contracts` is absent (e.g. inside the manual docs build's
+    per-module sandbox, where the contracts module is not imported); the lib
+    version produces an identical option type shape, only without runtime want
+    forwarding, which is irrelevant to rendered docs.
+
+    For each contract, `mkContract` is the bridge `config.contracts.<name>.mkContract`,
+    which sets the default of each `result` field from `config.contracts.<name>.results`.
+    When `config.contracts` is absent, the fallback gives the same `defaultText`,
+    but its `default` fails when evaluated.
+
+    Use this in provider modules to bind one or more contracts at once,
+    including contracts defined inline on `config.contractDefinitions`:
+
+    ```nix
+    inherit (lib.contract.forModule config) fileSecrets databaseConnection;
+    # then: type = fileSecrets.mkProviderType { ... };
+    #       type = databaseConnection.mkContract [ "<consumer>" "<option>" ] { ... };
+    ```
+
+    lib.contract.forModule :: moduleConfig -> { <contractName> = contract; ... }
+  */
+  forModule =
+    moduleConfig:
+    let
+      contracts = lib.contracts // (moduleConfig.contractDefinitions or { });
+    in
+    lib.mapAttrs (
+      name: contract:
+      contract
+      // {
+        mkProviderType = moduleConfig.contracts.${name}.mkProviderType or contract._mkProviderType;
+        mkContract =
+          moduleConfig.contracts.${name}.mkContract or (lib.contract._mkContractAt {
+            inherit contract;
+            contractName = name;
+            results = throw "contracts.${name}: `results` is not available, because the contracts module is not imported.";
+          });
+      }
+    ) contracts;
+
   /**
     Internal. Make the consumer type of `config.contracts.<contract>.mkContract`.
 
diff --git a/lib/contracts/module.nix b/lib/contracts/module.nix
index 9ef0a97b79f7..9e76bddf18df 100644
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
@@ -419,10 +418,9 @@ in
                       Used in the consumer like:
 
                       ```nix
-                      { lib, ... }:
+                      { lib, config, ... }:
                       let
-                        inherit (lib.contracts) ${contractName};
-                        inherit (config.contracts.${contractName}.results."<consumer>") <instance>;
+                        inherit (lib.contract.forModule config) ${contractName};
                       in
                       {
                         options = {
@@ -437,11 +435,11 @@ in
                               services."<provider>".${contractName}."<consumer>"."<instance>"."<attr>" = ...;
                               ```
                             ${"'"}';
-                            default.result = <instance>;
-                            defaultText = lib.literalExpression ${"'"}'
-                              { result = config.contracts.${contractName}.results."<consumer>"."<instance>"; }
-                            ${"'"}';
-                            type = ${contractName}.mkContract {
+                            default = { };
+                            # The default of each `result` field comes from
+                            # `config.contracts.${contractName}.results."<consumer>"."<instance>"`.
+                            # The user can define a part of the option, and this default stays.
+                            type = ${contractName}.mkContract [ "<consumer>" "<instance>" ] {
                               request = {
                                 # "<attr>".default = ...;
                               };
@@ -554,8 +552,7 @@ in
                       ```nix
                       { lib, config, ... }:
                       let
-                        inherit (lib.contracts) ${contractName};
-                        inherit (config.contracts.${contractName}.results."<consumer>") <option>;
+                        inherit (lib.contract.forModule config) ${contractName};
                       in
                       {
                         options.services."<consumer>"."<option>" = lib.mkOption {
@@ -569,11 +566,11 @@ in
                             services."<provider>".${contractName}."<consumer>"."<option>"."<attr>" = ...;
                             ```
                           ${"'"}';
-                          default.result = <option>;
-                          defaultText = lib.literalExpression ${"'"}'
-                            { result = config.contracts.${contractName}.results."<consumer>"."<option>"; }
-                          ${"'"}';
-                          type = ${contractName}.mkContract {
+                          default = { };
+                          # The default of each `result` field comes from
+                          # `config.contracts.${contractName}.results."<consumer>"."<option>"`.
+                          # The user can define a part of the option, and this default stays.
+                          type = ${contractName}.mkContract [ "<consumer>" "<option>" ] {
                             request = {
                               # "<attr>".default = ...;
                             };
diff --git a/lib/tests/modules/contracts-submodule-request.nix b/lib/tests/modules/contracts-submodule-request.nix
index ce60cd040a7f..78d071888534 100644
--- a/lib/tests/modules/contracts-submodule-request.nix
+++ b/lib/tests/modules/contracts-submodule-request.nix
@@ -47,8 +47,7 @@ let
     };
   };
 
-  evaluated = lib.evalOption (mkOption { type = lib.contract.definitionType; }) connectionContractDef;
-  inherit (evaluated) _mkProviderType;
+  inherit (lib.contract.forModule config) connection;
 in
 {
   imports = [ lib.contract.module ];
@@ -59,8 +58,8 @@ in
   };
 
   options.services.urlbuilder.connection = mkOption {
-    default = config.contracts.connection.requests;
-    type = _mkProviderType {
+    default = config.contracts.connection.providerRequests.urlbuilder;
+    type = connection.mkProviderType {
       fulfill =
         { name, connection }:
         {
