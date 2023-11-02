From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/16] nixos/tests/systemd-networkd-dhcpserver-static-leases: fix build
Date: Thu, 02 Nov 2023 07:59:02 +0000
Message-ID: <264967.patch.948cfdb56f2c@nixpkgs.nixlore.dev>
In-Reply-To: <264967@nixpkgs.nixlore.dev>
References: <264967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264967/commits/948cfdb56f2c01d2101e8c447c27c5f493c58ac9
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before this patch, `192.168.1.1` was assigned to `eth1` of `client` and
DHCP was turned off (`null` is the default for
`networking.interfaces.<name>.useDHCP` which means that `DHCP=no` is set
if an IP is configured statically). Because of that, the static
10.0.0.10 was never assigned.

The VLAN 1 (with `eth1` in it) never gets another IP assigned statically
now to make sure `systemd-networkd-wait-online` doesn't succeed before
10.0.0.10 was configured via DHCP.

DHCP is turned off globally (as it was before) because this means that
`--any` is not set for `systemd-networkd-wait-online` and as a result
it's explicitly waited for `eth1` to be ready before checking its IPs
(otherwise that would happen too early because `eth0` reaches
`routable`/`configured` quicker).
---
 ...temd-networkd-dhcpserver-static-leases.nix | 28 +++++++------------
 1 file changed, 10 insertions(+), 18 deletions(-)

diff --git a/nixos/tests/systemd-networkd-dhcpserver-static-leases.nix b/nixos/tests/systemd-networkd-dhcpserver-static-leases.nix
index 1d5322c866d1..13218c6f78cf 100644
--- a/nixos/tests/systemd-networkd-dhcpserver-static-leases.nix
+++ b/nixos/tests/systemd-networkd-dhcpserver-static-leases.nix
@@ -38,25 +38,17 @@ import ./make-test-python.nix ({ lib, ... }: {
     };
 
     client = {
-      virtualisation.vlans = [ 1 ];
       systemd.services.systemd-networkd.environment.SYSTEMD_LOG_LEVEL = "debug";
-      systemd.network = {
-        enable = true;
-        links."10-eth1" = {
-          matchConfig.OriginalName = "eth1";
-          linkConfig.MACAddress = "02:de:ad:be:ef:01";
-        };
-        networks."40-eth1" = {
-          matchConfig.Name = "eth1";
-          networkConfig = {
-            DHCP = "ipv4";
-            IPv6AcceptRA = false;
-          };
-          # This setting is important to have the router assign the
-          # configured lease based on the client's MAC address. Also see:
-          # https://github.com/systemd/systemd/issues/21368#issuecomment-982193546
-          dhcpV4Config.ClientIdentifier = "mac";
-          linkConfig.RequiredForOnline = "routable";
+      virtualisation.interfaces.eth1 = {
+        vlan = 1;
+        assignIP = false;
+      };
+      networking = {
+        useDHCP = false;
+        firewall.enable = false;
+        interfaces.eth1 = {
+          useDHCP = true;
+          macAddress = "02:de:ad:be:ef:01";
         };
       };
       networking = {
