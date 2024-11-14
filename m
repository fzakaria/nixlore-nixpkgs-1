From: "Savyasachee Jha" <genghizkhan91@hawkradius.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/firefly-iii-data-importer: Changes to clear cache more consistently upon updates
Date: Thu, 14 Nov 2024 07:23:07 +0000
Message-ID: <355838.patch.167c90ca01ba@nixpkgs.nixlore.dev>
In-Reply-To: <355838@nixpkgs.nixlore.dev>
References: <355838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355838/commits/167c90ca01bafc3df57011ef099d3779f2ab6478
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
 
