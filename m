From: "ibizaman" <ibizaman@tiserbox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/20] hardcoded-secret: init with contract for secrets
Date: Fri, 03 Apr 2026 16:53:28 +0000
Message-ID: <506343.patch.6639af3fc115@nixpkgs.nixlore.dev>
In-Reply-To: <506343@nixpkgs.nixlore.dev>
References: <506343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506343/commits/6639af3fc115a838b0c344fef7bb8df9df8e50a8
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260403165328.7c7S-6-5mM8XBtFEulXi6F4rcdGwE47PNWtiYGjUZHw@z>

This initial change demonstrates the concept of a contract:
an expectation as verified by a test (here: `fileSecrets` test),
that may be fulfilled by a provider (in our example here: `hardcoded-secret`).

This simple example demonstrates that at their core, contracts do not
technically require any machinery: without the test,
our `hardcoded-secret` 'contract provider' module would still just work:

This just uses existing NixOS machinery of options, types
(with those of the abstract expectation in this change still left implicit:
the interface used by the test to verify expected behavior), and tests.

What this achieves is also just things the module system does:
given the options, one may put info in, which may generate
configuration, as well as lead to calculated options yielding
information one may take back out again.
---
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/testing/hardcoded-secret.nix    | 127 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   3 +
 nixos/tests/contracts/default.nix             |   4 +
 .../filesecrets/hardcoded-secret.nix          |  29 ++++
 nixos/tests/contracts/filesecrets/test.nix    |  89 ++++++++++++
 6 files changed, 253 insertions(+)
 create mode 100644 nixos/modules/testing/hardcoded-secret.nix
 create mode 100644 nixos/tests/contracts/default.nix
 create mode 100644 nixos/tests/contracts/filesecrets/hardcoded-secret.nix
 create mode 100644 nixos/tests/contracts/filesecrets/test.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index a9dcefebf99f..4802fe4cbf3a 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -2013,6 +2013,7 @@
   ./tasks/stratis.nix
   ./tasks/swraid.nix
   ./tasks/trackpoint.nix
+  ./testing/hardcoded-secret.nix
   ./testing/service-runner.nix
   ./virtualisation/amazon-options.nix
   ./virtualisation/appvm.nix
diff --git a/nixos/modules/testing/hardcoded-secret.nix b/nixos/modules/testing/hardcoded-secret.nix
new file mode 100644
index 000000000000..f553576868aa
--- /dev/null
+++ b/nixos/modules/testing/hardcoded-secret.nix
@@ -0,0 +1,127 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.testing.hardcoded-secret;
+
+  inherit (lib) mapAttrs' mkOption nameValuePair;
+  inherit (lib.types)
+    attrsOf
+    str
+    submodule
+    ;
+  inherit (pkgs) writeText;
+in
+{
+  options.testing.hardcoded-secret = mkOption {
+    default = { };
+    description = ''
+      Hardcoded file secrets. These should only be used in tests.
+
+      They aim to replace the usage of pkgs.writeText in NixOS VM tests
+      as those make the file world readable
+      while this module set runtime permissions on the file.
+      This makes the tests more accurate, ensuring the permissions
+      set by the contract consumer are correct.
+    '';
+    example = lib.literalExpression ''
+      {
+        mySecret = {
+          input = {
+            user = "me";
+            mode = "0400";
+          };
+          content = "My Secret";
+        };
+      }
+    '';
+    type = attrsOf (
+      submodule (
+        { name, ... }:
+        {
+          options = {
+            input = mkOption {
+              description = "Input of the contract for file secrets.";
+              type = lib.types.submodule {
+                options = {
+                  mode = mkOption {
+                    description = ''
+                      Mode the secret file must have.
+                    '';
+                    type = str;
+                    default = "0400";
+                  };
+
+                  owner = mkOption {
+                    description = ''
+                      Linux user that must own the secret file.
+                    '';
+                    type = str;
+                    default = "root";
+                  };
+
+                  group = mkOption {
+                    description = ''
+                      Linux group that must own the secret file.
+                    '';
+                    type = str;
+                    default = "root";
+                  };
+                };
+              };
+            };
+
+            output = mkOption {
+              description = "Output of the contract for file secrets.";
+              default = { };
+              type = lib.types.submodule {
+                options = {
+                  path = mkOption {
+                    type = str;
+                    description = ''
+                      Path to the file containing the secret generated out of band.
+
+                      This path will exist after deploying to a target host,
+                      it is not available through the nix store.
+                    '';
+                    default = "/run/hardcodedsecrets/${name}";
+                  };
+                };
+              };
+            };
+
+            content = mkOption {
+              type = str;
+              description = ''
+                Content of the secret as a string.
+
+                This will be stored in the nix store and should only be used for testing or maybe in dev.
+              '';
+            };
+          };
+        }
+      )
+    );
+  };
+
+  config = {
+    system.activationScripts = mapAttrs' (
+      n: cfg':
+      let
+        source = writeText "hardcodedsecret_${n}_content" cfg'.content;
+
+        inherit (cfg') input output;
+      in
+      nameValuePair "hardcodedsecret_${n}" ''
+        mkdir -p "$(dirname "${output.path}")"
+        touch "${output.path}"
+        chmod ${input.mode} "${output.path}"
+        chown ${input.owner}:${input.group} "${output.path}"
+        cp ${source} "${output.path}"
+      ''
+    ) cfg;
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 378db6403e12..b302a306e6ac 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -416,6 +416,9 @@ in
   containers-restart_networking = runTest ./containers-restart_networking.nix;
   containers-tmpfs = runTest ./containers-tmpfs.nix;
   containers-unified-hierarchy = runTest ./containers-unified-hierarchy.nix;
+  contracts = import ./contracts {
+    inherit runTest;
+  };
   convos = runTest ./convos.nix;
   coredns = runTest ./coredns.nix;
   corerad = runTest ./corerad.nix;
diff --git a/nixos/tests/contracts/default.nix b/nixos/tests/contracts/default.nix
new file mode 100644
index 000000000000..548829012fc8
--- /dev/null
+++ b/nixos/tests/contracts/default.nix
@@ -0,0 +1,4 @@
+{ runTest }:
+{
+  filesecrets-hardcoded-secret = runTest ./filesecrets/hardcoded-secret.nix;
+}
diff --git a/nixos/tests/contracts/filesecrets/hardcoded-secret.nix b/nixos/tests/contracts/filesecrets/hardcoded-secret.nix
new file mode 100644
index 000000000000..e90cadb767bd
--- /dev/null
+++ b/nixos/tests/contracts/filesecrets/hardcoded-secret.nix
@@ -0,0 +1,29 @@
+args@{
+  lib,
+  config,
+  pkgs,
+  ...
+}:
+let
+  test = import ./test.nix args;
+in
+test {
+  name = "contracts-secrets-hardcoded-secret";
+  providerRoot = [
+    "testing"
+    "hardcoded-secret"
+    "mysecret"
+  ];
+  extraModules = [
+    ../../../modules/testing/hardcoded-secret.nix
+    (
+      { config, ... }:
+      {
+        testing.hardcoded-secret.mysecret.content = config.test.content;
+      }
+    )
+  ];
+}
+// {
+  meta.maintainers = [ lib.maintainers.ibizaman ];
+}
diff --git a/nixos/tests/contracts/filesecrets/test.nix b/nixos/tests/contracts/filesecrets/test.nix
new file mode 100644
index 000000000000..00d2bdf251df
--- /dev/null
+++ b/nixos/tests/contracts/filesecrets/test.nix
@@ -0,0 +1,89 @@
+{
+  lib,
+  config,
+  pkgs,
+  ...
+}:
+let
+  inherit (lib) getAttrFromPath setAttrByPath;
+  inherit (lib) mkOption types;
+in
+{
+  name,
+  providerRoot,
+  extraModules ? [ ],
+}:
+{
+  name = "contracts_filesecrets_${name}";
+
+  nodes.machine =
+    { config, ... }:
+    {
+      imports = extraModules;
+
+      options.test = {
+        owner = mkOption {
+          type = types.str;
+          default = "root";
+        };
+
+        group = mkOption {
+          type = types.str;
+          default = "root";
+        };
+
+        mode = mkOption {
+          type = types.str;
+          default = "0400";
+        };
+
+        content = mkOption {
+          type = types.str;
+          default = "a super secret secret!";
+        };
+      };
+
+      config = lib.mkMerge [
+        (setAttrByPath providerRoot {
+          input = {
+            inherit (config.test) owner group mode;
+          };
+        })
+        (lib.mkIf (config.test.owner != "root") {
+          users.users.${config.test.owner}.isNormalUser = true;
+        })
+        (lib.mkIf (config.test.group != "root") {
+          users.groups.${config.test.group} = { };
+        })
+      ];
+    };
+
+  testScript =
+    { nodes, ... }:
+    let
+      cfg = nodes.machine;
+      inherit (getAttrFromPath providerRoot nodes.machine) output;
+    in
+    ''
+      owner = machine.succeed("stat -c '%U' ${output.path}").strip()
+      print(f"Got owner {owner}")
+      if owner != "${cfg.test.owner}":
+          raise Exception(f"Owner should be '${cfg.test.owner}' but got '{owner}'")
+
+      group = machine.succeed("stat -c '%G' ${output.path}").strip()
+      print(f"Got group {group}")
+      if group != "${cfg.test.group}":
+          raise Exception(f"Group should be '${cfg.test.group}' but got '{group}'")
+
+      mode = str(int(machine.succeed("stat -c '%a' ${output.path}").strip()))
+      print(f"Got mode {mode}")
+      wantedMode = str(int("${cfg.test.mode}"))
+      if mode != wantedMode:
+          raise Exception(f"Mode should be '{wantedMode}' but got '{mode}'")
+
+      content = machine.succeed("cat ${output.path}").strip()
+      print(f"Got content {content}")
+      if content != "${cfg.test.content}":
+          raise Exception(f"Content should be '${cfg.test.content}' but got '{content}'")
+    '';
+}
