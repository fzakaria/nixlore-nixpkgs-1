From: "May" <may@theghostsip.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nextcloud: allow install when config.php is empty
Date: Thu, 04 Jan 2024 10:11:51 +0000
Message-ID: <278669.patch.1936ca4dae4f@nixpkgs.nixlore.dev>
In-Reply-To: <278669@nixpkgs.nixlore.dev>
References: <278669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278669/commits/1936ca4dae4fefa5775f85b2b523ede7d74b6c59
X-GitHub-Login: marrobHD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`-e` checks for file existence, `-s` checks if the file is not empty. `-s` also covers `-e`.
---
 nixos/modules/services/web-apps/nextcloud.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
index 50d4d7ce4a1a..567a09ecf45b 100644
--- a/nixos/modules/services/web-apps/nextcloud.nix
+++ b/nixos/modules/services/web-apps/nextcloud.nix
@@ -996,7 +996,7 @@ in {
             ln -sf ${overrideConfig} ${datadir}/config/override.config.php
 
             # Do not install if already installed
-            if [[ ! -e ${datadir}/config/config.php ]]; then
+            if [[ ! -s ${datadir}/config/config.php ]]; then
               ${occInstallCmd}
             fi
 
