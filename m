From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 003/100] nixos/darling: drop
Date: Wed, 14 May 2025 10:23:06 +0000
Message-ID: <406990.patch.2378cd119b90@nixpkgs.nixlore.dev>
In-Reply-To: <406990@nixpkgs.nixlore.dev>
References: <406990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406990/commits/2378cd119b9044768381d8c9d267132a2d8c8149
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix      |  1 -
 nixos/modules/programs/darling.nix | 27 ---------------------------
 2 files changed, 28 deletions(-)
 delete mode 100644 nixos/modules/programs/darling.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index b0078c57335c..c674574c0a69 100644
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
