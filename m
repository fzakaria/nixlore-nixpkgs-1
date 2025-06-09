From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nix-{gc,optimise}: do not start when switching
Date: Mon, 09 Jun 2025 14:32:04 +0000
Message-ID: <415324.patch.e9efb4240e3c@nixpkgs.nixlore.dev>
In-Reply-To: <415324@nixpkgs.nixlore.dev>
References: <415324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415324/commits/e9efb4240e3ca7b56b2ebeded8980128e192fe1c
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sizhe Zhao <prc.zhao@outlook.com>
---
 nixos/modules/services/misc/nix-gc.nix       | 2 ++
 nixos/modules/services/misc/nix-optimise.nix | 2 ++
 2 files changed, 4 insertions(+)

diff --git a/nixos/modules/services/misc/nix-gc.nix b/nixos/modules/services/misc/nix-gc.nix
index 034b044fbafe..d2a7f0bf433e 100644
--- a/nixos/modules/services/misc/nix-gc.nix
+++ b/nixos/modules/services/misc/nix-gc.nix
@@ -88,6 +88,8 @@ in
       script = "exec ${config.nix.package.out}/bin/nix-collect-garbage ${cfg.options}";
       serviceConfig.Type = "oneshot";
       startAt = lib.optionals cfg.automatic cfg.dates;
+      # do not start and delay when switching
+      restartIfChanged = false;
     };
 
     systemd.timers.nix-gc = lib.mkIf cfg.automatic {
diff --git a/nixos/modules/services/misc/nix-optimise.nix b/nixos/modules/services/misc/nix-optimise.nix
index 3581b95ce18a..ad12e9a83d2f 100644
--- a/nixos/modules/services/misc/nix-optimise.nix
+++ b/nixos/modules/services/misc/nix-optimise.nix
@@ -69,6 +69,8 @@ in
         unitConfig.ConditionPathIsReadWrite = "/nix/var/nix/daemon-socket";
         serviceConfig.ExecStart = "${config.nix.package}/bin/nix-store --optimise";
         startAt = lib.optionals cfg.automatic cfg.dates;
+        # do not start and delay when switching
+        restartIfChanged = false;
       };
 
       timers.nix-optimise = lib.mkIf cfg.automatic {
