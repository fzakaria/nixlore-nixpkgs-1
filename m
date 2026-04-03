From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/19] nixos/modules/testing/hardcoded-secret: switch to contracts
Date: Fri, 03 Apr 2026 16:53:42 +0000
Message-ID: <506343.patch.41f02356a2b6@nixpkgs.nixlore.dev>
In-Reply-To: <506343@nixpkgs.nixlore.dev>
References: <506343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506343/commits/41f02356a2b6cbf97e5e374f71a9d966b30bdb36
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rewrites `testing.hardcoded-secret` onto `mkProviderType` so it is a
proper `fileSecrets` provider rather than a bespoke implementation.
Adds `nixos/tests/contracts/arithmetic-contract.nix` — a reusable
module that registers the `arithmetic` contract type for NixOS tests.

Uses a per-secret systemd oneshot service rather than an activation
script: activation scripts cannot reliably order against
`systemd-sysusers.service` (both land in `sysinit.target` without an
explicit dependency edge), so `chown` in an activation script silently
fails when the target user is created by sysusers.
- `after = ["systemd-sysusers.service" "nixos-activation.service"]`
  ensures both user creation paths have completed before the file is
  written.
- `before = ["multi-user.target"]` ensures the secret is in place
  before any normal service starts.
- `requires/after` injected into the consumer service provide an
  explicit dependency edge for services that start before
  `multi-user.target` is fully reached.

Assisted-by: Claude:claude-sonnet-4-6
---
 nixos/modules/testing/hardcoded-secret.nix    | 174 +++++++++---------
 nixos/tests/contracts/arithmetic-contract.nix |  25 +++
 .../filesecrets/hardcoded-secret.nix          |  26 +--
 3 files changed, 125 insertions(+), 100 deletions(-)
 create mode 100644 nixos/tests/contracts/arithmetic-contract.nix

diff --git a/nixos/modules/testing/hardcoded-secret.nix b/nixos/modules/testing/hardcoded-secret.nix
index f553576868aa..e6156a6b639b 100644
--- a/nixos/modules/testing/hardcoded-secret.nix
+++ b/nixos/modules/testing/hardcoded-secret.nix
@@ -1,23 +1,27 @@
 {
   config,
   lib,
+  options,
   pkgs,
   ...
 }:
 let
   cfg = config.testing.hardcoded-secret;
 
-  inherit (lib) mapAttrs' mkOption nameValuePair;
+  inherit (lib)
+    mkOption
+    ;
   inherit (lib.types)
-    attrsOf
     str
     submodule
     ;
   inherit (pkgs) writeText;
+  contract = "fileSecrets";
+  providerName = "hardcoded-secret";
+  inherit (lib.contract.forModule config) fileSecrets;
 in
 {
   options.testing.hardcoded-secret = mkOption {
-    default = { };
     description = ''
       Hardcoded file secrets. These should only be used in tests.
 
@@ -27,73 +31,36 @@ in
       This makes the tests more accurate, ensuring the permissions
       set by the contract consumer are correct.
     '';
-    example = lib.literalExpression ''
-      {
-        mySecret = {
-          input = {
-            user = "me";
-            mode = "0400";
-          };
-          content = "My Secret";
+    type = submodule (hardcoded-secret: {
+      options = {
+        directory = mkOption {
+          description = "The directory to store the secrets at.";
+          type = str;
+          default = "/run/hardcodedsecrets";
         };
-      }
-    '';
-    type = attrsOf (
-      submodule (
-        { name, ... }:
-        {
-          options = {
-            input = mkOption {
-              description = "Input of the contract for file secrets.";
-              type = lib.types.submodule {
-                options = {
-                  mode = mkOption {
-                    description = ''
-                      Mode the secret file must have.
-                    '';
-                    type = str;
-                    default = "0400";
-                  };
-
-                  owner = mkOption {
-                    description = ''
-                      Linux user that must own the secret file.
-                    '';
-                    type = str;
-                    default = "root";
-                  };
-
-                  group = mkOption {
-                    description = ''
-                      Linux group that must own the secret file.
-                    '';
-                    type = str;
-                    default = "root";
-                  };
+        ${contract} = mkOption {
+          description = ''
+            Instances of the fileSecrets contract, including secret content and contract request/result.
+          '';
+          example = lib.literalExpression ''
+            {
+              my.secret = {
+                request = {
+                  owner = "me";
+                  mode = "0400";
                 };
+                content = "My Secret";
               };
+            }
+          '';
+          default = config.contracts.${contract}.providerRequests.${providerName};
+          defaultText = lib.literalExpression "config.contracts.${contract}.providerRequests.${providerName}";
+          type = fileSecrets.mkProviderType {
+            overrides.request = {
+              owner.default = "root";
+              group.default = "root";
             };
-
-            output = mkOption {
-              description = "Output of the contract for file secrets.";
-              default = { };
-              type = lib.types.submodule {
-                options = {
-                  path = mkOption {
-                    type = str;
-                    description = ''
-                      Path to the file containing the secret generated out of band.
-
-                      This path will exist after deploying to a target host,
-                      it is not available through the nix store.
-                    '';
-                    default = "/run/hardcodedsecrets/${name}";
-                  };
-                };
-              };
-            };
-
-            content = mkOption {
+            providerOptions.content = mkOption {
               type = str;
               description = ''
                 Content of the secret as a string.
@@ -101,27 +68,68 @@ in
                 This will be stored in the nix store and should only be used for testing or maybe in dev.
               '';
             };
+            fulfill' =
+              { name, ... }:
+              {
+                path = "${hardcoded-secret.config.directory}/${name}";
+              };
           };
-        }
-      )
-    );
+        };
+      };
+    });
   };
 
   config = {
-    system.activationScripts = mapAttrs' (
-      n: cfg':
-      let
-        source = writeText "hardcodedsecret_${n}_content" cfg'.content;
+    contracts.${contract}.providers.hardcoded-secret.module = options.testing.hardcoded-secret;
 
-        inherit (cfg') input output;
-      in
-      nameValuePair "hardcodedsecret_${n}" ''
-        mkdir -p "$(dirname "${output.path}")"
-        touch "${output.path}"
-        chmod ${input.mode} "${output.path}"
-        chown ${input.owner}:${input.group} "${output.path}"
-        cp ${source} "${output.path}"
-      ''
-    ) cfg;
+    systemd.services = lib.mkMerge [
+      # Oneshot services that materialize each secret after users and sysusers are ready.
+      (lib.concatMapNestedAttrs'
+        (options.testing.hardcoded-secret.type.getSubOptions [ ]).${contract}.type
+        (
+          path: cfg':
+          let
+            name = lib.concatStringsSep "_" path;
+            source = writeText "hardcodedsecret_${name}_content" cfg'.content;
+            inherit (cfg') request result;
+          in
+          {
+            "hardcoded-secret-${name}" = {
+              description = "Materialize hardcoded test secret ${name}";
+              wantedBy = [ "multi-user.target" ];
+              before = [ "multi-user.target" ];
+              after = [
+                "systemd-sysusers.service"
+                "nixos-activation.service"
+              ];
+              serviceConfig = {
+                Type = "oneshot";
+                RemainAfterExit = true;
+              };
+              script = ''
+                install -D -m ${request.mode} -o ${request.owner} -g ${request.group} \
+                  ${source} "${result.path}"
+              '';
+            };
+          }
+        )
+        cfg.${contract}
+      )
+
+      # Make each top-level consumer service wait for all its secret services.
+      # Assumes secrets are keyed as `<appName>.<secretName>` matching `<appName>.service`.
+      (lib.mapAttrs (
+        appName: appSecrets:
+        let
+          secretSvcs = lib.mapAttrsToList (
+            secretName: _: "hardcoded-secret-${appName}_${secretName}.service"
+          ) appSecrets;
+        in
+        {
+          after = secretSvcs;
+          requires = secretSvcs;
+        }
+      ) cfg.${contract})
+    ];
   };
 }
diff --git a/nixos/tests/contracts/arithmetic-contract.nix b/nixos/tests/contracts/arithmetic-contract.nix
new file mode 100644
index 000000000000..36ee8ddcf503
--- /dev/null
+++ b/nixos/tests/contracts/arithmetic-contract.nix
@@ -0,0 +1,25 @@
+# Defines the `arithmetic` contract type for use in contract tests.
+# This module can be imported in both NixOS tests and bare lib.evalModules tests
+# (the latter must also import `nixos/modules/contracts/default.nix` separately).
+{ lib, ... }:
+let
+  inherit (lib) mkOption types;
+in
+{
+  config.contractDefinitions.arithmetic = {
+    meta = {
+      description = "A contract for arithmetic operations, used for testing.";
+      maintainers = [ ];
+    };
+    interface = {
+      request.value = mkOption {
+        description = "Input value.";
+        type = types.int;
+      };
+      result.value = mkOption {
+        description = "Output value.";
+        type = types.int;
+      };
+    };
+  };
+}
diff --git a/nixos/tests/contracts/filesecrets/hardcoded-secret.nix b/nixos/tests/contracts/filesecrets/hardcoded-secret.nix
index e90cadb767bd..bef88255f758 100644
--- a/nixos/tests/contracts/filesecrets/hardcoded-secret.nix
+++ b/nixos/tests/contracts/filesecrets/hardcoded-secret.nix
@@ -1,29 +1,21 @@
-args@{
+{
   lib,
-  config,
-  pkgs,
   ...
 }:
-let
-  test = import ./test.nix args;
-in
-test {
-  name = "contracts-secrets-hardcoded-secret";
-  providerRoot = [
-    "testing"
-    "hardcoded-secret"
-    "mysecret"
-  ];
+{
+  meta.maintainers = [ lib.maintainers.ibizaman ];
+}
+// lib.contracts.fileSecrets.behaviorTest {
+  name = "hardcoded-secret";
+  wantPath = [ "mysecret" ];
   extraModules = [
     ../../../modules/testing/hardcoded-secret.nix
     (
       { config, ... }:
       {
-        testing.hardcoded-secret.mysecret.content = config.test.content;
+        contracts.fileSecrets.defaultProvider = config.contracts.fileSecrets.providers.hardcoded-secret;
+        testing.hardcoded-secret.fileSecrets."mysecret".content = config.test.content;
       }
     )
   ];
 }
-// {
-  meta.maintainers = [ lib.maintainers.ibizaman ];
-}
