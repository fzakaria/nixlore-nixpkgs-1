From: "Alexander Foremny" <aforemny@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/xpra: fix service failing to start
Date: Wed, 10 Jan 2024 05:38:42 +0000
Message-ID: <279974.patch.6e686880e9cf@nixpkgs.nixlore.dev>
In-Reply-To: <279974@nixpkgs.nixlore.dev>
References: <279974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279974/commits/6e686880e9cf7320eb9b62cfe6f6035558bcba6c
X-GitHub-Login: aforemny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #180435
---
 nixos/modules/services/x11/display-managers/xpra.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/x11/display-managers/xpra.nix b/nixos/modules/services/x11/display-managers/xpra.nix
index 0861530f21e8..44f8bc88c20e 100644
--- a/nixos/modules/services/x11/display-managers/xpra.nix
+++ b/nixos/modules/services/x11/display-managers/xpra.nix
@@ -241,7 +241,7 @@ in
         --pulseaudio=no \
         ${optionalString (cfg.pulseaudio) "--sound-source=pulse"} \
         --socket-dirs=/run/xpra \
-        --xvfb="xpra_Xdummy ${concatStringsSep " " dmcfg.xserverArgs}" \
+        --xvfb="${pkgs.xorg.xorgserver}/bin/Xorg ${concatStringsSep " " dmcfg.xserverArgs}" \
         ${optionalString (cfg.bindTcp != null) "--bind-tcp=${cfg.bindTcp}"} \
         --auth=${cfg.auth} \
         ${concatStringsSep " " cfg.extraOptions}
