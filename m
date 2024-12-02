From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 47/48] nixos/services.uptermd: remove `with lib;`
Date: Mon, 02 Dec 2024 23:49:27 +0000
Message-ID: <361257.patch.d2df78d5570d@nixpkgs.nixlore.dev>
In-Reply-To: <361257@nixpkgs.nixlore.dev>
References: <361257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361257/commits/d2df78d5570dcbcc64479c6a609ec6fe0ca5f6c3
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/uptermd.nix | 37 +++++++++----------
 1 file changed, 17 insertions(+), 20 deletions(-)

diff --git a/nixos/modules/services/networking/uptermd.nix b/nixos/modules/services/networking/uptermd.nix
index c0f8dfbba227..e01df16f5e2d 100644
--- a/nixos/modules/services/networking/uptermd.nix
+++ b/nixos/modules/services/networking/uptermd.nix
@@ -1,33 +1,30 @@
 { config, lib, pkgs, ... }:
-
-with lib;
-
 let
   cfg = config.services.uptermd;
 in
 {
   options = {
     services.uptermd = {
-      enable = mkEnableOption "uptermd";
+      enable = lib.mkEnableOption "uptermd";
 
-      openFirewall = mkOption {
-        type = types.bool;
+      openFirewall = lib.mkOption {
+        type = lib.types.bool;
         default = false;
         description = ''
           Whether to open the firewall for the port in {option}`services.uptermd.port`.
         '';
       };
 
-      port = mkOption {
-        type = types.port;
+      port = lib.mkOption {
+        type = lib.types.port;
         default = 2222;
         description = ''
           Port the server will listen on.
         '';
       };
 
-      listenAddress = mkOption {
-        type = types.str;
+      listenAddress = lib.mkOption {
+        type = lib.types.str;
         default = "[::]";
         example = "127.0.0.1";
         description = ''
@@ -35,8 +32,8 @@ in
         '';
       };
 
-      hostKey = mkOption {
-        type = types.nullOr types.path;
+      hostKey = lib.mkOption {
+        type = lib.types.nullOr lib.types.path;
         default = null;
         example = "/run/keys/upterm_host_ed25519_key";
         description = ''
@@ -44,8 +41,8 @@ in
         '';
       };
 
-      extraFlags = mkOption {
-        type = types.listOf types.str;
+      extraFlags = lib.mkOption {
+        type = lib.types.listOf lib.types.str;
         default = [];
         example = [ "--debug" ];
         description = ''
@@ -55,8 +52,8 @@ in
     };
   };
 
-  config = mkIf cfg.enable {
-    networking.firewall = mkIf cfg.openFirewall {
+  config = lib.mkIf cfg.enable {
+    networking.firewall = lib.mkIf cfg.openFirewall {
       allowedTCPPorts = [ cfg.port ];
     };
 
@@ -67,7 +64,7 @@ in
 
       path = [ pkgs.openssh ];
 
-      preStart = mkIf (cfg.hostKey == null) ''
+      preStart = lib.mkIf (cfg.hostKey == null) ''
         if ! [ -f ssh_host_ed25519_key ]; then
           ssh-keygen \
             -t ed25519 \
@@ -79,11 +76,11 @@ in
       serviceConfig = {
         StateDirectory = "uptermd";
         WorkingDirectory = "/var/lib/uptermd";
-        ExecStart = "${pkgs.upterm}/bin/uptermd --ssh-addr ${cfg.listenAddress}:${toString cfg.port} --private-key ${if cfg.hostKey == null then "ssh_host_ed25519_key" else cfg.hostKey} ${concatStringsSep " " cfg.extraFlags}";
+        ExecStart = "${pkgs.upterm}/bin/uptermd --ssh-addr ${cfg.listenAddress}:${toString cfg.port} --private-key ${if cfg.hostKey == null then "ssh_host_ed25519_key" else cfg.hostKey} ${lib.concatStringsSep " " cfg.extraFlags}";
 
         # Hardening
-        AmbientCapabilities = mkIf (cfg.port < 1024) [ "CAP_NET_BIND_SERVICE" ];
-        CapabilityBoundingSet = mkIf (cfg.port < 1024) [ "CAP_NET_BIND_SERVICE" ];
+        AmbientCapabilities = lib.mkIf (cfg.port < 1024) [ "CAP_NET_BIND_SERVICE" ];
+        CapabilityBoundingSet = lib.mkIf (cfg.port < 1024) [ "CAP_NET_BIND_SERVICE" ];
         PrivateUsers = cfg.port >= 1024;
         DynamicUser = true;
         LockPersonality = true;
