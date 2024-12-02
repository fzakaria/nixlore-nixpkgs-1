From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/53] nixos/services.mullvad-vpn: remove `with lib;`
Date: Mon, 02 Dec 2024 23:41:25 +0000
Message-ID: <361256.patch.21bae1d985bf@nixpkgs.nixlore.dev>
In-Reply-To: <361256@nixpkgs.nixlore.dev>
References: <361256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361256/commits/21bae1d985bf38d5f5dfd0d756c96b2e55ee8d8d
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/networking/mullvad-vpn.nix | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/services/networking/mullvad-vpn.nix b/nixos/modules/services/networking/mullvad-vpn.nix
index 4c0abb9b8942..433c4236904c 100644
--- a/nixos/modules/services/networking/mullvad-vpn.nix
+++ b/nixos/modules/services/networking/mullvad-vpn.nix
@@ -2,19 +2,18 @@
 let
   cfg = config.services.mullvad-vpn;
 in
-with lib;
 {
   options.services.mullvad-vpn = {
-    enable = mkOption {
-      type = types.bool;
+    enable = lib.mkOption {
+      type = lib.types.bool;
       default = false;
       description = ''
         This option enables Mullvad VPN daemon.
       '';
     };
 
-    enableExcludeWrapper = mkOption {
-      type = types.bool;
+    enableExcludeWrapper = lib.mkOption {
+      type = lib.types.bool;
       default = true;
       description = ''
         This option activates the wrapper that allows the use of mullvad-exclude.
@@ -22,7 +21,7 @@ with lib;
       '';
     };
 
-    package = mkPackageOption pkgs "mullvad" {
+    package = lib.mkPackageOption pkgs "mullvad" {
       example = "mullvad-vpn";
       extraDescription = ''
         `pkgs.mullvad` only provides the CLI tool, `pkgs.mullvad-vpn` provides both the CLI and the GUI.
@@ -30,13 +29,13 @@ with lib;
     };
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     boot.kernelModules = [ "tun" ];
 
     environment.systemPackages = [ cfg.package ];
 
     # See https://github.com/NixOS/nixpkgs/issues/176603
-    security.wrappers.mullvad-exclude = mkIf cfg.enableExcludeWrapper {
+    security.wrappers.mullvad-exclude = lib.mkIf cfg.enableExcludeWrapper {
       setuid = true;
       owner = "root";
       group = "root";
@@ -65,5 +64,5 @@ with lib;
     };
   };
 
-  meta.maintainers = with maintainers; [ arcuru ymarkus ];
+  meta.maintainers = with lib.maintainers; [ arcuru ymarkus ];
 }
