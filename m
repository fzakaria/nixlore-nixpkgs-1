From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nextcloud-notify_push: allow overwriting recommendedProxySettings without mkForce
Date: Wed, 02 Jul 2025 13:12:02 +0000
Message-ID: <421786.patch.c049f1746c5d@nixpkgs.nixlore.dev>
In-Reply-To: <421786@nixpkgs.nixlore.dev>
References: <421786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421786/commits/c049f1746c5dfc2e2e02b8bbab66b6470c783887
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/nextcloud-notify_push.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/nextcloud-notify_push.nix b/nixos/modules/services/web-apps/nextcloud-notify_push.nix
index 2efb73964160..87a516428abc 100644
--- a/nixos/modules/services/web-apps/nextcloud-notify_push.nix
+++ b/nixos/modules/services/web-apps/nextcloud-notify_push.nix
@@ -164,7 +164,7 @@ in
         nginx.virtualHosts.${cfgN.hostName}.locations."^~ /push/" = {
           proxyPass = "http://unix:${cfg.socketPath}";
           proxyWebsockets = true;
-          recommendedProxySettings = true;
+          recommendedProxySettings = lib.mkDefault true;
           extraConfig = # nginx
             ''
               # disable in case it was configured on a higher level
