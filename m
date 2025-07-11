From: "Patrick Gehrsitz" <mryel00.github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/pihole-ftl: fix openFirewallDHCP ports
Date: Fri, 11 Jul 2025 15:42:09 +0000
Message-ID: <424348.patch.1536ddeea961@nixpkgs.nixlore.dev>
In-Reply-To: <424348@nixpkgs.nixlore.dev>
References: <424348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424348/commits/1536ddeea961c6ea00fef2d6e1dde020f70bfffd
X-GitHub-Login: mryel00
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/pihole-ftl.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/pihole-ftl.nix b/nixos/modules/services/networking/pihole-ftl.nix
index bda8ab4fa8c8..f4f46a05b2e4 100644
--- a/nixos/modules/services/networking/pihole-ftl.nix
+++ b/nixos/modules/services/networking/pihole-ftl.nix
@@ -435,8 +435,7 @@ in
 
     networking.firewall = lib.mkMerge [
       (mkIf cfg.openFirewallDHCP {
-        allowedUDPPorts = [ 53 ];
-        allowedTCPPorts = [ 53 ];
+        allowedUDPPorts = [ 67 ];
       })
 
       (mkIf cfg.openFirewallWebserver {
