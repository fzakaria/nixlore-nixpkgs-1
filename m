From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/simplesamlphp: don't configure empty options
Date: Sat, 04 Jan 2025 03:09:16 +0000
Message-ID: <370787.patch.c29005557142@nixpkgs.nixlore.dev>
In-Reply-To: <370787@nixpkgs.nixlore.dev>
References: <370787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370787/commits/c290055571428a1015b135d89bce86ffe13837a9
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pollutes options. ... .definitionsWithLocations
---
 nixos/modules/services/web-apps/simplesamlphp.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/simplesamlphp.nix b/nixos/modules/services/web-apps/simplesamlphp.nix
index e970266fc17d..46d8b69a174b 100644
--- a/nixos/modules/services/web-apps/simplesamlphp.nix
+++ b/nixos/modules/services/web-apps/simplesamlphp.nix
@@ -97,7 +97,7 @@ in
       description = "Instances of SimpleSAMLphp. This module is designed to work with already existing PHP-FPM pool and NGINX virtualHost.";
     };
 
-  config = {
+  config = lib.mkIf (cfg != { }) {
     services.phpfpm.pools = lib.mapAttrs' (
       phpfpmName: opts:
       lib.nameValuePair opts.phpfpmPool { phpEnv.SIMPLESAMLPHP_CONFIG_DIR = "${generateConfig opts}"; }
