From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nextcloud-notify_push: add nextcloud-setup
Date: Sat, 22 Mar 2025 23:27:22 +0000
Message-ID: <392226.patch.72b974276833@nixpkgs.nixlore.dev>
In-Reply-To: <392226@nixpkgs.nixlore.dev>
References: <392226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392226/commits/72b97427683370e424572e5ca68c8f7f1dfc8754
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

without it notify might start to early and then fail 5 times before
nextcloud is even ready.
---
 nixos/modules/services/web-apps/nextcloud-notify_push.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/web-apps/nextcloud-notify_push.nix b/nixos/modules/services/web-apps/nextcloud-notify_push.nix
index 1246a6e6394c..2efb73964160 100644
--- a/nixos/modules/services/web-apps/nextcloud-notify_push.nix
+++ b/nixos/modules/services/web-apps/nextcloud-notify_push.nix
@@ -83,9 +83,13 @@ in
         description = "Push daemon for Nextcloud clients";
         documentation = [ "https://github.com/nextcloud/notify_push" ];
         after = [
+          "nextcloud-setup.service"
           "phpfpm-nextcloud.service"
           "redis-nextcloud.service"
         ];
+        requires = [
+          "nextcloud-setup.service"
+        ];
         wantedBy = [ "multi-user.target" ];
         environment = {
           NEXTCLOUD_URL = cfg.nextcloudUrl;
