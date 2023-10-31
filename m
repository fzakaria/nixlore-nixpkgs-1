From: =?utf-8?q?Jakob_Sch=C3=B6ttl?= <jschoett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/dolibarr: add package option
Date: Tue, 31 Oct 2023 20:58:58 +0000
Message-ID: <264661.patch.7a363cef5fde@nixpkgs.nixlore.dev>
In-Reply-To: <264661@nixpkgs.nixlore.dev>
References: <264661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264661/commits/7a363cef5fde13b484019ef342dbdd91c30b3200
X-GitHub-Login: schoettl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allow users to easily use a different dolibarr version, e.g. version 18
(currently in unstable) instead of 16.
---
 nixos/modules/services/web-apps/dolibarr.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/dolibarr.nix b/nixos/modules/services/web-apps/dolibarr.nix
index 453229c130c2..aa95a3c4199f 100644
--- a/nixos/modules/services/web-apps/dolibarr.nix
+++ b/nixos/modules/services/web-apps/dolibarr.nix
@@ -1,8 +1,8 @@
 { config, pkgs, lib, ... }:
 let
-  inherit (lib) any boolToString concatStringsSep isBool isString mapAttrsToList mkDefault mkEnableOption mkIf mkMerge mkOption optionalAttrs types;
+  inherit (lib) any boolToString concatStringsSep isBool isString mapAttrsToList mkDefault mkEnableOption mkIf mkMerge mkOption optionalAttrs types mkPackageOptionMD;
 
-  package = pkgs.dolibarr.override { inherit (cfg) stateDir; };
+  package = cfg.package.override { inherit (cfg) stateDir; };
 
   cfg = config.services.dolibarr;
   vhostCfg = lib.optionalAttrs (cfg.nginx != null) config.services.nginx.virtualHosts."${cfg.domain}";
@@ -50,6 +50,8 @@ in
   options.services.dolibarr = {
     enable = mkEnableOption (lib.mdDoc "dolibarr");
 
+    package = mkPackageOptionMD pkgs "dolibarr" { };
+
     domain = mkOption {
       type = types.str;
       default = "localhost";
