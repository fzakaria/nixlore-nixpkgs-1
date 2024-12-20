From: "Savyasachee Jha" <genghizkhan91@hawkradius.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/firefly-iii: Improved cache clearing
Date: Fri, 20 Dec 2024 18:13:21 +0000
Message-ID: <366888.patch.3a0096551c72@nixpkgs.nixlore.dev>
In-Reply-To: <366888@nixpkgs.nixlore.dev>
References: <366888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366888/commits/3a0096551c7293d0922c12ea5155b0044e2111d1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 51bed7030fea8f3242a05e0d7f385152e7740d64)
---
 nixos/modules/services/web-apps/firefly-iii.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/web-apps/firefly-iii.nix b/nixos/modules/services/web-apps/firefly-iii.nix
index bc1fcdfc9c0f..30c4ea91a197 100644
--- a/nixos/modules/services/web-apps/firefly-iii.nix
+++ b/nixos/modules/services/web-apps/firefly-iii.nix
@@ -31,6 +31,7 @@ let
     ${lib.optionalString (
       cfg.settings.DB_CONNECTION == "sqlite"
     ) "touch ${cfg.dataDir}/storage/database/database.sqlite"}
+    ${artisan} optimize:clear
     rm ${cfg.dataDir}/cache/*.php
     ${artisan} package:discover
     ${artisan} firefly-iii:upgrade-database
@@ -318,6 +319,7 @@ in
       } // commonServiceConfig;
       unitConfig.JoinsNamespaceOf = "phpfpm-firefly-iii.service";
       restartTriggers = [ cfg.package ];
+      partOf = [ "phpfpm-firefly-iii.service" ];
     };
 
     systemd.services.firefly-iii-cron = {
