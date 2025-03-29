From: "fredrikr79" <fredrikrobertsen7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/php-fpm: enable systemd watchdog
Date: Sat, 29 Mar 2025 22:04:06 +0000
Message-ID: <394441.patch.8c13f3d7ff8b@nixpkgs.nixlore.dev>
In-Reply-To: <394441@nixpkgs.nixlore.dev>
References: <394441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394441/commits/8c13f3d7ff8b6cc473e8ed27313b013651f6d56b
X-GitHub-Login: fredrikr79
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-servers/phpfpm/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/web-servers/phpfpm/default.nix b/nixos/modules/services/web-servers/phpfpm/default.nix
index 6bfc010bb463..34845589fabe 100644
--- a/nixos/modules/services/web-servers/phpfpm/default.nix
+++ b/nixos/modules/services/web-servers/phpfpm/default.nix
@@ -302,6 +302,7 @@ in
             RuntimeDirectory = "phpfpm";
             RuntimeDirectoryPreserve = true; # Relevant when multiple processes are running
             Restart = "always";
+            WatchdogSec = 15;
           };
       }
     ) cfg.pools;
