From: "Markus Theil" <theil.markus@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] fix comments and reformat
Date: Sat, 13 Jan 2024 15:36:03 +0000
Message-ID: <280758.patch.bb0ea990ed63@nixpkgs.nixlore.dev>
In-Reply-To: <280758@nixpkgs.nixlore.dev>
References: <280758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280758/commits/bb0ea990ed63125b12c43aefa441afc53571483c
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Markus Theil <theil.markus@gmail.com>
---
 nixos/tests/frr/bfd.nix  | 234 +++++++++++++++++++--------------------
 nixos/tests/frr/bgp.nix  | 168 ++++++++++++++--------------
 nixos/tests/frr/ospf.nix | 178 ++++++++++++++---------------
 3 files changed, 290 insertions(+), 290 deletions(-)

diff --git a/nixos/tests/frr/bfd.nix b/nixos/tests/frr/bfd.nix
index 9086126519af..7b591a95e724 100644
--- a/nixos/tests/frr/bfd.nix
+++ b/nixos/tests/frr/bfd.nix
@@ -1,141 +1,141 @@
-# This test runs FRR and checks if OSPF routing works.
+# This test runs FRR and checks if BFD with OSPF routing works.
 #
 # Network topology:
 #   [ client ]--net1--[ router1 ]--net2--[ router2 ]--net3--[ server ]
 #
 
 import ../make-test-python.nix ({ pkgs, ... }:
-  let
-  
-    ifAddr = node: iface: (pkgs.lib.head node.config.networking.interfaces.${iface}.ipv4.addresses).address;
-
-    bfdConf1 = neigh: ''
-      bfd
-        peer ${neigh}
-          no shutdown
-        !
-      !
-    '';
+let
 
-    bgpConf1 = neigh: ''
-      router bgp 10
-        redistribute kernel
-        redistribute connected
-        neighbor ${neigh} remote-as 20
-        neighbor ${neigh} bfd
-    '';
+  ifAddr = node: iface: (pkgs.lib.head node.config.networking.interfaces.${iface}.ipv4.addresses).address;
 
-    bfdConf2 = neigh: ''
-      bfd
-        peer ${neigh}
-          no shutdown
-        !
+  bfdConf1 = neigh: ''
+    bfd
+      peer ${neigh}
+        no shutdown
       !
-    '';
-
-    bgpConf2 = neigh: ''
-      router bgp 20
-        redistribute kernel
-        redistribute connected
-        neighbor ${neigh} remote-as 10
-        neighbor ${neigh} bfd
-    '';
+    !
+  '';
+
+  bgpConf1 = neigh: ''
+    router bgp 10
+      redistribute kernel
+      redistribute connected
+      neighbor ${neigh} remote-as 20
+      neighbor ${neigh} bfd
+  '';
+
+  bfdConf2 = neigh: ''
+    bfd
+      peer ${neigh}
+        no shutdown
+      !
+    !
+  '';
+
+  bgpConf2 = neigh: ''
+    router bgp 20
+      redistribute kernel
+      redistribute connected
+      neighbor ${neigh} remote-as 10
+      neighbor ${neigh} bfd
+  '';
+
+in
+{
+  name = "frr-bfd";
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
 
-  in
-    {
-      name = "frr-bfd";
+    router1 =
+      { nodes, ... }:
+      {
+        virtualisation.vlans = [ 1 2 ];
+        boot.kernel.sysctl."net.ipv4.ip_forward" = "1";
+        networking.firewall.enable = false;
+        services.frr.bfd = {
+          enable = true;
+          config = (bfdConf1 (ifAddr nodes.router2 "eth2"));
+        };
+        services.frr.bgp = {
+          enable = true;
+          config = (bgpConf1 (ifAddr nodes.router2 "eth2"));
+        };
+      };
 
-      meta = with pkgs.lib.maintainers; {
-        maintainers = [ thillux ];
+    router2 =
+      { nodes, ... }:
+      {
+        virtualisation.vlans = [ 3 2 ];
+        boot.kernel.sysctl."net.ipv4.ip_forward" = "1";
+        networking.firewall.enable = false;
+        services.frr.bfd = {
+          enable = true;
+          config = (bfdConf2 (ifAddr nodes.router1 "eth2"));
+        };
+        services.frr.bgp = {
+          enable = true;
+          config = (bgpConf2 (ifAddr nodes.router1 "eth2"));
+        };
       };
 
-      nodes = {
-
-        client =
-          { nodes, ... }:
-          {
-            virtualisation.vlans = [ 1 ];
-            networking.defaultGateway = ifAddr nodes.router1 "eth1";
-          };
-
-        router1 =
-          { nodes, ... }:
-          {
-            virtualisation.vlans = [ 1 2 ];
-            boot.kernel.sysctl."net.ipv4.ip_forward" = "1";
-            networking.firewall.enable = false;
-            services.frr.bfd = {
-              enable = true;
-              config = (bfdConf1 (ifAddr nodes.router2 "eth2"));
-            };
-            services.frr.bgp = {
-              enable = true;
-              config = (bgpConf1 (ifAddr nodes.router2 "eth2"));
-            };
-          };
-
-        router2 =
-          { nodes, ... }:
-          {
-            virtualisation.vlans = [ 3 2 ];
-            boot.kernel.sysctl."net.ipv4.ip_forward" = "1";
-            networking.firewall.enable = false;
-            services.frr.bfd = {
-              enable = true;
-              config = (bfdConf2 (ifAddr nodes.router1 "eth2"));
-            };
-            services.frr.bgp = {
-              enable = true;
-              config = (bgpConf2 (ifAddr nodes.router1 "eth2"));
-            };
-          };
-
-        server =
-          { nodes, ... }:
-          {
-            virtualisation.vlans = [ 3 ];
-            networking.defaultGateway = ifAddr nodes.router2 "eth1";
-          };
+    server =
+      { nodes, ... }:
+      {
+        virtualisation.vlans = [ 3 ];
+        networking.defaultGateway = ifAddr nodes.router2 "eth1";
       };
+  };
 
-      testScript =
-        { nodes, ... }:
-        ''
-          start_all()
+  testScript =
+    { nodes, ... }:
+    ''
+      start_all()
 
-          # Wait for the networking to start on all machines
-          for machine in client, router1, router2, server:
-              machine.wait_for_unit("network.target")
+      # Wait for the networking to start on all machines
+      for machine in client, router1, router2, server:
+          machine.wait_for_unit("network.target")
 
-          with subtest("Wait for Zebra and BFDD"):
-              for gw in router1, router2:
-                  gw.wait_for_unit("zebra")
-                  gw.wait_for_unit("bfdd")
+      with subtest("Wait for Zebra and BFDD"):
+          for gw in router1, router2:
+              gw.wait_for_unit("zebra")
+              gw.wait_for_unit("bfdd")
 
-          with subtest("Wait for bfd to form adjacencies"):
-              for gw in router1, router2:
-                  gw.wait_until_succeeds("vtysh -c 'show bfd peers' | grep 'Status: up'")
+      with subtest("Wait for bfd to form adjacencies"):
+          for gw in router1, router2:
+              gw.wait_until_succeeds("vtysh -c 'show bfd peers' | grep 'Status: up'")
 
-          with subtest("Wait for BGPD"):
-              for gw in router1, router2:
-                  gw.wait_for_unit("bgpd")
+      with subtest("Wait for BGPD"):
+          for gw in router1, router2:
+              gw.wait_for_unit("bgpd")
 
-          with subtest("Wait for BGP to form adjacencies"):
-              for gw in router1, router2:
-                  gw.wait_until_succeeds("vtysh -c 'show bgp neighbors' | grep 'established 1'")
-                  gw.wait_until_succeeds("vtysh -c 'show ip route' | grep '^B>'")
+      with subtest("Wait for BGP to form adjacencies"):
+          for gw in router1, router2:
+              gw.wait_until_succeeds("vtysh -c 'show bgp neighbors' | grep 'established 1'")
+              gw.wait_until_succeeds("vtysh -c 'show ip route' | grep '^B>'")
 
-          # kill bgp and bfd, routes should be gone now
-          router2.execute("systemctl stop bgpd")
-          router2.execute("systemctl stop bfdd")
+      # kill bgp and bfd, routes should be gone now
+      router2.execute("systemctl stop bgpd")
+      router2.execute("systemctl stop bfdd")
 
-          # BGP routes should be gone rather fast
-          router1.wait_until_succeeds("vtysh -c 'show ip route' | grep -v '^B>'", timeout=5)
+      # BGP routes should be gone rather fast
+      router1.wait_until_succeeds("vtysh -c 'show ip route' | grep -v '^B>'", timeout=5)
 
-          # start bgp and bfd again routes should apper fast
-          router2.execute("systemctl start bfdd")
-          router2.execute("systemctl start bgpd")
+      # start bgp and bfd again routes should apper fast
+      router2.execute("systemctl start bfdd")
+      router2.execute("systemctl start bgpd")
 
-          router1.wait_until_succeeds("vtysh -c 'show ip route' | grep '^B>'", timeout=5)
-        '';
-    })
+      router1.wait_until_succeeds("vtysh -c 'show ip route' | grep '^B>'", timeout=5)
+    '';
+})
diff --git a/nixos/tests/frr/bgp.nix b/nixos/tests/frr/bgp.nix
index eadd64cdad2b..ca2bc458a203 100644
--- a/nixos/tests/frr/bgp.nix
+++ b/nixos/tests/frr/bgp.nix
@@ -1,97 +1,97 @@
-# This test runs FRR and checks if OSPF routing works.
+# This test runs FRR and checks if BGP routing works.
 #
 # Network topology:
 #   [ client ]--net1--[ router1 ]--net2--[ router2 ]--net3--[ server ]
 #
 
 import ../make-test-python.nix ({ pkgs, ... }:
-  let
-  
-    ifAddr = node: iface: (pkgs.lib.head node.config.networking.interfaces.${iface}.ipv4.addresses).address;
-
-    bgpConf1 = neigh: ''
-      router bgp 10
-        redistribute kernel
-        redistribute connected
-        neighbor ${neigh} remote-as 20
-    '';
+let
 
-    bgpConf2 = neigh: ''
-      router bgp 20
-        redistribute kernel
-        redistribute connected
-        neighbor ${neigh} remote-as 10
-    '';
+  ifAddr = node: iface: (pkgs.lib.head node.config.networking.interfaces.${iface}.ipv4.addresses).address;
+
+  bgpConf1 = neigh: ''
+    router bgp 10
+      redistribute kernel
+      redistribute connected
+      neighbor ${neigh} remote-as 20
+  '';
+
+  bgpConf2 = neigh: ''
+    router bgp 20
+      redistribute kernel
+      redistribute connected
+      neighbor ${neigh} remote-as 10
+  '';
 
-  in
-    {
-      name = "frr-bgp";
+in
+{
+  name = "frr-bgp";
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
 
-      meta = with pkgs.lib.maintainers; {
-        maintainers = [ thillux ];
+    router1 =
+      { nodes, ... }:
+      {
+        virtualisation.vlans = [ 1 2 ];
+        boot.kernel.sysctl."net.ipv4.ip_forward" = "1";
+        networking.firewall.extraCommands = "iptables -A nixos-fw -i eth2 -p tcp --dport 179 -j ACCEPT";
+        services.frr.bgp = {
+          enable = true;
+          config = (bgpConf1 (ifAddr nodes.router2 "eth2"));
+        };
       };
 
-      nodes = {
-
-        client =
-          { nodes, ... }:
-          {
-            virtualisation.vlans = [ 1 ];
-            networking.defaultGateway = ifAddr nodes.router1 "eth1";
-          };
-
-        router1 =
-          { nodes, ... }:
-          {
-            virtualisation.vlans = [ 1 2 ];
-            boot.kernel.sysctl."net.ipv4.ip_forward" = "1";
-            networking.firewall.extraCommands = "iptables -A nixos-fw -i eth2 -p tcp --dport 179 -j ACCEPT";
-            services.frr.bgp = {
-              enable = true;
-              config = (bgpConf1 (ifAddr nodes.router2 "eth2"));
-            };
-          };
-
-        router2 =
-          { nodes, ... }:
-          {
-            virtualisation.vlans = [ 3 2 ];
-            boot.kernel.sysctl."net.ipv4.ip_forward" = "1";
-            networking.firewall.extraCommands = "iptables -A nixos-fw -i eth2 -p tcp --dport 179 -j ACCEPT";
-            services.frr.bgp = {
-              enable = true;
-              config = (bgpConf2 (ifAddr nodes.router1 "eth2"));
-            };
-          };
-
-        server =
-          { nodes, ... }:
-          {
-            virtualisation.vlans = [ 3 ];
-            networking.defaultGateway = ifAddr nodes.router2 "eth1";
-          };
+    router2 =
+      { nodes, ... }:
+      {
+        virtualisation.vlans = [ 3 2 ];
+        boot.kernel.sysctl."net.ipv4.ip_forward" = "1";
+        networking.firewall.extraCommands = "iptables -A nixos-fw -i eth2 -p tcp --dport 179 -j ACCEPT";
+        services.frr.bgp = {
+          enable = true;
+          config = (bgpConf2 (ifAddr nodes.router1 "eth2"));
+        };
       };
 
-      testScript =
-        { nodes, ... }:
-        ''
-          start_all()
-
-          # Wait for the networking to start on all machines
-          for machine in client, router1, router2, server:
-              machine.wait_for_unit("network.target")
-
-          with subtest("Wait for Zebra and BGPD"):
-              for gw in router1, router2:
-                  gw.wait_for_unit("zebra")
-                  gw.wait_for_unit("bgpd")
-
-          with subtest("Wait for BGP to form adjacencies"):
-              for gw in router1, router2:
-                  gw.wait_until_succeeds("vtysh -c 'show bgp neighbors' | grep 'established 1'")
-                  gw.wait_until_succeeds("vtysh -c 'show ip route' | grep '^B>'")
-
-          with subtest("Test ICMP"):
-              client.wait_until_succeeds("ping -c 3 server >&2")
-        '';
-    })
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
+      with subtest("Wait for Zebra and BGPD"):
+          for gw in router1, router2:
+              gw.wait_for_unit("zebra")
+              gw.wait_for_unit("bgpd")
+
+      with subtest("Wait for BGP to form adjacencies"):
+          for gw in router1, router2:
+              gw.wait_until_succeeds("vtysh -c 'show bgp neighbors' | grep 'established 1'")
+              gw.wait_until_succeeds("vtysh -c 'show ip route' | grep '^B>'")
+
+      with subtest("Test ICMP"):
+          client.wait_until_succeeds("ping -c 3 server >&2")
+    '';
+})
diff --git a/nixos/tests/frr/ospf.nix b/nixos/tests/frr/ospf.nix
index d71ed9d59b7d..20509c1d7780 100644
--- a/nixos/tests/frr/ospf.nix
+++ b/nixos/tests/frr/ospf.nix
@@ -6,103 +6,103 @@
 # All interfaces are in OSPF Area 0.
 
 import ../make-test-python.nix ({ pkgs, ... }:
-  let
-
-    ifAddr = node: iface: (pkgs.lib.head node.config.networking.interfaces.${iface}.ipv4.addresses).address;
-
-    ospfConf1 = ''
-      interface eth2
-        ip ospf hello-interval 1
-        ip ospf dead-interval 5
-      !
-      router ospf
-        network 192.168.0.0/16 area 0
-    '';
-
-    ospfConf2 = ''
-      interface eth2
-        ip ospf hello-interval 1
-        ip ospf dead-interval 5
-      !
-      router ospf
-        network 192.168.0.0/16 area 0
-    '';
+let
+
+  ifAddr = node: iface: (pkgs.lib.head node.config.networking.interfaces.${iface}.ipv4.addresses).address;
+
+  ospfConf1 = ''
+    interface eth2
+      ip ospf hello-interval 1
+      ip ospf dead-interval 5
+    !
+    router ospf
+      network 192.168.0.0/16 area 0
+  '';
+
+  ospfConf2 = ''
+    interface eth2
+      ip ospf hello-interval 1
+      ip ospf dead-interval 5
+    !
+    router ospf
+      network 192.168.0.0/16 area 0
+  '';
+
+in
+{
+  name = "frr-ospf";
+
+  meta = with pkgs.lib.maintainers; {
+    maintainers = [ hexa thillux ];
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
 
-  in
-    {
-      name = "frr-ospf";
+    router1 =
+      { ... }:
+      {
+        virtualisation.vlans = [ 1 2 ];
+        boot.kernel.sysctl."net.ipv4.ip_forward" = "1";
+        networking.firewall.extraCommands = "iptables -A nixos-fw -i eth2 -p ospfigp -j ACCEPT";
+        services.frr.ospf = {
+          enable = true;
+          config = ospfConf1;
+        };
+
+        specialisation.ospf.configuration = {
+          services.frr.ospf.config = ospfConf2;
+        };
+      };
 
-      meta = with pkgs.lib.maintainers; {
-        maintainers = [ hexa thillux ];
+    router2 =
+      { ... }:
+      {
+        virtualisation.vlans = [ 3 2 ];
+        boot.kernel.sysctl."net.ipv4.ip_forward" = "1";
+        networking.firewall.extraCommands = "iptables -A nixos-fw -i eth2 -p ospfigp -j ACCEPT";
+        services.frr.ospf = {
+          enable = true;
+          config = ospfConf2;
+        };
       };
 
-      nodes = {
-
-        client =
-          { nodes, ... }:
-          {
-            virtualisation.vlans = [ 1 ];
-            networking.defaultGateway = ifAddr nodes.router1 "eth1";
-          };
-
-        router1 =
-          { ... }:
-          {
-            virtualisation.vlans = [ 1 2 ];
-            boot.kernel.sysctl."net.ipv4.ip_forward" = "1";
-            networking.firewall.extraCommands = "iptables -A nixos-fw -i eth2 -p ospfigp -j ACCEPT";
-            services.frr.ospf = {
-              enable = true;
-              config = ospfConf1;
-            };
-
-            specialisation.ospf.configuration = {
-              services.frr.ospf.config = ospfConf2;
-            };
-          };
-
-        router2 =
-          { ... }:
-          {
-            virtualisation.vlans = [ 3 2 ];
-            boot.kernel.sysctl."net.ipv4.ip_forward" = "1";
-            networking.firewall.extraCommands = "iptables -A nixos-fw -i eth2 -p ospfigp -j ACCEPT";
-            services.frr.ospf = {
-              enable = true;
-              config = ospfConf2;
-            };
-          };
-
-        server =
-          { nodes, ... }:
-          {
-            virtualisation.vlans = [ 3 ];
-            networking.defaultGateway = ifAddr nodes.router2 "eth1";
-          };
+    server =
+      { nodes, ... }:
+      {
+        virtualisation.vlans = [ 3 ];
+        networking.defaultGateway = ifAddr nodes.router2 "eth1";
       };
+  };
 
-      testScript =
-        { nodes, ... }:
-        ''
-          start_all()
+  testScript =
+    { nodes, ... }:
+    ''
+      start_all()
 
-          # Wait for the networking to start on all machines
-          for machine in client, router1, router2, server:
-              machine.wait_for_unit("network.target")
+      # Wait for the networking to start on all machines
+      for machine in client, router1, router2, server:
+          machine.wait_for_unit("network.target")
 
-          with subtest("Wait for Zebra and OSPFD"):
-              for gw in router1, router2:
-                  gw.wait_for_unit("zebra")
-                  gw.wait_for_unit("ospfd")
+      with subtest("Wait for Zebra and OSPFD"):
+          for gw in router1, router2:
+              gw.wait_for_unit("zebra")
+              gw.wait_for_unit("ospfd")
 
-          router1.succeed("${nodes.router1.config.system.build.toplevel}/specialisation/ospf/bin/switch-to-configuration test >&2")
+      router1.succeed("${nodes.router1.config.system.build.toplevel}/specialisation/ospf/bin/switch-to-configuration test >&2")
 
-          with subtest("Wait for OSPF to form adjacencies"):
-              for gw in router1, router2:
-                  gw.wait_until_succeeds("vtysh -c 'show ip ospf neighbor' | grep Full")
-                  gw.wait_until_succeeds("vtysh -c 'show ip route' | grep '^O>'")
+      with subtest("Wait for OSPF to form adjacencies"):
+          for gw in router1, router2:
+              gw.wait_until_succeeds("vtysh -c 'show ip ospf neighbor' | grep Full")
+              gw.wait_until_succeeds("vtysh -c 'show ip route' | grep '^O>'")
 
-          with subtest("Test ICMP"):
-              client.wait_until_succeeds("ping -c 3 server >&2")
-        '';
-    })
+      with subtest("Test ICMP"):
+          client.wait_until_succeeds("ping -c 3 server >&2")
+    '';
+})
