From: =?utf-8?q?L=C3=A9o_Gaspard?= <leo@gaspard.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/26] fix mistake in merge resolution
Date: Wed, 26 Feb 2025 01:38:09 +0000
Message-ID: <385143.patch.e72f51d0e755@nixpkgs.nixlore.dev>
In-Reply-To: <385143@nixpkgs.nixlore.dev>
References: <385143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385143/commits/e72f51d0e755b56a4db2b51919ae9d03bd3c0396
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/auto-upgrade.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
index da695c6f5707..ae5e14cbea94 100644
--- a/nixos/modules/tasks/auto-upgrade.nix
+++ b/nixos/modules/tasks/auto-upgrade.nix
@@ -9,7 +9,7 @@ let
   nixpkgs-cfg = config.nixpkgs;
   nixos-rebuild = lib.getExe config.system.build.nixos-rebuild;
   outerNixpkgsPath = pkgs.path;
-  upgradeFlag = lib.optional (cfg.channel == null && cfg.upgrade) (
+  upgradeFlag = lib.optionalString (cfg.channel == null && cfg.upgrade) (
     if cfg.upgradeAll then "--upgrade-all" else "--upgrade"
   );
   upgradeScript =
