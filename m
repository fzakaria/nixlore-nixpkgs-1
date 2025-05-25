From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/netdata: fix claiming of instance
Date: Sun, 25 May 2025 14:13:15 +0000
Message-ID: <410815.patch.a0e8a6b5c98b@nixpkgs.nixlore.dev>
In-Reply-To: <410815@nixpkgs.nixlore.dev>
References: <410815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410815/commits/a0e8a6b5c98be4d65315ce9fe66e901edbc917f8
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/netdata.nix | 17 +++--------------
 1 file changed, 3 insertions(+), 14 deletions(-)

diff --git a/nixos/modules/services/monitoring/netdata.nix b/nixos/modules/services/monitoring/netdata.nix
index 5f1391238282..0fd751e53e3b 100644
--- a/nixos/modules/services/monitoring/netdata.nix
+++ b/nixos/modules/services/monitoring/netdata.nix
@@ -329,6 +329,9 @@ in
         }
         // lib.optionalAttrs (!cfg.enableAnalyticsReporting) {
           DO_NOT_TRACK = "1";
+        }
+        // lib.optionalAttrs (cfg.claimTokenFile != null) {
+          NETDATA_CLAIM_TOKEN = "%d/netdata_claim_token";
         };
       restartTriggers = [
         config.environment.etc."netdata/netdata.conf".source
@@ -397,20 +400,6 @@ in
           LoadCredential = [
             "netdata_claim_token:${cfg.claimTokenFile}"
           ];
-
-          ExecStartPre = pkgs.writeShellScript "netdata-claim" ''
-            set -euo pipefail
-
-            if [[ -f /var/lib/netdata/cloud.d/claimed_id ]]; then
-              # Already registered
-              exit
-            fi
-
-            exec ${cfg.package}/bin/netdata-claim.sh \
-              -token="$(< "$CREDENTIALS_DIRECTORY/netdata_claim_token")" \
-              -url=https://app.netdata.cloud \
-              -daemon-not-running
-          '';
         });
     };
 
