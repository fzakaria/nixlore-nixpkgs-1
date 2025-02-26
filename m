From: =?utf-8?q?L=C3=A9o_Gaspard?= <leo@gaspard.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/26] nixfmt
Date: Wed, 26 Feb 2025 01:38:03 +0000
Message-ID: <385143.patch.7d1a2bf7da1c@nixpkgs.nixlore.dev>
In-Reply-To: <385143@nixpkgs.nixlore.dev>
References: <385143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385143/commits/7d1a2bf7da1cfd60d004f237fdab99bcc8f1f272
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/auto-upgrade.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
index b5177c9355a2..03c40567aacb 100644
--- a/nixos/modules/tasks/auto-upgrade.nix
+++ b/nixos/modules/tasks/auto-upgrade.nix
@@ -9,7 +9,9 @@ let
   cfg = config.system.autoUpgrade;
   nixpkgs-cfg = config.nixpkgs;
   nixos-rebuild = lib.getExe config.system.build.nixos-rebuild;
-  upgradeFlag = lib.optional (cfg.channel == null && cfg.upgrade) (if cfg.upgradeAll then "--upgrade-all" else "--upgrade");
+  upgradeFlag = lib.optional (cfg.channel == null && cfg.upgrade) (
+    if cfg.upgradeAll then "--upgrade-all" else "--upgrade"
+  );
   upgradeScript =
     flags:
     pkgs.writeShellScript "upgrade-channels" ''
