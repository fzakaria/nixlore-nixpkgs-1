From: "cinereal" <kiara.grouwstra@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/19] lib/contracts: factor `mkBehaviorTest` helper
Date: Fri, 03 Apr 2026 16:53:41 +0000
Message-ID: <506343.patch.635aac53e666@nixpkgs.nixlore.dev>
In-Reply-To: <506343@nixpkgs.nixlore.dev>
References: <506343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506343/commits/635aac53e666960161038de8afb2410a3821b462
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Extract the contract-name prefix, want-path wiring, and result
extraction from `behaviorTest` into a reusable `lib.contract.mkBehaviorTest`
helper parameterized by `contractName`, `testName`, and `wantPath`.

Refactor the file-secrets `behaviorTest` to call the helper, leaving
only per-contract pieces (test options, request shape, nodeModule,
testScript body) inline.

Assisted-by: Claude:claude-opus-4-7[1m]
---
 lib/contracts/definitions/file-secrets.nix | 31 +++--------
 lib/contracts/helpers.nix                  | 63 ++++++++++++++++++++++
 2 files changed, 70 insertions(+), 24 deletions(-)

diff --git a/lib/contracts/definitions/file-secrets.nix b/lib/contracts/definitions/file-secrets.nix
index 33a50cc8860a..d3898b0d0c61 100644
--- a/lib/contracts/definitions/file-secrets.nix
+++ b/lib/contracts/definitions/file-secrets.nix
@@ -59,13 +59,13 @@ in
       wantPath,
       extraModules ? [ ],
     }:
-    {
-      name = "contracts_filesecrets_${name}";
-      nodes.machine =
+    lib.contract.mkBehaviorTest {
+      contractName = "fileSecrets";
+      testName = name;
+      inherit wantPath extraModules;
+      nodeModule =
         { config, ... }:
         {
-          imports = extraModules;
-
           options.test = {
             owner = mkOption {
               type = str;
@@ -89,15 +89,6 @@ in
           };
 
           config = lib.mkMerge [
-            (lib.setAttrByPath (
-              [
-                "contracts"
-                "fileSecrets"
-                "want"
-              ]
-              ++ wantPath
-              ++ [ "request" ]
-            ) { inherit (config.test) owner group mode; })
             (lib.mkIf (config.test.owner != "root") {
               users.users.${config.test.owner}.isNormalUser = true;
             })
@@ -106,19 +97,11 @@ in
             })
           ];
         };
-
+      requestOf = config: { inherit (config.test) owner group mode; };
       testScript =
-        { nodes, ... }:
+        { result, nodes }:
         let
           cfg = nodes.machine;
-          result = lib.getAttrFromPath (
-            [
-              "contracts"
-              "fileSecrets"
-              "results"
-            ]
-            ++ wantPath
-          ) nodes.machine;
         in
         ''
           owner = machine.succeed("stat -c '%U' ${result.path}").strip()
diff --git a/lib/contracts/helpers.nix b/lib/contracts/helpers.nix
index 7066d6a9a4c2..91d5fd10dfbb 100644
--- a/lib/contracts/helpers.nix
+++ b/lib/contracts/helpers.nix
@@ -119,4 +119,67 @@
           ) contract.interface.result;
       }
     );
+
+  /**
+    Generic skeleton for a contract `behaviorTest`.
+
+    Abstracts the contract-name prefix, want-path wiring, and result extraction,
+    leaving only per-contract pieces (test options, request shape, nodeConfig,
+    testScript body) to the caller.
+
+    lib.contract.mkBehaviorTest :: { contractName, testName, wantPath, ... } -> NixOSTest
+
+    # Arguments
+
+    - `contractName`: attrset key under `config.contracts` (e.g. `"fileSecrets"`)
+    - `testName`: test-name suffix; produces `contracts_<contractName>_<testName>`
+    - `wantPath`: attr-path list into `contracts.<contractName>.want`
+    - `extraModules`: extra NixOS modules for the test machine (optional, default `[]`)
+    - `nodeModule`: NixOS module that defines per-contract `options` and their config
+      (e.g. `options.test.*`, user/group autocreation)
+    - `requestOf`: `config -> request` - derive the contract request attrset from
+      the evaluated node config
+    - `testScript`: `{ result, nodes } -> string` - return the Python test script;
+      `result` is the already-resolved result attrset for `wantPath`
+  */
+  mkBehaviorTest =
+    {
+      contractName,
+      testName,
+      wantPath,
+      extraModules ? [ ],
+      nodeModule,
+      requestOf,
+      testScript,
+    }:
+    {
+      name = "contracts_${contractName}_${testName}";
+      nodes.machine =
+        { config, ... }:
+        {
+          imports = extraModules ++ [ nodeModule ];
+          config = lib.setAttrByPath (
+            [
+              "contracts"
+              contractName
+              "want"
+            ]
+            ++ wantPath
+            ++ [ "request" ]
+          ) (requestOf config);
+        };
+      testScript =
+        { nodes, ... }:
+        testScript {
+          result = lib.getAttrFromPath (
+            [
+              "contracts"
+              contractName
+              "results"
+            ]
+            ++ wantPath
+          ) nodes.machine;
+          inherit nodes;
+        };
+    };
 }
