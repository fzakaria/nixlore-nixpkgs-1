From: "Nishimara" <admin@abdulakh.fun>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/18] change firewallType defaults to nftables
Date: Wed, 17 Jul 2024 12:33:58 +0000
Message-ID: <327903.patch.20342c262ea7@nixpkgs.nixlore.dev>
In-Reply-To: <327903@nixpkgs.nixlore.dev>
References: <327903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327903/commits/20342c262ea74eaaf5ef5345b2e1943602cef863
X-GitHub-Login: Nishimara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/zapret.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/zapret.nix b/nixos/modules/services/networking/zapret.nix
index 0b8b700d48f9..d3a9c56971cf 100644
--- a/nixos/modules/services/networking/zapret.nix
+++ b/nixos/modules/services/networking/zapret.nix
@@ -28,7 +28,7 @@ in {
 
     firewallType = mkOption {
       type = types.enum [ "iptables" "nftables" ];
-      default = if config.networking.nftables.enable then "nftables" else "iptables";
+      default = "nftables";
       description = ''
         Which firewall zapret should use
       '';
