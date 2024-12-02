From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/48] nixos/services.snowflake-proxy: remove `with lib;`
Date: Mon, 02 Dec 2024 23:48:58 +0000
Message-ID: <361257.patch.895e7213da55@nixpkgs.nixlore.dev>
In-Reply-To: <361257@nixpkgs.nixlore.dev>
References: <361257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361257/commits/895e7213da55fd52a609343569e8f3288f51a613
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/networking/snowflake-proxy.nix   | 35 +++++++++----------
 1 file changed, 16 insertions(+), 19 deletions(-)

diff --git a/nixos/modules/services/networking/snowflake-proxy.nix b/nixos/modules/services/networking/snowflake-proxy.nix
index 078fb382bae6..28891f847d17 100644
--- a/nixos/modules/services/networking/snowflake-proxy.nix
+++ b/nixos/modules/services/networking/snowflake-proxy.nix
@@ -1,51 +1,48 @@
 { config, lib, pkgs, ... }:
-
-with lib;
-
 let
   cfg = config.services.snowflake-proxy;
 in
 {
   options = {
     services.snowflake-proxy = {
-      enable = mkEnableOption "snowflake-proxy, a system to defeat internet censorship";
+      enable = lib.mkEnableOption "snowflake-proxy, a system to defeat internet censorship";
 
-      broker = mkOption {
+      broker = lib.mkOption {
         description = "Broker URL (default \"https://snowflake-broker.torproject.net/\")";
-        type = with types; nullOr str;
+        type = with lib.types; nullOr str;
         default = null;
       };
 
-      capacity = mkOption {
+      capacity = lib.mkOption {
         description = "Limits the amount of maximum concurrent clients allowed.";
-        type = with types; nullOr int;
+        type = with lib.types; nullOr int;
         default = null;
       };
 
-      relay = mkOption {
+      relay = lib.mkOption {
         description = "websocket relay URL (default \"wss://snowflake.bamsoftware.com/\")";
-        type = with types; nullOr str;
+        type = with lib.types; nullOr str;
         default = null;
       };
 
-      stun = mkOption {
+      stun = lib.mkOption {
         description = "STUN broker URL (default \"stun:stun.stunprotocol.org:3478\")";
-        type = with types; nullOr str;
+        type = with lib.types; nullOr str;
         default = null;
       };
     };
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     systemd.services.snowflake-proxy = {
       wantedBy = [ "network-online.target" ];
       serviceConfig = {
         ExecStart =
-          "${pkgs.snowflake}/bin/proxy " + concatStringsSep " " (
-            optional (cfg.broker != null) "-broker ${cfg.broker}"
-            ++ optional (cfg.capacity != null) "-capacity ${builtins.toString cfg.capacity}"
-            ++ optional (cfg.relay != null) "-relay ${cfg.relay}"
-            ++ optional (cfg.stun != null) "-stun ${cfg.stun}"
+          "${pkgs.snowflake}/bin/proxy " + lib.concatStringsSep " " (
+            lib.optional (cfg.broker != null) "-broker ${cfg.broker}"
+            ++ lib.optional (cfg.capacity != null) "-capacity ${builtins.toString cfg.capacity}"
+            ++ lib.optional (cfg.relay != null) "-relay ${cfg.relay}"
+            ++ lib.optional (cfg.stun != null) "-stun ${cfg.stun}"
           );
 
         # Security Hardening
@@ -77,5 +74,5 @@ in
     };
   };
 
-  meta.maintainers = with maintainers; [ yayayayaka ];
+  meta.maintainers = with lib.maintainers; [ yayayayaka ];
 }
