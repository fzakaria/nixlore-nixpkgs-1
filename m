From: "Notarin Steele" <424c414e4b@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Resolved Sigmanificients requested changes
Date: Fri, 14 Feb 2025 07:43:56 +0000
Message-ID: <381971.patch.e2135c8a9cad@nixpkgs.nixlore.dev>
In-Reply-To: <381971@nixpkgs.nixlore.dev>
References: <381971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381971/commits/e2135c8a9cade0391ca6738137201fe3f72f9e65
X-GitHub-Login: crinklywrappr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/hayabusa.nix | 21 ++++++++-------------
 1 file changed, 8 insertions(+), 13 deletions(-)

diff --git a/nixos/modules/services/misc/hayabusa.nix b/nixos/modules/services/misc/hayabusa.nix
index 224ca1ea482c..7db2a71818a8 100644
--- a/nixos/modules/services/misc/hayabusa.nix
+++ b/nixos/modules/services/misc/hayabusa.nix
@@ -4,33 +4,29 @@
   pkgs,
   ...
 }:
-
-with lib;
-
 let
   cfg = config.services.hayabusa;
-
 in
 {
-  meta.maintainers = with maintainers; [ crinklywrappr ];
+  meta.maintainers = with lib.maintainers; [ crinklywrappr ];
 
   options.services.hayabusa = {
-    enable = mkEnableOption "Hayabusa, a configurable sysfetch that uses a daemon to cache sysinfo and run fast!";
+    enable = lib.mkEnableOption "Hayabusa, a configurable sysfetch that uses a daemon to cache sysinfo and run fast!";
 
-    package = mkOption {
-      type = types.package;
+    package = lib.mkOption {
+      type = lib.types.package;
       default = pkgs.hayabusa;
       description = "The package to use for hayabusa";
     };
 
-    flags = mkOption {
-      type = types.str;
+    flags = lib.mkOption {
+      type = lib.types.str;
       default = "-d";
       description = "Flags for the hayabusa daemon";
     };
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     environment.systemPackages = [ cfg.package ];
     systemd = {
       services.hayabusa = {
@@ -41,10 +37,9 @@ in
         serviceConfig = {
           Restart = "always";
           Type = "simple";
-          ExecStart = "${cfg.package}/bin/hayabusa ${cfg.flags}";
+          ExecStart = "${lib.getExe cfg.package} ${cfg.flags}";
         };
       };
     };
   };
-
 }
