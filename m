From: "Patrick Gehrsitz" <mryel00.github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/pihole-ftl: add openFirewallDNS ports
Date: Fri, 11 Jul 2025 15:42:10 +0000
Message-ID: <424348.patch.4883f43d367f@nixpkgs.nixlore.dev>
In-Reply-To: <424348@nixpkgs.nixlore.dev>
References: <424348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424348/commits/4883f43d367f6b857333853daa72b7dd062cea8f
X-GitHub-Login: mryel00
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/pihole-ftl.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/nixos/modules/services/networking/pihole-ftl.nix b/nixos/modules/services/networking/pihole-ftl.nix
index f4f46a05b2e4..5a8c361adfeb 100644
--- a/nixos/modules/services/networking/pihole-ftl.nix
+++ b/nixos/modules/services/networking/pihole-ftl.nix
@@ -56,6 +56,12 @@ in
       example = "3";
     };
 
+    openFirewallDNS = mkOption {
+      type = types.bool;
+      default = false;
+      description = "Open ports in the firewall for pihole-FTL's DNS server.";
+    };
+
     openFirewallDHCP = mkOption {
       type = types.bool;
       default = false;
@@ -434,6 +440,11 @@ in
     };
 
     networking.firewall = lib.mkMerge [
+      (mkIf cfg.openFirewallDNS {
+        allowedUDPPorts = [ 53 ];
+        allowedTCPPorts = [ 53 ];
+      })
+
       (mkIf cfg.openFirewallDHCP {
         allowedUDPPorts = [ 67 ];
       })
