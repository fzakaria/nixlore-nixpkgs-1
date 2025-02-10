From: "6543" <6543@obermui.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/services.caddy: add comments why we use adapt and not validate
Date: Mon, 10 Feb 2025 13:14:02 +0000
Message-ID: <380894.patch.ad8ff68950e7@nixpkgs.nixlore.dev>
In-Reply-To: <380894@nixpkgs.nixlore.dev>
References: <380894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380894/commits/ad8ff68950e7228f02c853d26233b6fa5a3b929f
X-GitHub-Login: 6543
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-servers/caddy/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/web-servers/caddy/default.nix b/nixos/modules/services/web-servers/caddy/default.nix
index c79fdb4059db..6e1df3b958f7 100644
--- a/nixos/modules/services/web-servers/caddy/default.nix
+++ b/nixos/modules/services/web-servers/caddy/default.nix
@@ -60,6 +60,8 @@ let
               cp --no-preserve=mode ${Caddyfile}/Caddyfile $out/Caddyfile
               caddy fmt --overwrite $out/Caddyfile
               ${lib.optionalString cfg.validateConfigFile ''
+                # 'validate' cannot be used for validation, due to log location access
+                # See https://github.com/caddyserver/caddy/issues/6788
                 caddy adapt --adapter caddyfile --config $out/Caddyfile
               ''}
             '';
