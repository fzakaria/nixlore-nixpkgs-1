From: "Enno Richter" <enno@nerdworks.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/oauth2-proxy: prevent redirect loop when running on single domain
Date: Tue, 18 Jun 2024 09:26:29 +0000
Message-ID: <320729.patch.7347016d21ad@nixpkgs.nixlore.dev>
In-Reply-To: <320729@nixpkgs.nixlore.dev>
References: <320729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320729/commits/7347016d21ad9201400e8ad7d336daf5e1bbbf3e
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b32992089fd64fcde11b395ddaf89baefdfe4cf5)
---
 nixos/modules/services/security/oauth2-proxy-nginx.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/security/oauth2-proxy-nginx.nix b/nixos/modules/services/security/oauth2-proxy-nginx.nix
index 44bf56233e95..2dffeb993803 100644
--- a/nixos/modules/services/security/oauth2-proxy-nginx.nix
+++ b/nixos/modules/services/security/oauth2-proxy-nginx.nix
@@ -73,6 +73,7 @@ in
       virtualHosts.${cfg.domain}.locations."/oauth2/" = {
         proxyPass = cfg.proxy;
         extraConfig = ''
+          auth_request off;
           proxy_set_header X-Scheme                $scheme;
           proxy_set_header X-Auth-Request-Redirect $scheme://$host$request_uri;
         '';
