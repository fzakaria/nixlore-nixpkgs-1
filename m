From: "chayleaf" <chayleaf-git@pavluk.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/certspotter: restart on failure; run after network-online
Date: Mon, 20 Nov 2023 21:56:29 +0000
Message-ID: <268820.patch.b9ad319430b8@nixpkgs.nixlore.dev>
In-Reply-To: <268820@nixpkgs.nixlore.dev>
References: <268820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268820/commits/b9ad319430b8098cc32cbcbff9f86f2aa2f61def
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/certspotter.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/certspotter.nix b/nixos/modules/services/monitoring/certspotter.nix
index 5551f0e37c51..56d93eaa5658 100644
--- a/nixos/modules/services/monitoring/certspotter.nix
+++ b/nixos/modules/services/monitoring/certspotter.nix
@@ -115,7 +115,7 @@ in
 
     systemd.services.certspotter = {
       description = "Cert Spotter - Certificate Transparency Monitor";
-      after = [ "network.target" ];
+      after = [ "network-online.target" ];
       wantedBy = [ "multi-user.target" ];
       environment.CERTSPOTTER_CONFIG_DIR = configDir;
       environment.SENDMAIL_PATH = if cfg.sendmailPath != null then cfg.sendmailPath else "/run/current-system/sw/bin/false";
@@ -133,6 +133,8 @@ in
       serviceConfig = {
         User = "certspotter";
         Group = "certspotter";
+        Restart = "on-failure";
+        RestartSec = "10s";
         StateDirectory = "certspotter";
       };
     };
