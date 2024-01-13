From: "Markus Theil" <theil.markus@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] adapt to current node config scheme
Date: Sat, 13 Jan 2024 15:36:04 +0000
Message-ID: <280758.patch.d454db771dc8@nixpkgs.nixlore.dev>
In-Reply-To: <280758@nixpkgs.nixlore.dev>
References: <280758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280758/commits/d454db771dc8a7560af0d25bd1bb30bb93c8a118
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Markus Theil <theil.markus@gmail.com>
---
 nixos/tests/frr/bfd.nix  | 2 +-
 nixos/tests/frr/bgp.nix  | 2 +-
 nixos/tests/frr/ospf.nix | 4 ++--
 3 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/tests/frr/bfd.nix b/nixos/tests/frr/bfd.nix
index 7b591a95e724..075199fb4eee 100644
--- a/nixos/tests/frr/bfd.nix
+++ b/nixos/tests/frr/bfd.nix
@@ -7,7 +7,7 @@
 import ../make-test-python.nix ({ pkgs, ... }:
 let
 
-  ifAddr = node: iface: (pkgs.lib.head node.config.networking.interfaces.${iface}.ipv4.addresses).address;
+  ifAddr = node: iface: (pkgs.lib.head node.networking.interfaces.${iface}.ipv4.addresses).address;
 
   bfdConf1 = neigh: ''
     bfd
diff --git a/nixos/tests/frr/bgp.nix b/nixos/tests/frr/bgp.nix
index ca2bc458a203..34646739634e 100644
--- a/nixos/tests/frr/bgp.nix
+++ b/nixos/tests/frr/bgp.nix
@@ -7,7 +7,7 @@
 import ../make-test-python.nix ({ pkgs, ... }:
 let
 
-  ifAddr = node: iface: (pkgs.lib.head node.config.networking.interfaces.${iface}.ipv4.addresses).address;
+  ifAddr = node: iface: (pkgs.lib.head node.networking.interfaces.${iface}.ipv4.addresses).address;
 
   bgpConf1 = neigh: ''
     router bgp 10
diff --git a/nixos/tests/frr/ospf.nix b/nixos/tests/frr/ospf.nix
index 20509c1d7780..229d6654a289 100644
--- a/nixos/tests/frr/ospf.nix
+++ b/nixos/tests/frr/ospf.nix
@@ -8,7 +8,7 @@
 import ../make-test-python.nix ({ pkgs, ... }:
 let
 
-  ifAddr = node: iface: (pkgs.lib.head node.config.networking.interfaces.${iface}.ipv4.addresses).address;
+  ifAddr = node: iface: (pkgs.lib.head node.networking.interfaces.${iface}.ipv4.addresses).address;
 
   ospfConf1 = ''
     interface eth2
@@ -95,7 +95,7 @@ in
               gw.wait_for_unit("zebra")
               gw.wait_for_unit("ospfd")
 
-      router1.succeed("${nodes.router1.config.system.build.toplevel}/specialisation/ospf/bin/switch-to-configuration test >&2")
+      router1.succeed("${nodes.router1.system.build.toplevel}/specialisation/ospf/bin/switch-to-configuration test >&2")
 
       with subtest("Wait for OSPF to form adjacencies"):
           for gw in router1, router2:
