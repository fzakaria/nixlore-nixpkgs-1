From: "Patrick Steinhardt" <ps@pks.im>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/firewall: rename `ifaceSet` variable
Date: Sun, 04 May 2025 09:00:10 +0000
Message-ID: <404072.patch.060dcec6ebe7@nixpkgs.nixlore.dev>
In-Reply-To: <404072@nixpkgs.nixlore.dev>
References: <404072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404072/commits/060dcec6ebe7735aad1bfc2299b3f9b5708001b3
X-GitHub-Login: pks-t
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rename the `ifaceSet` variable to "incomingTrustedInterfaces". This
helps disambiguate with a similar variable for outgoing interfaces that
we are about to introduce in a subsequent commit.
---
 nixos/modules/services/networking/firewall-nftables.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/networking/firewall-nftables.nix b/nixos/modules/services/networking/firewall-nftables.nix
index a22fc29d35ff..194c8ee9854b 100644
--- a/nixos/modules/services/networking/firewall-nftables.nix
+++ b/nixos/modules/services/networking/firewall-nftables.nix
@@ -8,7 +8,7 @@ let
 
   cfg = config.networking.firewall;
 
-  ifaceSet = lib.concatStringsSep ", " (map (x: ''"${x}"'') cfg.trustedInterfaces);
+  incomingTrustedInterfaces = lib.concatStringsSep ", " (map (x: ''"${x}"'') cfg.trustedInterfaces);
 
   portsToNftSet =
     ports: portRanges:
@@ -114,8 +114,8 @@ in
         type filter hook input priority filter; policy drop;
 
         ${lib.optionalString (
-          ifaceSet != ""
-        ) ''iifname { ${ifaceSet} } accept comment "trusted interfaces"''}
+          incomingTrustedInterfaces != ""
+        ) ''iifname { ${incomingTrustedInterfaces} } accept comment "trusted interfaces"''}
 
         # Some ICMPv6 types like NDP is untracked
         ct state vmap {
