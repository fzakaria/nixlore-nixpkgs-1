From: "Markus Theil" <theil.markus@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] frr: add is-is test
Date: Sat, 13 Jan 2024 15:36:05 +0000
Message-ID: <280758.patch.23dec81948a2@nixpkgs.nixlore.dev>
In-Reply-To: <280758@nixpkgs.nixlore.dev>
References: <280758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280758/commits/23dec81948a2c1a62b1ae277aa1d51b2b4e4d280
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Markus Theil <theil.markus@gmail.com>
---
 nixos/tests/all-tests.nix |   1 +
 nixos/tests/frr/isis.nix  | 121 ++++++++++++++++++++++++++++++++++++++
 2 files changed, 122 insertions(+)
 create mode 100644 nixos/tests/frr/isis.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 00b81a739cd1..7b938996228b 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -329,6 +329,7 @@ in {
   frp = handleTest ./frp.nix {};
   frr-bfd = handleTest ./frr/bfd.nix {};
   frr-bgp = handleTest ./frr/bgp.nix {};
+  frr-isis = handleTest ./frr/isis.nix {};
   frr-ospf = handleTest ./frr/ospf.nix {};
   fsck = handleTest ./fsck.nix {};
   fsck-systemd-stage-1 = handleTest ./fsck.nix { systemdStage1 = true; };
diff --git a/nixos/tests/frr/isis.nix b/nixos/tests/frr/isis.nix
new file mode 100644
index 000000000000..1a1e054a7856
--- /dev/null
+++ b/nixos/tests/frr/isis.nix
@@ -0,0 +1,121 @@
+# This test runs FRR and checks if IS-IS routing works.
+#
+# Network topology:
+#   [ client ]--net1--[ router1 ]--net2--[ router2 ]--net3--[ server ]
+#
+
+import ../make-test-python.nix ({ pkgs, ... }:
+let
+
+  ifAddr = node: iface: (pkgs.lib.head node.networking.interfaces.${iface}.ipv4.addresses).address;
+
+  isisConf1 = ''
+    interface eth1
+      ip router isis SR
+      ipv6 router isis SR
+    !
+    interface eth2
+      ip router isis SR
+      ipv6 router isis SR
+    !
+    router isis SR
+      net 49.0001.1111.1111.1111.00
+  '';
+
+  isisConf2 = ''
+    interface eth1
+      ip router isis SR
+      ipv6 router isis SR
+    !
+    interface eth2
+      ip router isis SR
+      ipv6 router isis SR
+    !
+    router isis SR
+      net 49.0001.2222.2222.2222.00
+  '';
+
+in
+{
+  name = "frr-isis";
+
+  meta = with pkgs.lib.maintainers; {
+    maintainers = [ thillux ];
+  };
+
+  nodes = {
+
+    client =
+      { nodes, ... }:
+      {
+        virtualisation.vlans = [ 1 ];
+        networking.defaultGateway = ifAddr nodes.router1 "eth1";
+      };
+
+    router1 =
+      { ... }:
+      {
+        virtualisation.vlans = [ 1 2 ];
+        boot.kernel.sysctl."net.ipv4.ip_forward" = "1";
+        boot.kernel.sysctl."net.ipv6.conf.all.forwarding" = "1";
+        networking.firewall.enable = false;
+        services.frr.isis = {
+          enable = true;
+          config = isisConf1;
+        };
+
+        specialisation.isis.configuration = {
+          services.frr.isis.config = isisConf2;
+        };
+
+        environment.systemPackages = [
+            pkgs.tcpdump
+        ];
+      };
+
+    router2 =
+      { ... }:
+      {
+        virtualisation.vlans = [ 3 2 ];
+        boot.kernel.sysctl."net.ipv4.ip_forward" = "1";
+        boot.kernel.sysctl."net.ipv6.conf.all.forwarding" = "1";
+        networking.firewall.enable = false;
+        services.frr.isis = {
+          enable = true;
+          config = isisConf2;
+        };
+        environment.systemPackages = [
+            pkgs.tcpdump
+        ];
+      };
+
+    server =
+      { nodes, ... }:
+      {
+        virtualisation.vlans = [ 3 ];
+        networking.defaultGateway = ifAddr nodes.router2 "eth1";
+      };
+  };
+
+  testScript =
+    { nodes, ... }:
+    ''
+      start_all()
+
+      # Wait for the networking to start on all machines
+      for machine in client, router1, router2, server:
+          machine.wait_for_unit("network.target")
+
+      with subtest("Wait for Zebra and isisD"):
+          for gw in router1, router2:
+              gw.wait_for_unit("zebra")
+              gw.wait_for_unit("isisd")
+
+      with subtest("Wait for isis to form adjacencies"):
+          for gw in router1, router2:
+              gw.wait_until_succeeds("vtysh -c 'show ip route' | grep '^I>'")
+
+      with subtest("Test ICMP"):
+          client.wait_until_succeeds("ping -c 3 server >&2")
+    '';
+})
