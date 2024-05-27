From: =?utf-8?q?=C3=89tienne_Simon?= <esimon@esimon.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/hardware/printers: fix overquotes ppdOptions
Date: Mon, 27 May 2024 17:09:00 +0000
Message-ID: <315142.patch.8f782cf21649@nixpkgs.nixlore.dev>
In-Reply-To: <315142@nixpkgs.nixlore.dev>
References: <315142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315142/commits/8f782cf2164933210a957db6a033b2cd8e5f3dc9
X-GitHub-Login: ejls
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ppdOptions are already quoted by lib.cli.toGNUCommandLineShell.
---
 nixos/modules/hardware/printers.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/hardware/printers.nix b/nixos/modules/hardware/printers.nix
index de2f84d4831b..ace900d88586 100644
--- a/nixos/modules/hardware/printers.nix
+++ b/nixos/modules/hardware/printers.nix
@@ -13,7 +13,7 @@ let
     } // optionalAttrs (p.description != null) {
       D = p.description;
     } // optionalAttrs (p.ppdOptions != {}) {
-      o = mapAttrsToList (name: value: "'${name}'='${value}'") p.ppdOptions;
+      o = mapAttrsToList (name: value: "${name}=${value}") p.ppdOptions;
     });
   in ''
     ${pkgs.cups}/bin/lpadmin ${args} -E
