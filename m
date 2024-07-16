From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] nixos/odoo: set data_dir explicitly
Date: Tue, 16 Jul 2024 19:56:58 +0000
Message-ID: <327729.patch.d11a54cb2ff0@nixpkgs.nixlore.dev>
In-Reply-To: <327729@nixpkgs.nixlore.dev>
References: <327729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327729/commits/d11a54cb2ff0725f2fbcdaf73f51bf40d6c4ee8b
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't hide the data is a private sub-folder.

Before:
* /var/lib/private/odoo/.local/share/Odoo/
After:
* /var/lib/private/odoo/data
---
 nixos/modules/services/finance/odoo.nix | 26 +++++++++++++++++++++----
 1 file changed, 22 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/finance/odoo.nix b/nixos/modules/services/finance/odoo.nix
index 819d1a60ef81..6bb8d4d71422 100644
--- a/nixos/modules/services/finance/odoo.nix
+++ b/nixos/modules/services/finance/odoo.nix
@@ -86,6 +86,7 @@ in
     };
 
     services.odoo.settings.options = {
+      data_dir = "/var/lib/private/odoo/data";
       proxy_mode = cfg.domain != null;
     } // (lib.optionalAttrs (cfg.addons != []) {
       addons_path = concatMapStringsSep "," escapeShellArg cfg.addons;
@@ -108,16 +109,33 @@ in
 
       serviceConfig = {
         ExecStart = "${cfg.package}/bin/odoo";
+        ExecStartPre = pkgs.writeShellScript "odoo-start-pre.sh" (
+          ''
+          set -euo pipefail
+
+          cd "$STATE_DIRECTORY"
+
+          # Auto-migrate old deployments
+          if [[ -d .local/share/Odoo ]]; then
+            echo "pre-start: migrating state directory from $STATE_DIRECTORY/.local/share/Odoo to $STATE_DIRECTORY/data"
+            mv .local/share/Odoo ./data
+            rmdir .local/share
+            rmdir .local
+          fi
+          ''
+          + (lib.optionalString cfg.autoInit ''
+            echo "pre-start: auto-init"
+            ${cfg.package}/bin/odoo --init=INIT --database=odoo --db_user=odoo --stop-after-init
+          '')
+          + "echo pre-start: OK"
+        );
         DynamicUser = true;
         User = "odoo";
         StateDirectory = "odoo";
         Environment = [
-          "HOME=%S/odoo"
           "ODOO_RC=${cfgFile}"
         ];
-      } // (lib.optionalAttrs cfg.autoInit {
-        ExecStartPre = "${cfg.package}/bin/odoo --init=INIT --database=odoo --db_user=odoo --stop-after-init";
-      });
+      };
     };
 
     services.postgresql = {
