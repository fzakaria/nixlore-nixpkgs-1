From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/ups: change upsmon option type from str to enum
Date: Thu, 22 Aug 2024 19:10:18 +0000
Message-ID: <336599.patch.1edbc4fa0dc6@nixpkgs.nixlore.dev>
In-Reply-To: <336599@nixpkgs.nixlore.dev>
References: <336599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336599/commits/1edbc4fa0dc6ea6b09201c731b4759ee91af32b5
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to `man upsd.users`, the option is 'either set to "primary" or
"secondary"'.
---
 nixos/modules/services/monitoring/ups.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/ups.nix b/nixos/modules/services/monitoring/ups.nix
index 359cb9085fcf..b86e93a661ca 100644
--- a/nixos/modules/services/monitoring/ups.nix
+++ b/nixos/modules/services/monitoring/ups.nix
@@ -366,7 +366,7 @@ let
       };
 
       upsmon = mkOption {
-        type = with types; nullOr str;
+        type = with types; nullOr (enum [ "primary" "secondary" ]);
         default = null;
         description = ''
           Add the necessary actions for a upsmon process to work.
