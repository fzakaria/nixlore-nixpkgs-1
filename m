From: "Sirio Balmelli" <sirio@b-ad.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] modules/odoo: execute autoInit only once
Date: Tue, 16 Jul 2024 19:56:59 +0000
Message-ID: <327729.patch.67bcb287eccb@nixpkgs.nixlore.dev>
In-Reply-To: <327729@nixpkgs.nixlore.dev>
References: <327729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327729/commits/67bcb287eccb779f9a3fd9540f480a6671a6217e
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sirio Balmelli <sirio@b-ad.ch>
---
 nixos/modules/services/finance/odoo.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/finance/odoo.nix b/nixos/modules/services/finance/odoo.nix
index 6bb8d4d71422..6185695288d9 100644
--- a/nixos/modules/services/finance/odoo.nix
+++ b/nixos/modules/services/finance/odoo.nix
@@ -123,9 +123,14 @@ in
             rmdir .local
           fi
           ''
-          + (lib.optionalString cfg.autoInit ''
-            echo "pre-start: auto-init"
-            ${cfg.package}/bin/odoo --init=INIT --database=odoo --db_user=odoo --stop-after-init
+          + (lib.optionalString cfg.autoInit
+          ''
+          echo "pre-start: auto-init"
+          INITIALIZED="${cfg.settings.options.data_dir}/.odoo.initialized"
+          if [ ! -e "$INITIALIZED" ]; then
+            ${cfg.package}/bin/odoo  --init=INIT --database=odoo --db_user=odoo --stop-after-init
+            touch "$INITIALIZED"
+          fi
           '')
           + "echo pre-start: OK"
         );
