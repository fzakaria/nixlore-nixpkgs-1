From: "Vivek" <vivek@revankar.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] update caddy service
Date: Tue, 20 Aug 2024 04:04:17 +0000
Message-ID: <335983.patch.fb3b6cd77b20@nixpkgs.nixlore.dev>
In-Reply-To: <335983@nixpkgs.nixlore.dev>
References: <335983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335983/commits/fb3b6cd77b202cad1042876671705736851217f7
X-GitHub-Login: master-hax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-servers/caddy/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/web-servers/caddy/default.nix b/nixos/modules/services/web-servers/caddy/default.nix
index 59c0ab13de19..496705beff7b 100644
--- a/nixos/modules/services/web-servers/caddy/default.nix
+++ b/nixos/modules/services/web-servers/caddy/default.nix
@@ -356,6 +356,7 @@ in
       startLimitIntervalSec = 14400;
       startLimitBurst = 10;
       reloadTriggers = optional cfg.enableReload cfg.configFile;
+      restartTriggers = optional (! cfg.enableReload) cfg.configFile;
 
       serviceConfig = let
         runOptions = ''--config ${configPath} ${optionalString (cfg.adapter != null) "--adapter ${cfg.adapter}"}'';
