From: "@norpol" <2230917+norpol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/netdata: fix claiming of instance
Date: Fri, 11 Jul 2025 20:23:58 +0000
Message-ID: <424414.patch.d0d33a004a2a@nixpkgs.nixlore.dev>
In-Reply-To: <424414@nixpkgs.nixlore.dev>
References: <424414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424414/commits/d0d33a004a2a03f529785ce9dfa142a33da58d43
X-GitHub-Login: norpol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by:    @norpl <2230917+norpol@users.noreply.github.com>
Co-authored-by:    Ryan Horiguchi <ryan.horiguchi@gmail.com>
---
 nixos/modules/services/monitoring/netdata.nix | 29 +++++++------------
 1 file changed, 11 insertions(+), 18 deletions(-)

diff --git a/nixos/modules/services/monitoring/netdata.nix b/nixos/modules/services/monitoring/netdata.nix
index 24abc3d9ac12..237ee3ea68b5 100644
--- a/nixos/modules/services/monitoring/netdata.nix
+++ b/nixos/modules/services/monitoring/netdata.nix
@@ -303,6 +303,7 @@ in
       wantedBy = [ "multi-user.target" ];
       path =
         (with pkgs; [
+          cfg.package
           curl
           gawk
           iproute2
@@ -334,8 +335,16 @@ in
         config.environment.etc."netdata/netdata.conf".source
         config.environment.etc."netdata/conf.d".source
       ];
+      script = lib.concatLines [
+        (lib.optionalString (cfg.claimTokenFile != null) ''
+          set -euo pipefail
+          export NETDATA_CLAIM_TOKEN
+          NETDATA_CLAIM_TOKEN="$(cat "$CREDENTIALS_DIRECTORY/token")"
+          echo "Loaded NETDATA_CLAIM_TOKEN into env"
+        '')
+        "exec netdata -P /run/netdata/netdata.pid -D -c /etc/netdata/netdata.conf"
+      ];
       serviceConfig = {
-        ExecStart = "${cfg.package}/bin/netdata -P /run/netdata/netdata.pid -D -c /etc/netdata/netdata.conf";
         ExecReload = "${pkgs.util-linux}/bin/kill -s HUP -s USR1 -s USR2 $MAINPID";
         ExecStartPost = pkgs.writeShellScript "wait-for-netdata-up" ''
           while [ "$(${cfg.package}/bin/netdatacli ping)" != pong ]; do sleep 0.5; done
@@ -392,23 +401,7 @@ in
         PrivateMounts = true;
       }
       // (lib.optionalAttrs (cfg.claimTokenFile != null) {
-        LoadCredential = [
-          "netdata_claim_token:${cfg.claimTokenFile}"
-        ];
-
-        ExecStartPre = pkgs.writeShellScript "netdata-claim" ''
-          set -euo pipefail
-
-          if [[ -f /var/lib/netdata/cloud.d/claimed_id ]]; then
-            # Already registered
-            exit
-          fi
-
-          exec ${cfg.package}/bin/netdata-claim.sh \
-            -token="$(< "$CREDENTIALS_DIRECTORY/netdata_claim_token")" \
-            -url=https://app.netdata.cloud \
-            -daemon-not-running
-        '';
+        LoadCredential = [ "token:${cfg.claimTokenFile}" ];
       });
     };
 
