From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/22] lib/contracts: add `forModule` helper
Date: Fri, 03 Apr 2026 16:53:36 +0000
Message-ID: <506343.patch.e1796cff7509@nixpkgs.nixlore.dev>
In-Reply-To: <506343@nixpkgs.nixlore.dev>
References: <506343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506343/commits/e1796cff75091475f63b19c0de6bae2ceebcdff9
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`lib.contract.forModule config` rebinds every contract's
`mkProviderType` against the module's `config`, returning an attrset
shaped like `lib.contracts` and extended with any inline
contracts on `config.contractDefinitions`. For each contract, it
prefers the bridge (`config.contracts.<name>.mkProviderType`) when
available and falls back to the raw lib function -- so modules built
inside the NixOS-manual sandbox (where `contracts` is absent) still
get a valid `mkProviderType`.

Switches the submodule-request test to consume `mkProviderType`
through `forModule`.

Assisted-by: Claude:claude-opus-4-7[1m]
---
 lib/contracts/helpers.nix                     | 42 +++++++++++++++++++
 .../modules/contracts-submodule-request.nix   |  7 ++--
 2 files changed, 45 insertions(+), 4 deletions(-)

diff --git a/lib/contracts/helpers.nix b/lib/contracts/helpers.nix
index 67550e01332e..6e7d68fee63f 100644
--- a/lib/contracts/helpers.nix
+++ b/lib/contracts/helpers.nix
@@ -18,4 +18,46 @@
     ```
   */
   isInstance = v: lib.isAttrs v && v ? result;
+
+  /**
+    Rebind every contract's `mkProviderType` against a NixOS module's `config`,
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
+    Use this in provider modules to bind one or more contracts at once,
+    including contracts defined inline on `config.contractDefinitions`:
+
+    ```nix
+    inherit (lib.contract.forModule config) fileSecrets databaseConnection;
+    # then: type = fileSecrets.mkProviderType { ... };
+    #       type = databaseConnection.mkProviderType { ... };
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
+      }
+    ) contracts;
 }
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
