From: "Nishimara" <me@nishimara.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/18] firewallType: set default to iptables
Date: Wed, 17 Jul 2024 12:34:09 +0000
Message-ID: <327903.patch.570b61454482@nixpkgs.nixlore.dev>
In-Reply-To: <327903@nixpkgs.nixlore.dev>
References: <327903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327903/commits/570b61454482af22e5bd603c851c4fe750ca59bc
X-GitHub-Login: Nishimara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/zapret.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/zapret.nix b/nixos/modules/services/networking/zapret.nix
index 20706374385c..20d9151b66b8 100644
--- a/nixos/modules/services/networking/zapret.nix
+++ b/nixos/modules/services/networking/zapret.nix
@@ -37,7 +37,7 @@ in
         "iptables"
         "nftables"
       ];
-      default = "nftables";
+      default = "iptables";
       description = ''
         Which firewall zapret should use
       '';
@@ -83,6 +83,7 @@ in
       path = with pkgs; [
         (if cfg.firewallType == "iptables" then iptables else nftables)
         gawk
+        ipset
       ];
 
       serviceConfig = {
