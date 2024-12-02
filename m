From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 43/48] nixos/services.toxvpn: remove `with lib;`
Date: Mon, 02 Dec 2024 23:49:23 +0000
Message-ID: <361257.patch.cd8e059d3473@nixpkgs.nixlore.dev>
In-Reply-To: <361257@nixpkgs.nixlore.dev>
References: <361257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361257/commits/cd8e059d34736dbd723929ac7089a36b2753152c
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/toxvpn.nix | 19 ++++++++-----------
 1 file changed, 8 insertions(+), 11 deletions(-)

diff --git a/nixos/modules/services/networking/toxvpn.nix b/nixos/modules/services/networking/toxvpn.nix
index e42ff3d8ea9b..e4e90ff0e10b 100644
--- a/nixos/modules/services/networking/toxvpn.nix
+++ b/nixos/modules/services/networking/toxvpn.nix
@@ -1,26 +1,23 @@
 { config, pkgs, lib, ... }:
-
-with lib;
-
 {
   options = {
     services.toxvpn = {
-      enable = mkEnableOption "toxvpn running on startup";
+      enable = lib.mkEnableOption "toxvpn running on startup";
 
-      localip = mkOption {
-        type        = types.str;
+      localip = lib.mkOption {
+        type        = lib.types.str;
         default     = "10.123.123.1";
         description = "your ip on the vpn";
       };
 
-      port = mkOption {
-        type        = types.port;
+      port = lib.mkOption {
+        type        = lib.types.port;
         default     = 33445;
         description = "udp port for toxcore, port-forward to help with connectivity if you run many nodes behind one NAT";
       };
 
-      auto_add_peers = mkOption {
-        type        = types.listOf types.str;
+      auto_add_peers = lib.mkOption {
+        type        = lib.types.listOf lib.types.str;
         default     = [];
         example     = [ "toxid1" "toxid2" ];
         description = "peers to automatically connect to on startup";
@@ -28,7 +25,7 @@ with lib;
     };
   };
 
-  config = mkIf config.services.toxvpn.enable {
+  config = lib.mkIf config.services.toxvpn.enable {
     systemd.services.toxvpn = {
       description = "toxvpn daemon";
 
