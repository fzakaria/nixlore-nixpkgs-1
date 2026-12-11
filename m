From: "TornaxO7" <tornax@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/crowdsec-firewall-bouncer: fix nftables reload
Date: Fri, 11 Dec 2026 14:09:56 +0000
Message-ID: <600829.patch.c66404ad30a3@nixpkgs.nixlore.dev>
In-Reply-To: <600829@nixpkgs.nixlore.dev>
References: <600829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600829/commits/c66404ad30a3a933e0caaecc766ac4d52be36cc3
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When nftables.service reloads (for example due to a config change)
then all tables will be removed.
`crowdsec-firewall-bouncer` only adds all entries once in the beginning,
afterwards it only adds/removes new entries.
---
 .../security/crowdsec-firewall-bouncer.nix        | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/security/crowdsec-firewall-bouncer.nix b/nixos/modules/services/security/crowdsec-firewall-bouncer.nix
index 5223fc39df38..602748c5d7e1 100644
--- a/nixos/modules/services/security/crowdsec-firewall-bouncer.nix
+++ b/nixos/modules/services/security/crowdsec-firewall-bouncer.nix
@@ -235,6 +235,8 @@ in
       services =
         let
           apiKeyFile = "/var/lib/crowdsec-firewall-bouncer-register/api-key.cred";
+          isIptables = (cfg.settings.mode == "iptables") || (cfg.settings.mode == "ipset");
+          isNftables = cfg.settings.mode == "nftables";
         in
         {
           crowdsec-firewall-bouncer-register = lib.mkIf cfg.registerBouncer.enable rec {
@@ -329,8 +331,6 @@ in
                 ${lib.getExe pkgs.replace-secret} '@API_KEY_FILE@' "$CREDENTIALS_DIRECTORY/API_KEY_FILE" ${final-config-file}
               '';
 
-              isIptables = (cfg.settings.mode == "iptables") || (cfg.settings.mode == "ipset");
-              isNftables = cfg.settings.mode == "nftables";
             in
             rec {
               description = "CrowdSec Firewall Bouncer";
@@ -412,6 +412,17 @@ in
                 UMask = "0077";
               };
             };
+
+          # nftables removes all tables when reloading.
+          # The firewall bouncer only applies new rules to it after first initialisation so all current entries will be missing.
+          nftables.serviceConfig.ExecReload = lib.mkAfter [
+            "+systemctl try-restart --no-block crowdsec-firewall-bouncer.service"
+          ];
+          firewalld.serviceConfig.ExecReload = lib.mkIf isIptables (
+            lib.mkAfter [
+              "+systemctl try-restart --no-block crowdsec-firewall-bouncer.service"
+            ]
+          );
         };
     };
   };
