From: "Savyasachee Jha" <genghizkhan91@hawkradius.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/firefly-iii-data-importer: Changes to clear cache more consistently upon updates
Date: Sun, 01 Dec 2024 08:00:09 +0000
Message-ID: <360700.patch.30d95a87b7b4@nixpkgs.nixlore.dev>
In-Reply-To: <360700@nixpkgs.nixlore.dev>
References: <360700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360700/commits/30d95a87b7b4c90460dbc454aa099dc490e81c31
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 167c90ca01bafc3df57011ef099d3779f2ab6478)
---
 nixos/modules/services/web-apps/firefly-iii-data-importer.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/firefly-iii-data-importer.nix b/nixos/modules/services/web-apps/firefly-iii-data-importer.nix
index 5d1712a506d8..cbf089ce2fb7 100644
--- a/nixos/modules/services/web-apps/firefly-iii-data-importer.nix
+++ b/nixos/modules/services/web-apps/firefly-iii-data-importer.nix
@@ -29,7 +29,7 @@ let
     )}
     set +a
     ${artisan} package:discover
-    ${artisan} cache:clear
+    rm ${cfg.dataDir}/cache/*.php
     ${artisan} config:cache
   '';
 
