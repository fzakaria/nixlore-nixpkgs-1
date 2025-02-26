From: =?utf-8?q?L=C3=A9o_Gaspard?= <leo@gaspard.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/26] use pkgs.path
Date: Wed, 26 Feb 2025 01:38:08 +0000
Message-ID: <385143.patch.dd416fed4ced@nixpkgs.nixlore.dev>
In-Reply-To: <385143@nixpkgs.nixlore.dev>
References: <385143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385143/commits/dd416fed4cedeb662e932cf333fae9447fa12f4f
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/auto-upgrade.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
index c9bd59a2b24e..da695c6f5707 100644
--- a/nixos/modules/tasks/auto-upgrade.nix
+++ b/nixos/modules/tasks/auto-upgrade.nix
@@ -1,7 +1,6 @@
 {
   config,
   lib,
-  modulesPath,
   pkgs,
   ...
 }:
@@ -9,6 +8,7 @@ let
   cfg = config.system.autoUpgrade;
   nixpkgs-cfg = config.nixpkgs;
   nixos-rebuild = lib.getExe config.system.build.nixos-rebuild;
+  outerNixpkgsPath = pkgs.path;
   upgradeFlag = lib.optional (cfg.channel == null && cfg.upgrade) (
     if cfg.upgradeAll then "--upgrade-all" else "--upgrade"
   );
@@ -332,7 +332,7 @@ in
             {
               # Options for the end-user for configuring
               options.defaultPath = lib.mkOption {
-                default = modulesPath + "/../..";
+                default = outerNixpkgsPath;
                 defaultText = lib.literalMD "Path of the nixpkgs evaluation the auto-upgrade module is part of";
                 description = "Default path to use for the nixpkgs";
                 type = lib.types.path;
