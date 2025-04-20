From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/kmscon: add `package` option
Date: Sun, 20 Apr 2025 08:55:25 +0000
Message-ID: <400296.patch.3534d7209d05@nixpkgs.nixlore.dev>
In-Reply-To: <400296@nixpkgs.nixlore.dev>
References: <400296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400296/commits/3534d7209d056aa92ac8a56e3b646bec72914cd7
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #399859
---
 nixos/modules/services/ttys/kmscon.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/ttys/kmscon.nix b/nixos/modules/services/ttys/kmscon.nix
index 9706a384bffe..be5f4eb6af0b 100644
--- a/nixos/modules/services/ttys/kmscon.nix
+++ b/nixos/modules/services/ttys/kmscon.nix
@@ -6,9 +6,9 @@
 }:
 let
   inherit (lib)
-    mapAttrs
     mkIf
     mkOption
+    mkPackageOption
     optional
     optionals
     types
@@ -39,6 +39,8 @@ in
         default = false;
       };
 
+      package = mkPackageOption pkgs "kmscon" { };
+
       hwRender = mkOption {
         description = "Whether to use 3D hardware acceleration to render the console.";
         type = types.bool;
@@ -100,7 +102,7 @@ in
   };
 
   config = mkIf cfg.enable {
-    systemd.packages = [ pkgs.kmscon ];
+    systemd.packages = [ cfg.package ];
 
     systemd.services."kmsconvt@" = {
       after = [
@@ -112,7 +114,7 @@ in
       serviceConfig.ExecStart = [
         ""
         ''
-          ${pkgs.kmscon}/bin/kmscon "--vt=%I" ${cfg.extraOptions} --seats=seat0 --no-switchvt --configdir ${configDir} --login -- ${pkgs.shadow}/bin/login -p ${autologinArg}
+          ${cfg.package}/bin/kmscon "--vt=%I" ${cfg.extraOptions} --seats=seat0 --no-switchvt --configdir ${configDir} --login -- ${pkgs.shadow}/bin/login -p ${autologinArg}
         ''
       ];
 
