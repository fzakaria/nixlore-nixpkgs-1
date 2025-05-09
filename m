From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/darling: drop
Date: Fri, 09 May 2025 23:36:40 +0000
Message-ID: <405727.patch.31bdcff5843e@nixpkgs.nixlore.dev>
In-Reply-To: <405727@nixpkgs.nixlore.dev>
References: <405727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405727/commits/31bdcff5843e30d33eb758334435298a571bd2af
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix      |  1 -
 nixos/modules/programs/darling.nix | 27 ---------------------------
 2 files changed, 28 deletions(-)
 delete mode 100644 nixos/modules/programs/darling.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 073f8ebede1a..d2ac0102a1de 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -186,7 +186,6 @@
   ./programs/corefreq.nix
   ./programs/cpu-energy-meter.nix
   ./programs/criu.nix
-  ./programs/darling.nix
   ./programs/dconf.nix
   ./programs/digitalbitbox/default.nix
   ./programs/direnv.nix
diff --git a/nixos/modules/programs/darling.nix b/nixos/modules/programs/darling.nix
deleted file mode 100644
index fc9a56e1165b..000000000000
--- a/nixos/modules/programs/darling.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{
-  config,
-  lib,
-  pkgs,
-  ...
-}:
-
-let
-  cfg = config.programs.darling;
-in
-{
-  options = {
-    programs.darling = {
-      enable = lib.mkEnableOption "Darling, a Darwin/macOS compatibility layer for Linux";
-      package = lib.mkPackageOption pkgs "darling" { };
-    };
-  };
-
-  config = lib.mkIf cfg.enable {
-    security.wrappers.darling = {
-      source = lib.getExe cfg.package;
-      owner = "root";
-      group = "root";
-      setuid = true;
-    };
-  };
-}
