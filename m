From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 57/64] nixos/nextcloud: tmpfiles.rules -> tmpfiles.settings
Date: Sun, 22 Sep 2024 20:20:14 +0000
Message-ID: <343796.patch.e542fdfb6913@nixpkgs.nixlore.dev>
In-Reply-To: <343796@nixpkgs.nixlore.dev>
References: <343796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343796/commits/e542fdfb69134deea6cf455db2f5b4dc32f0f82f
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/nextcloud.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
index c8c4fe4b4d61..6dea1dd1bbfb 100644
--- a/nixos/modules/services/web-apps/nextcloud.nix
+++ b/nixos/modules/services/web-apps/nextcloud.nix
@@ -911,14 +911,20 @@ in {
         };
       };
 
-      systemd.tmpfiles.rules = map (dir: "d ${dir} 0750 nextcloud nextcloud - -") [
+      systemd.tmpfiles.settings."10-nextcloud" = lib.genAttrs [
         "${cfg.home}"
         "${datadir}/config"
         "${datadir}/data"
         "${cfg.home}/store-apps"
-      ] ++ [
-        "L+ ${datadir}/config/override.config.php - - - - ${overrideConfig}"
-      ];
+      ] (dir: {
+        ${dir}.d = {
+          user = "nextcloud";
+          group = "nextcloud";
+          mode = "0750";
+        };
+      }) // {
+        "${datadir}/config/override.config.php"."L+".argument = overrideConfig;
+      };
 
       systemd.services = {
         # When upgrading the Nextcloud package, Nextcloud can report errors such as
