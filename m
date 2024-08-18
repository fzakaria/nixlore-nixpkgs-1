From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 090/100] nixos/services.dante: remove `with lib;`
Date: Sun, 18 Aug 2024 15:35:42 +0000
Message-ID: <335631.patch.657cd334e634@nixpkgs.nixlore.dev>
In-Reply-To: <335631@nixpkgs.nixlore.dev>
References: <335631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335631/commits/657cd334e634a1bcd3b5a984dde35f7f5a059766
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/dante.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/networking/dante.nix b/nixos/modules/services/networking/dante.nix
index d5e76b83986b..aef518ddbfd9 100644
--- a/nixos/modules/services/networking/dante.nix
+++ b/nixos/modules/services/networking/dante.nix
@@ -1,6 +1,4 @@
 { config, lib, pkgs, ... }:
-with lib;
-
 let
   cfg = config.services.dante;
   confFile = pkgs.writeText "dante-sockd.conf" ''
@@ -14,15 +12,15 @@ in
 
 {
   meta = {
-    maintainers = with maintainers; [ arobyn ];
+    maintainers = with lib.maintainers; [ arobyn ];
   };
 
   options = {
     services.dante = {
-      enable = mkEnableOption "Dante SOCKS proxy";
+      enable = lib.mkEnableOption "Dante SOCKS proxy";
 
-      config = mkOption {
-        type        = types.lines;
+      config = lib.mkOption {
+        type        = lib.types.lines;
         description = ''
           Contents of Dante's configuration file.
           NOTE: user.privileged, user.unprivileged and logoutput are set by the service.
@@ -31,7 +29,7 @@ in
     };
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     assertions = [
       { assertion   = cfg.config != "";
         message     = "please provide Dante configuration file contents";
