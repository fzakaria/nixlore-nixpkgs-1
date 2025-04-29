From: "Alexander Sieg" <alex@xanderio.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/snipe-it: clear and rebuild caches on startup
Date: Tue, 29 Apr 2025 19:36:59 +0000
Message-ID: <402884.patch.a58970046706@nixpkgs.nixlore.dev>
In-Reply-To: <402884@nixpkgs.nixlore.dev>
References: <402884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402884/commits/a589700467065f86f8b82a2a70404ab458367bf8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5205c8b5ca282fb365821e540cec01cff562c90a)
---
 nixos/modules/services/web-apps/snipe-it.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/snipe-it.nix b/nixos/modules/services/web-apps/snipe-it.nix
index 0b780174068d..66e1e1266881 100644
--- a/nixos/modules/services/web-apps/snipe-it.nix
+++ b/nixos/modules/services/web-apps/snipe-it.nix
@@ -509,8 +509,9 @@ in
               sed -i 's/APP_KEY=/APP_KEY=base64:/' "${cfg.dataDir}/.env"
           fi
 
-          # purge cache
-          rm "${cfg.dataDir}"/bootstrap/cache/*.php || true
+          # pruge and rebuild caches
+          ${lib.getExe artisan} optimize:clear
+          ${lib.getExe artisan} optimize
 
           # migrate db
           ${lib.getExe artisan} migrate --force
