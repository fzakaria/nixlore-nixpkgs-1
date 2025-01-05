From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/hardware.pcmcia: Fix passthru.function usage
Date: Sun, 05 Jan 2025 04:57:12 +0000
Message-ID: <371060.patch.f8c83f45ccdc@nixpkgs.nixlore.dev>
In-Reply-To: <371060@nixpkgs.nixlore.dev>
References: <371060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371060/commits/f8c83f45ccdcc619c4731cf30fac8e10b6dacdaf
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

passthru.function is not existent, instead use overrideAttrs which has
almost the intended functionality. It triggers a rebuild, which
_should_ be fine for this package.

(cherry picked from commit e9d9adb73f1a70894f27bb4750fe98089ac87c24)
---
 nixos/modules/hardware/pcmcia.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/hardware/pcmcia.nix b/nixos/modules/hardware/pcmcia.nix
index 45022f6c124b..9f289b029463 100644
--- a/nixos/modules/hardware/pcmcia.nix
+++ b/nixos/modules/hardware/pcmcia.nix
@@ -5,7 +5,7 @@
   ...
 }:
 let
-  pcmciaUtils = pkgs.pcmciaUtils.passthru.function {
+  pcmciaUtils = pkgs.pcmciaUtils.overrideAttrs {
     inherit (config.hardware.pcmcia) firmware config;
   };
 in
