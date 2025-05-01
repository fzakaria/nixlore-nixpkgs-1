From: "TheSola10" <me@thesola.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nextcloud: Use require_once to load override.config.php
Date: Thu, 01 May 2025 20:42:18 +0000
Message-ID: <403434.patch.afde9c7aeef4@nixpkgs.nixlore.dev>
In-Reply-To: <403434@nixpkgs.nixlore.dev>
References: <403434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403434/commits/afde9c7aeef4840fdcb64b63031f9f8ee2d9bb71
X-GitHub-Login: Thesola10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Addresses a peculiar bug I encountered where certain apps would fail to
load and log 'Cannot redeclare nix_read_secret()'.

Even if I haven't found the root cause, this error makes a valid point
as we cannot control how many times Nextcloud tries to load config.php
in a single page load. This solution is more robust than the bare
symbolic link.
---
 nixos/modules/services/web-apps/nextcloud.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
index 5f34d74cd71f..620b6f568a7d 100644
--- a/nixos/modules/services/web-apps/nextcloud.nix
+++ b/nixos/modules/services/web-apps/nextcloud.nix
@@ -1101,7 +1101,7 @@ in
           "${cfg.home}/store-apps"
         ]
         ++ [
-          "L+ ${datadir}/config/override.config.php - - - - ${overrideConfig}"
+          "f+ ${datadir}/config/override.config.php 0440 nextcloud nextcloud - <?php require_once('${overrideConfig}');"
         ];
 
       services.nextcloud.finalPackage = webroot;
