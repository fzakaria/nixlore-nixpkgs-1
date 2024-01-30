From: "sohalt" <sohalt@sohalt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] nixos/keepalived: test reload
Date: Tue, 30 Jan 2024 15:20:56 +0000
Message-ID: <285017.patch.1716f52ed708@nixpkgs.nixlore.dev>
In-Reply-To: <285017@nixpkgs.nixlore.dev>
References: <285017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285017/commits/1716f52ed70860e42bd57f9cd53b7b0b7764b37e
X-GitHub-Login: Sohalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/keepalived.nix | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/keepalived.nix b/nixos/tests/keepalived.nix
index 36751038d1c5..21882a417f82 100644
--- a/nixos/tests/keepalived.nix
+++ b/nixos/tests/keepalived.nix
@@ -14,6 +14,9 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
         virtualRouterId = 1;
       };
       environment.systemPackages = [ pkgs.tcpdump ];
+      specialisation.config-reload.configuration = {
+        services.keepalived.vrrpInstances.test.virtualIps = [{ addr = "192.168.1.201"; }];
+      };
     };
     node2 = { pkgs, ... }: {
       networking.firewall.extraCommands = "iptables -A INPUT -p vrrp -j ACCEPT";
@@ -29,7 +32,11 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
     };
   };
 
-  testScript = ''
+  testScript = { nodes, ... }:
+    let
+      reloadSystem = "${nodes.node1.system.build.toplevel}/specialisation/config-reload";
+    in
+    ''
     # wait for boot time delay to pass
     for node in [node1, node2]:
         node.wait_until_succeeds(
@@ -45,5 +52,12 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
       node1.wait_until_succeeds("ip addr show dev eth1 | grep -q 192.168.1.200")
       node2.unblock()
       node1.wait_until_fails("ip addr show dev eth1 | grep -q 192.168.1.200")
+
+    with subtest("reload config"):
+      node1.fail("ip addr show dev eth1 | grep -q 192.168.1.201")
+      node1.succeed("${reloadSystem}/bin/switch-to-configuration test >&2")
+      node1.fail("journalctl -u keepalived | grep -q -i stopped")
+      node1.succeed("journalctl -u keepalived | grep -q -i reloaded")
+      node1.wait_until_succeeds("ip addr show dev eth1 | grep -q 192.168.1.201")
   '';
 })
