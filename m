From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/48] nixos/services.syncthing.relay: remove `with lib;`
Date: Mon, 02 Dec 2024 23:49:09 +0000
Message-ID: <361257.patch.e44b7a0c93f3@nixpkgs.nixlore.dev>
In-Reply-To: <361257@nixpkgs.nixlore.dev>
References: <361257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361257/commits/e44b7a0c93f36aadc46ae2ce5906f969ebf3a061
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/networking/syncthing-relay.nix   | 53 +++++++++----------
 1 file changed, 25 insertions(+), 28 deletions(-)

diff --git a/nixos/modules/services/networking/syncthing-relay.nix b/nixos/modules/services/networking/syncthing-relay.nix
index b6bf3944e94c..a71fe7468f57 100644
--- a/nixos/modules/services/networking/syncthing-relay.nix
+++ b/nixos/modules/services/networking/syncthing-relay.nix
@@ -1,7 +1,4 @@
 { config, lib, pkgs, ... }:
-
-with lib;
-
 let
   cfg = config.services.syncthing.relay;
 
@@ -12,20 +9,20 @@ let
       "--keys=${dataDirectory}"
       "--listen=${cfg.listenAddress}:${toString cfg.port}"
       "--status-srv=${cfg.statusListenAddress}:${toString cfg.statusPort}"
-      "--provided-by=${escapeShellArg cfg.providedBy}"
+      "--provided-by=${lib.escapeShellArg cfg.providedBy}"
     ]
-    ++ optional (cfg.pools != null) "--pools=${escapeShellArg (concatStringsSep "," cfg.pools)}"
-    ++ optional (cfg.globalRateBps != null) "--global-rate=${toString cfg.globalRateBps}"
-    ++ optional (cfg.perSessionRateBps != null) "--per-session-rate=${toString cfg.perSessionRateBps}"
+    ++ lib.optional (cfg.pools != null) "--pools=${lib.escapeShellArg (lib.concatStringsSep "," cfg.pools)}"
+    ++ lib.optional (cfg.globalRateBps != null) "--global-rate=${toString cfg.globalRateBps}"
+    ++ lib.optional (cfg.perSessionRateBps != null) "--per-session-rate=${toString cfg.perSessionRateBps}"
     ++ cfg.extraOptions;
 in {
   ###### interface
 
   options.services.syncthing.relay = {
-    enable = mkEnableOption "Syncthing relay service";
+    enable = lib.mkEnableOption "Syncthing relay service";
 
-    listenAddress = mkOption {
-      type = types.str;
+    listenAddress = lib.mkOption {
+      type = lib.types.str;
       default = "";
       example = "1.2.3.4";
       description = ''
@@ -33,8 +30,8 @@ in {
       '';
     };
 
-    port = mkOption {
-      type = types.port;
+    port = lib.mkOption {
+      type = lib.types.port;
       default = 22067;
       description = ''
         Port to listen on for relay traffic. This port should be added to
@@ -42,8 +39,8 @@ in {
       '';
     };
 
-    statusListenAddress = mkOption {
-      type = types.str;
+    statusListenAddress = lib.mkOption {
+      type = lib.types.str;
       default = "";
       example = "1.2.3.4";
       description = ''
@@ -51,8 +48,8 @@ in {
       '';
     };
 
-    statusPort = mkOption {
-      type = types.port;
+    statusPort = lib.mkOption {
+      type = lib.types.port;
       default = 22070;
       description = ''
         Port to listen on for serving the relay status API. This port should be
@@ -60,40 +57,40 @@ in {
       '';
     };
 
-    pools = mkOption {
-      type = types.nullOr (types.listOf types.str);
+    pools = lib.mkOption {
+      type = lib.types.nullOr (lib.types.listOf lib.types.str);
       default = null;
       description = ''
         Relay pools to join. If null, uses the default global pool.
       '';
     };
 
-    providedBy = mkOption {
-      type = types.str;
+    providedBy = lib.mkOption {
+      type = lib.types.str;
       default = "";
       description = ''
         Human-readable description of the provider of the relay (you).
       '';
     };
 
-    globalRateBps = mkOption {
-      type = types.nullOr types.ints.positive;
+    globalRateBps = lib.mkOption {
+      type = lib.types.nullOr lib.types.ints.positive;
       default = null;
       description = ''
         Global bandwidth rate limit in bytes per second.
       '';
     };
 
-    perSessionRateBps = mkOption {
-      type = types.nullOr types.ints.positive;
+    perSessionRateBps = lib.mkOption {
+      type = lib.types.nullOr lib.types.ints.positive;
       default = null;
       description = ''
         Per session bandwidth rate limit in bytes per second.
       '';
     };
 
-    extraOptions = mkOption {
-      type = types.listOf types.str;
+    extraOptions = lib.mkOption {
+      type = lib.types.listOf lib.types.str;
       default = [];
       description = ''
         Extra command line arguments to pass to strelaysrv.
@@ -103,7 +100,7 @@ in {
 
   ###### implementation
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     systemd.services.syncthing-relay = {
       description = "Syncthing relay service";
       wantedBy = [ "multi-user.target" ];
@@ -114,7 +111,7 @@ in {
         StateDirectory = baseNameOf dataDirectory;
 
         Restart = "on-failure";
-        ExecStart = "${pkgs.syncthing-relay}/bin/strelaysrv ${concatStringsSep " " relayOptions}";
+        ExecStart = "${pkgs.syncthing-relay}/bin/strelaysrv ${lib.concatStringsSep " " relayOptions}";
       };
     };
   };
