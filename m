From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 096/100] nixos/services.doh-proxy-rust: remove `with lib;`
Date: Sun, 18 Aug 2024 15:35:48 +0000
Message-ID: <335631.patch.e59cdc8e9974@nixpkgs.nixlore.dev>
In-Reply-To: <335631@nixpkgs.nixlore.dev>
References: <335631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335631/commits/e59cdc8e997447a346f751ad157eab9ed105ba95
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/networking/doh-proxy-rust.nix        | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/services/networking/doh-proxy-rust.nix b/nixos/modules/services/networking/doh-proxy-rust.nix
index 1f3850a77bf1..32b7a3750480 100644
--- a/nixos/modules/services/networking/doh-proxy-rust.nix
+++ b/nixos/modules/services/networking/doh-proxy-rust.nix
@@ -1,7 +1,4 @@
 { config, lib, pkgs, ... }:
-
-with lib;
-
 let
 
   cfg = config.services.doh-proxy-rust;
@@ -10,10 +7,10 @@ in {
 
   options.services.doh-proxy-rust = {
 
-    enable = mkEnableOption "doh-proxy-rust";
+    enable = lib.mkEnableOption "doh-proxy-rust";
 
-    flags = mkOption {
-      type = types.listOf types.str;
+    flags = lib.mkOption {
+      type = lib.types.listOf lib.types.str;
       default = [];
       example = [ "--server-address=9.9.9.9:53" ];
       description = ''
@@ -24,13 +21,13 @@ in {
 
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     systemd.services.doh-proxy-rust = {
       description = "doh-proxy-rust";
       after = [ "network.target" "nss-lookup.target" ];
       wantedBy = [ "multi-user.target" ];
       serviceConfig = {
-        ExecStart = "${pkgs.doh-proxy-rust}/bin/doh-proxy ${escapeShellArgs cfg.flags}";
+        ExecStart = "${pkgs.doh-proxy-rust}/bin/doh-proxy ${lib.escapeShellArgs cfg.flags}";
         Restart = "always";
         RestartSec = 10;
         DynamicUser = true;
@@ -55,6 +52,6 @@ in {
     };
   };
 
-  meta.maintainers = with maintainers; [ stephank ];
+  meta.maintainers = with lib.maintainers; [ stephank ];
 
 }
