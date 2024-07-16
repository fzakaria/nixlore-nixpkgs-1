From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] nixos/odoo: add autoInit option
Date: Tue, 16 Jul 2024 19:56:57 +0000
Message-ID: <327729.patch.c570314635ab@nixpkgs.nixlore.dev>
In-Reply-To: <327729@nixpkgs.nixlore.dev>
References: <327729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327729/commits/c570314635abd5ce5be952d5992d5fae7d9910e1
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When enabled, Odoo will automatically initialize the database on
startup.
---
 nixos/modules/services/finance/odoo.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/finance/odoo.nix b/nixos/modules/services/finance/odoo.nix
index 6b7682c83cfe..819d1a60ef81 100644
--- a/nixos/modules/services/finance/odoo.nix
+++ b/nixos/modules/services/finance/odoo.nix
@@ -20,6 +20,8 @@ in
         description = "Odoo addons.";
       };
 
+      autoInit = mkEnableOption "automatically initialize the DB";
+
       settings = mkOption {
         type = format.type;
         default = {};
@@ -113,7 +115,9 @@ in
           "HOME=%S/odoo"
           "ODOO_RC=${cfgFile}"
         ];
-      };
+      } // (lib.optionalAttrs cfg.autoInit {
+        ExecStartPre = "${cfg.package}/bin/odoo --init=INIT --database=odoo --db_user=odoo --stop-after-init";
+      });
     };
 
     services.postgresql = {
