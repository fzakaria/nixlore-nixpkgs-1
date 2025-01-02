From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/kmonad: remove unnecessary cli flag --input
Date: Thu, 02 Jan 2025 23:23:18 +0000
Message-ID: <370420.patch.cca8a5caa28f@nixpkgs.nixlore.dev>
In-Reply-To: <370420@nixpkgs.nixlore.dev>
References: <370420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370420/commits/cca8a5caa28fb35b31ba33277677c6d86fc23940
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

input has already been set in the config file.

(cherry picked from commit ed3f112a0e6bafe629f602fd7b1e313ed1a57ad6)
---
 nixos/modules/services/hardware/kmonad.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/modules/services/hardware/kmonad.nix b/nixos/modules/services/hardware/kmonad.nix
index 363a8e702874..bce5869862a0 100644
--- a/nixos/modules/services/hardware/kmonad.nix
+++ b/nixos/modules/services/hardware/kmonad.nix
@@ -122,8 +122,6 @@ let
       cmd =
         [
           (lib.getExe cfg.package)
-          "--input"
-          ''device-file "${keyboard.device}"''
         ]
         ++ cfg.extraArgs
         ++ [ "${mkCfg keyboard}" ];
