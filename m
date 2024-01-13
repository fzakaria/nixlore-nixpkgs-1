From: "Markus Theil" <theil.markus@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] current state of tests
Date: Sat, 13 Jan 2024 15:36:02 +0000
Message-ID: <280758.patch.f0f2f0de00a5@nixpkgs.nixlore.dev>
In-Reply-To: <280758@nixpkgs.nixlore.dev>
References: <280758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280758/commits/f0f2f0de00a50b955746696b9a4ad40e8a34d3cd
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Markus Theil <theil.markus@gmail.com>
---
 nixos/tests/frr/bfd.nix      | 103 ++++++++++++++++++++++++-----------
 nixos/tests/frr/bgp.nix      |   2 +-
 pkgs/servers/frr/default.nix |   2 +-
 3 files changed, 72 insertions(+), 35 deletions(-)

diff --git a/nixos/tests/frr/bfd.nix b/nixos/tests/frr/bfd.nix
index 0d1a6a694a82..9086126519af 100644
--- a/nixos/tests/frr/bfd.nix
+++ b/nixos/tests/frr/bfd.nix
@@ -3,33 +3,50 @@
 # Network topology:
 #   [ client ]--net1--[ router1 ]--net2--[ router2 ]--net3--[ server ]
 #
-# All interfaces are in OSPF Area 0.
 
-import ./make-test-python.nix ({ pkgs, ... }:
+import ../make-test-python.nix ({ pkgs, ... }:
   let
-
+  
     ifAddr = node: iface: (pkgs.lib.head node.config.networking.interfaces.${iface}.ipv4.addresses).address;
 
-    ospfConf1 = ''
-      router ospf
-        network 192.168.0.0/16 area 0
+    bfdConf1 = neigh: ''
+      bfd
+        peer ${neigh}
+          no shutdown
+        !
+      !
     '';
 
-    ospfConf2 = ''
-      interface eth2
-        ip ospf hello-interval 1
-        ip ospf dead-interval 5
+    bgpConf1 = neigh: ''
+      router bgp 10
+        redistribute kernel
+        redistribute connected
+        neighbor ${neigh} remote-as 20
+        neighbor ${neigh} bfd
+    '';
+
+    bfdConf2 = neigh: ''
+      bfd
+        peer ${neigh}
+          no shutdown
+        !
       !
-      router ospf
-        network 192.168.0.0/16 area 0
+    '';
+
+    bgpConf2 = neigh: ''
+      router bgp 20
+        redistribute kernel
+        redistribute connected
+        neighbor ${neigh} remote-as 10
+        neighbor ${neigh} bfd
     '';
 
   in
     {
-      name = "frr";
+      name = "frr-bfd";
 
       meta = with pkgs.lib.maintainers; {
-        maintainers = [ ];
+        maintainers = [ thillux ];
       };
 
       nodes = {
@@ -42,30 +59,34 @@ import ./make-test-python.nix ({ pkgs, ... }:
           };
 
         router1 =
-          { ... }:
+          { nodes, ... }:
           {
             virtualisation.vlans = [ 1 2 ];
             boot.kernel.sysctl."net.ipv4.ip_forward" = "1";
-            networking.firewall.extraCommands = "iptables -A nixos-fw -i eth2 -p ospfigp -j ACCEPT";
-            services.frr.ospf = {
+            networking.firewall.enable = false;
+            services.frr.bfd = {
               enable = true;
-              config = ospfConf1;
+              config = (bfdConf1 (ifAddr nodes.router2 "eth2"));
             };
-
-            specialisation.ospf.configuration = {
-              services.frr.ospf.config = ospfConf2;
+            services.frr.bgp = {
+              enable = true;
+              config = (bgpConf1 (ifAddr nodes.router2 "eth2"));
             };
           };
 
         router2 =
-          { ... }:
+          { nodes, ... }:
           {
             virtualisation.vlans = [ 3 2 ];
             boot.kernel.sysctl."net.ipv4.ip_forward" = "1";
-            networking.firewall.extraCommands = "iptables -A nixos-fw -i eth2 -p ospfigp -j ACCEPT";
-            services.frr.ospf = {
+            networking.firewall.enable = false;
+            services.frr.bfd = {
+              enable = true;
+              config = (bfdConf2 (ifAddr nodes.router1 "eth2"));
+            };
+            services.frr.bgp = {
               enable = true;
-              config = ospfConf2;
+              config = (bgpConf2 (ifAddr nodes.router1 "eth2"));
             };
           };
 
@@ -86,19 +107,35 @@ import ./make-test-python.nix ({ pkgs, ... }:
           for machine in client, router1, router2, server:
               machine.wait_for_unit("network.target")
 
-          with subtest("Wait for Zebra and OSPFD"):
+          with subtest("Wait for Zebra and BFDD"):
               for gw in router1, router2:
                   gw.wait_for_unit("zebra")
-                  gw.wait_for_unit("ospfd")
+                  gw.wait_for_unit("bfdd")
 
-          router1.succeed("${nodes.router1.config.system.build.toplevel}/specialisation/ospf/bin/switch-to-configuration test >&2")
+          with subtest("Wait for bfd to form adjacencies"):
+              for gw in router1, router2:
+                  gw.wait_until_succeeds("vtysh -c 'show bfd peers' | grep 'Status: up'")
 
-          with subtest("Wait for OSPF to form adjacencies"):
+          with subtest("Wait for BGPD"):
               for gw in router1, router2:
-                  gw.wait_until_succeeds("vtysh -c 'show ip ospf neighbor' | grep Full")
-                  gw.wait_until_succeeds("vtysh -c 'show ip route' | grep '^O>'")
+                  gw.wait_for_unit("bgpd")
+
+          with subtest("Wait for BGP to form adjacencies"):
+              for gw in router1, router2:
+                  gw.wait_until_succeeds("vtysh -c 'show bgp neighbors' | grep 'established 1'")
+                  gw.wait_until_succeeds("vtysh -c 'show ip route' | grep '^B>'")
+
+          # kill bgp and bfd, routes should be gone now
+          router2.execute("systemctl stop bgpd")
+          router2.execute("systemctl stop bfdd")
+
+          # BGP routes should be gone rather fast
+          router1.wait_until_succeeds("vtysh -c 'show ip route' | grep -v '^B>'", timeout=5)
+
+          # start bgp and bfd again routes should apper fast
+          router2.execute("systemctl start bfdd")
+          router2.execute("systemctl start bgpd")
 
-          with subtest("Test ICMP"):
-              client.wait_until_succeeds("ping -c 3 server >&2")
+          router1.wait_until_succeeds("vtysh -c 'show ip route' | grep '^B>'", timeout=5)
         '';
     })
diff --git a/nixos/tests/frr/bgp.nix b/nixos/tests/frr/bgp.nix
index 4e28130c375b..eadd64cdad2b 100644
--- a/nixos/tests/frr/bgp.nix
+++ b/nixos/tests/frr/bgp.nix
@@ -6,7 +6,7 @@
 
 import ../make-test-python.nix ({ pkgs, ... }:
   let
-
+  
     ifAddr = node: iface: (pkgs.lib.head node.config.networking.interfaces.${iface}.ipv4.addresses).address;
 
     bgpConf1 = neigh: ''
diff --git a/pkgs/servers/frr/default.nix b/pkgs/servers/frr/default.nix
index d588fee00483..ac52cd17de98 100644
--- a/pkgs/servers/frr/default.nix
+++ b/pkgs/servers/frr/default.nix
@@ -242,5 +242,5 @@ stdenv.mkDerivation rec {
     platforms = (platforms.linux ++ platforms.freebsd ++ platforms.netbsd ++ platforms.openbsd);
   };
 
-  passthru.tests = { inherit (nixosTests) frr; };
+  passthru.tests = { inherit (nixosTests) frr-bfd frr-bgp frr-ospf; };
 }
