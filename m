From: "sohalt" <sohalt@sohalt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] test restart
Date: Tue, 30 Jan 2024 15:20:59 +0000
Message-ID: <285017.patch.5d68b82ba29e@nixpkgs.nixlore.dev>
In-Reply-To: <285017@nixpkgs.nixlore.dev>
References: <285017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285017/commits/5d68b82ba29e6b1f84ed00fc28f429bc1b6652c3
X-GitHub-Login: Sohalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/keepalived.nix | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/keepalived.nix b/nixos/tests/keepalived.nix
index e314e6450095..141fd06e3a39 100644
--- a/nixos/tests/keepalived.nix
+++ b/nixos/tests/keepalived.nix
@@ -14,8 +14,14 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
         virtualRouterId = 1;
       };
       environment.systemPackages = [ pkgs.tcpdump ];
-      specialisation.config-reload.configuration = {
-        services.keepalived.vrrpInstances.test.virtualIps = [{ addr = "192.168.1.201"; }];
+      specialisation = {
+        config-reload.configuration = {
+          services.keepalived.vrrpInstances.test.virtualIps = [{ addr = "192.168.1.201"; }];
+        };
+          config-restart.configuration = {
+          services.keepalived.snmp.enable = true;
+          services.keepalived.vrrpInstances.test.virtualIps = [{ addr = "192.168.1.202"; }];
+        };
       };
     };
     node2 = { pkgs, ... }: {
@@ -35,6 +41,7 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
   testScript = { nodes, ... }:
     let
       reloadSystem = "${nodes.node1.system.build.toplevel}/specialisation/config-reload";
+      restartSystem = "${nodes.node1.system.build.toplevel}/specialisation/config-restart";
     in
     ''
     # wait for boot time delay to pass
@@ -59,5 +66,13 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
       node1.wait_until_succeeds("ip addr show dev eth1 | grep -q 192.168.1.201")
       node1.fail("journalctl -u keepalived | grep -q Stopped")
       node1.succeed("journalctl -u keepalived | grep -q Reloaded")
+
+    with subtest("restart config"):
+      node1.fail("ip addr show dev eth1 | grep -q 192.168.1.202")
+      node1.succeed("${restartSystem}/bin/switch-to-configuration test >&2")
+      node1.wait_until_succeeds("ip addr show dev eth1 | grep -q 192.168.1.202")
+      node1.succeed("[ $(journalctl -b -u keepalived | grep -c Reloaded) == 1 ]")
+      node1.succeed("[ $(journalctl -b -u keepalived | grep -c Stopped) == 1 ]")
+      node1.succeed("[ $(journalctl -b -u keepalived | grep -c Started) == 2 ]")
   '';
 })
