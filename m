From: "Sirio Balmelli" <sirio@b-ad.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] modules/odoo: add autoInitExtraFlags
Date: Tue, 16 Jul 2024 19:57:00 +0000
Message-ID: <327729.patch.85761ade56b0@nixpkgs.nixlore.dev>
In-Reply-To: <327729@nixpkgs.nixlore.dev>
References: <327729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327729/commits/85761ade56b0a99bee38cccb5c05f83077ab7521
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allow module user to specify additional flags to be passed on autoInit

Signed-off-by: Sirio Balmelli <sirio@b-ad.ch>
---
 nixos/modules/services/finance/odoo.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/finance/odoo.nix b/nixos/modules/services/finance/odoo.nix
index 6185695288d9..074617d35e3d 100644
--- a/nixos/modules/services/finance/odoo.nix
+++ b/nixos/modules/services/finance/odoo.nix
@@ -22,6 +22,15 @@ in
 
       autoInit = mkEnableOption "automatically initialize the DB";
 
+      autoInitExtraFlags = mkOption {
+        type = with types; listOf str;
+        default = [ ];
+        example = literalExpression /*nix*/ ''
+          [ "--without-demo=all" ]
+        '';
+        description = "Extra flags passed to odoo when run for the first time by autoInit";
+      };
+
       settings = mkOption {
         type = format.type;
         default = {};
@@ -128,7 +137,7 @@ in
           echo "pre-start: auto-init"
           INITIALIZED="${cfg.settings.options.data_dir}/.odoo.initialized"
           if [ ! -e "$INITIALIZED" ]; then
-            ${cfg.package}/bin/odoo  --init=INIT --database=odoo --db_user=odoo --stop-after-init
+            ${cfg.package}/bin/odoo  --init=INIT --database=odoo --db_user=odoo --stop-after-init ${concatStringsSep " " cfg.autoInitExtraFlags}
             touch "$INITIALIZED"
           fi
           '')
