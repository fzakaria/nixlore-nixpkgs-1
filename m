From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/network-interfaces-systemd: support WoL and ProxyARP
Date: Sun, 29 Jun 2025 04:15:38 +0000
Message-ID: <420912.patch.4dd357b322f7@nixpkgs.nixlore.dev>
In-Reply-To: <420912@nixpkgs.nixlore.dev>
References: <420912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420912/commits/4dd357b322f7d0e79f722980e78d968820980060
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This completes support for all `network.interfaces` options.
---
 nixos/modules/tasks/network-interfaces-systemd.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/tasks/network-interfaces-systemd.nix b/nixos/modules/tasks/network-interfaces-systemd.nix
index ed903bf9994a..391303784969 100644
--- a/nixos/modules/tasks/network-interfaces-systemd.nix
+++ b/nixos/modules/tasks/network-interfaces-systemd.nix
@@ -76,7 +76,13 @@ let
 
   interfaceNetworks = mkMerge (
     forEach interfaces (i: {
-      netdevs = mkIf i.virtual ({
+      links = mkIf i.wakeOnLan.enable {
+        "40-${i.name}" = {
+          matchConfig.name = i.name;
+          linkConfig.WakeOnLan = i.wakeOnLan.policy;
+        };
+      };
+      netdevs = mkIf i.virtual {
         "40-${i.name}" = {
           netdevConfig = {
             Name = i.name;
@@ -86,7 +92,7 @@ let
             User = i.virtualOwner;
           };
         };
-      });
+      };
       networks."40-${i.name}" = {
         name = mkDefault i.name;
         DHCP = mkForce (
@@ -164,6 +170,9 @@ let
           // optionalAttrs (i.mtu != null) {
             MTUBytes = toString i.mtu;
           };
+        bridgeConfig = optionalAttrs i.proxyARP {
+          ProxyARP = i.proxyARP;
+        };
       };
     })
   );
