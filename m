From: "Valentin Conrad" <nivadis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] set $PATH for nextcloud-cron to same value as phpfpm
Date: Mon, 18 Nov 2024 15:20:34 +0000
Message-ID: <356988.patch.317f2f4a6023@nixpkgs.nixlore.dev>
In-Reply-To: <356988@nixpkgs.nixlore.dev>
References: <356988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356988/commits/317f2f4a6023cfae0e3c2694b554195a079ddac1
X-GitHub-Login: nivadis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

set $PATH for cron

usecase: https://apps.nextcloud.com/apps/workflow_script uses sh without absolte path
---
 nixos/modules/services/web-apps/nextcloud.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
index 8cb4b4c439f9..0a35dab6e2f6 100644
--- a/nixos/modules/services/web-apps/nextcloud.nix
+++ b/nixos/modules/services/web-apps/nextcloud.nix
@@ -1030,6 +1030,7 @@ in {
         nextcloud-cron = {
           after = [ "nextcloud-setup.service" ];
           environment.NEXTCLOUD_CONFIG_DIR = "${datadir}/config";
+          environment.PATH = "/run/wrappers/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin:/usr/bin:/bin";
           serviceConfig = {
             Type = "exec";
             User = "nextcloud";
