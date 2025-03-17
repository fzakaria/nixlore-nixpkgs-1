From: "6543" <6543@obermui.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 090/100] services.mysql: wait for galera cluster sync to be done
Date: Mon, 17 Mar 2025 20:56:43 +0000
Message-ID: <390765.patch.76b620aac6ab@nixpkgs.nixlore.dev>
In-Reply-To: <390765@nixpkgs.nixlore.dev>
References: <390765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390765/commits/76b620aac6ab84f0f4dff0aaac91e84ec236720d
X-GitHub-Login: StoppingBuck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/mysql.nix | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/nixos/modules/services/databases/mysql.nix b/nixos/modules/services/databases/mysql.nix
index 412fe4836cd3..488c02fef139 100644
--- a/nixos/modules/services/databases/mysql.nix
+++ b/nixos/modules/services/databases/mysql.nix
@@ -392,6 +392,25 @@ in
           done
         ''}
 
+        ${lib.optionalString isMariaDB ''
+          # If MariaDB is used in an Galera cluster, we have to check if the sync is done,
+          # or it will fail to init the database while joining, so we get in an broken non recoverable state
+          # so we wait until we have an synced state
+          if ${cfg.package}/bin/mysql -u ${superUser} -N -e "SHOW VARIABLES LIKE 'wsrep_on'" 2>/dev/null | ${lib.getExe' pkgs.gnugrep "grep"} -q 'ON'; then
+            echo "Galera cluster detected, waiting for node to be synced..."
+            while true; do
+              STATE=$(${cfg.package}/bin/mysql -u ${superUser} -N -e "SHOW STATUS LIKE 'wsrep_local_state_comment'" | ${lib.getExe' pkgs.gawk "awk"} '{print $2}')
+              if [ "$STATE" = "Synced" ]; then
+                echo "Node is synced"
+                break
+              else
+                echo "Current state: $STATE - Waiting for 1 second..."
+                sleep 1
+              fi
+            done
+          fi
+        ''}
+
         if [ -f ${cfg.dataDir}/mysql_init ]
         then
             # While MariaDB comes with a 'mysql' super user account since 10.4.x, MySQL does not
