From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] nixos/odoo: use env vars to configure Odoo
Date: Tue, 16 Jul 2024 19:56:56 +0000
Message-ID: <327729.patch.750f1478fcbf@nixpkgs.nixlore.dev>
In-Reply-To: <327729@nixpkgs.nixlore.dev>
References: <327729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327729/commits/750f1478fcbf20054b867ac2281bfc912768915a
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows running multiple commands with the same settings.
---
 nixos/modules/services/finance/odoo.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/finance/odoo.nix b/nixos/modules/services/finance/odoo.nix
index 45fb9c7c2397..6b7682c83cfe 100644
--- a/nixos/modules/services/finance/odoo.nix
+++ b/nixos/modules/services/finance/odoo.nix
@@ -85,7 +85,9 @@ in
 
     services.odoo.settings.options = {
       proxy_mode = cfg.domain != null;
-    };
+    } // (lib.optionalAttrs (cfg.addons != []) {
+      addons_path = concatMapStringsSep "," escapeShellArg cfg.addons;
+    });
 
     users.users.odoo = {
       isSystemUser = true;
@@ -101,12 +103,16 @@ in
       path = [ config.services.postgresql.package ];
 
       requires = [ "postgresql.service" ];
-      script = "HOME=$STATE_DIRECTORY ${cfg.package}/bin/odoo ${optionalString (cfg.addons != []) "--addons-path=${concatMapStringsSep "," escapeShellArg cfg.addons}"} -c ${cfgFile}";
 
       serviceConfig = {
+        ExecStart = "${cfg.package}/bin/odoo";
         DynamicUser = true;
         User = "odoo";
         StateDirectory = "odoo";
+        Environment = [
+          "HOME=%S/odoo"
+          "ODOO_RC=${cfgFile}"
+        ];
       };
     };
 
