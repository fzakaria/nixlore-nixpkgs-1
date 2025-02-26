From: =?utf-8?q?L=C3=A9o_Gaspard?= <leo@gaspard.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/26] symlink instead of copying out of the store, to keep the gc root alive when a rollback is needed
Date: Wed, 26 Feb 2025 01:37:56 +0000
Message-ID: <385143.patch.649744524010@nixpkgs.nixlore.dev>
In-Reply-To: <385143@nixpkgs.nixlore.dev>
References: <385143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385143/commits/649744524010be177d7085170746c6dd13a10f39
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/auto-upgrade.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
index e3614dcf6633..65aeea1780ec 100644
--- a/nixos/modules/tasks/auto-upgrade.nix
+++ b/nixos/modules/tasks/auto-upgrade.nix
@@ -42,7 +42,7 @@ let
         # There is no overlay nor configuration in the imports below.
         # This is expected, as it evaluates the nixos configuration in exactly
         # the same way as `nixos-rebuild` would have.
-        cp -f ${file} ${file}.old || true
+        cp -df ${file} ${file}.old || true
         ${lib.getExe' config.nix.package "nix-build"} \
           -E '(import <nixpkgs/nixos> {})
           .config.system.autoUpgrade.desync
@@ -407,6 +407,8 @@ in
 
               # Internal options and configuration, to make this work
               options.desyncUpgradeScript = lib.mkOption {
+                # Derivation called to upgrade the desync files.
+                # `$out` will be symlinked from `/var/lib/nixos/desyncs/${name}.nix by the `upgradeScript`
                 readOnly = true;
                 internal = true;
                 visible = false;
@@ -418,6 +420,8 @@ in
               };
 
               options.upgradeFailedScript = lib.mkOption {
+                # Derivation called when the latest upgrade failed.
+                # `$out` will be symlinked from `/var/lib/nixos/desyncs/${name}.nix by the `upgradeScript`
                 readOnly = true;
                 internal = true;
                 visible = false;
