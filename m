From: "Sven Slootweg" <admin@cryto.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fix Caddy module docs for new root syntax
Date: Fri, 19 Jul 2024 14:04:37 +0000
Message-ID: <328444.patch.00374906e8c9@nixpkgs.nixlore.dev>
In-Reply-To: <328444@nixpkgs.nixlore.dev>
References: <328444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328444/commits/00374906e8c90d325ee3a152ac5ab2a6fc0c6c56
X-GitHub-Login: joepie91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Old syntax no longer works; `root` now takes two arguments. Updated example in module documentation to reflect this.
---
 nixos/modules/services/web-servers/caddy/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-servers/caddy/default.nix b/nixos/modules/services/web-servers/caddy/default.nix
index 064a0c71b586..f93cd08a712a 100644
--- a/nixos/modules/services/web-servers/caddy/default.nix
+++ b/nixos/modules/services/web-servers/caddy/default.nix
@@ -242,7 +242,7 @@ in
             serverAliases = [ "www.hydra.example.com" ];
             extraConfig = '''
               encode gzip
-              root /srv/http
+              root * /srv/http
             ''';
           };
         };
