From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/26] nixosTests.allTerminfo: migrate to runTest
Date: Thu, 13 Mar 2025 22:58:55 +0000
Message-ID: <389675.patch.7f5db3161374@nixpkgs.nixlore.dev>
In-Reply-To: <389675@nixpkgs.nixlore.dev>
References: <389675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389675/commits/7f5db316137442f3b49d84503a374d9e522dcaca
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part Of #386873
---
 nixos/tests/all-terminfo.nix | 88 ++++++++++++++++++------------------
 nixos/tests/all-tests.nix    |  2 +-
 2 files changed, 44 insertions(+), 46 deletions(-)

diff --git a/nixos/tests/all-terminfo.nix b/nixos/tests/all-terminfo.nix
index 9eddb6be94f6..4b547ee47d2c 100644
--- a/nixos/tests/all-terminfo.nix
+++ b/nixos/tests/all-terminfo.nix
@@ -1,48 +1,46 @@
-import ./make-test-python.nix (
-  { pkgs, ... }:
-  rec {
-    name = "all-terminfo";
-    meta = with pkgs.lib.maintainers; {
-      maintainers = [ jkarlson ];
-    };
+{ pkgs, ... }:
+{
+  name = "all-terminfo";
+  meta = with pkgs.lib.maintainers; {
+    maintainers = [ jkarlson ];
+  };
 
-    nodes.machine =
-      {
-        pkgs,
-        config,
-        lib,
-        ...
-      }:
-      let
-        infoFilter =
-          name: drv:
-          let
-            o = builtins.tryEval drv;
-          in
-          o.success
-          && lib.isDerivation o.value
-          && o.value ? outputs
-          && builtins.elem "terminfo" o.value.outputs
-          && !o.value.meta.broken;
-        terminfos = lib.filterAttrs infoFilter pkgs;
-        excludedTerminfos = lib.filterAttrs (
-          _: drv: !(builtins.elem drv.terminfo config.environment.systemPackages)
-        ) terminfos;
-        includedOuts = lib.filterAttrs (
-          _: drv: builtins.elem drv.out config.environment.systemPackages
-        ) terminfos;
-      in
-      {
-        environment = {
-          enableAllTerminfo = true;
-          etc."terminfo-missing".text = builtins.concatStringsSep "\n" (builtins.attrNames excludedTerminfos);
-          etc."terminfo-extra-outs".text = builtins.concatStringsSep "\n" (builtins.attrNames includedOuts);
-        };
+  nodes.machine =
+    {
+      pkgs,
+      config,
+      lib,
+      ...
+    }:
+    let
+      infoFilter =
+        name: drv:
+        let
+          o = builtins.tryEval drv;
+        in
+        o.success
+        && lib.isDerivation o.value
+        && o.value ? outputs
+        && builtins.elem "terminfo" o.value.outputs
+        && !o.value.meta.broken;
+      terminfos = lib.filterAttrs infoFilter pkgs;
+      excludedTerminfos = lib.filterAttrs (
+        _: drv: !(builtins.elem drv.terminfo config.environment.systemPackages)
+      ) terminfos;
+      includedOuts = lib.filterAttrs (
+        _: drv: builtins.elem drv.out config.environment.systemPackages
+      ) terminfos;
+    in
+    {
+      environment = {
+        enableAllTerminfo = true;
+        etc."terminfo-missing".text = builtins.concatStringsSep "\n" (builtins.attrNames excludedTerminfos);
+        etc."terminfo-extra-outs".text = builtins.concatStringsSep "\n" (builtins.attrNames includedOuts);
       };
+    };
 
-    testScript = ''
-      machine.fail("grep . /etc/terminfo-missing >&2")
-      machine.fail("grep . /etc/terminfo-extra-outs >&2")
-    '';
-  }
-)
+  testScript = ''
+    machine.fail("grep . /etc/terminfo-missing >&2")
+    machine.fail("grep . /etc/terminfo-extra-outs >&2")
+  '';
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 9ca3d166eb36..11502e8163ac 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -160,7 +160,7 @@ in {
   akkoma-confined = handleTestOn [ "x86_64-linux" "aarch64-linux" ] ./akkoma.nix { confined = true; };
   alice-lg = runTest ./alice-lg.nix;
   alloy = runTest ./alloy.nix;
-  allTerminfo = handleTest ./all-terminfo.nix {};
+  allTerminfo = runTest ./all-terminfo.nix;
   alps = handleTest ./alps.nix {};
   amazon-cloudwatch-agent = handleTest ./amazon-cloudwatch-agent.nix {};
   amazon-init-shell = handleTest ./amazon-init-shell.nix {};
