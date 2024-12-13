From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nextcloud-notify_push: turn off keepalive_timeout, proxy_buffering
Date: Fri, 13 Dec 2024 14:38:13 +0000
Message-ID: <364937.patch.b43f31e53ad9@nixpkgs.nixlore.dev>
In-Reply-To: <364937@nixpkgs.nixlore.dev>
References: <364937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364937/commits/b43f31e53ad9a5295e700ef7f5ccb759b3ecfd0f
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a safe guard in case it was configured in a higher level as
otherwise notify_push would break.
---
 nixos/modules/services/web-apps/nextcloud-notify_push.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/modules/services/web-apps/nextcloud-notify_push.nix b/nixos/modules/services/web-apps/nextcloud-notify_push.nix
index f7ad98e16d33..e18c24706430 100644
--- a/nixos/modules/services/web-apps/nextcloud-notify_push.nix
+++ b/nixos/modules/services/web-apps/nextcloud-notify_push.nix
@@ -143,6 +143,12 @@ in
           proxyPass = "http://unix:${cfg.socketPath}";
           proxyWebsockets = true;
           recommendedProxySettings = true;
+          extraConfig = # nginx
+            ''
+              # disable in case it was configured on a higher level
+              keepalive_timeout 0;
+              proxy_buffering off;
+            '';
         };
       }
 
