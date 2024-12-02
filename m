From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/48] nixos/services.shadowsocks: remove `with lib;`
Date: Mon, 02 Dec 2024 23:48:51 +0000
Message-ID: <361257.patch.b3a99f5113af@nixpkgs.nixlore.dev>
In-Reply-To: <361257@nixpkgs.nixlore.dev>
References: <361257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361257/commits/b3a99f5113af3a30b13de1b63b700e6425702680
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/networking/shadowsocks.nix       | 59 +++++++++----------
 1 file changed, 28 insertions(+), 31 deletions(-)

diff --git a/nixos/modules/services/networking/shadowsocks.nix b/nixos/modules/services/networking/shadowsocks.nix
index 2f6f40f2b0f6..cd43dc81249f 100644
--- a/nixos/modules/services/networking/shadowsocks.nix
+++ b/nixos/modules/services/networking/shadowsocks.nix
@@ -1,7 +1,4 @@
 { config, lib, pkgs, ... }:
-
-with lib;
-
 let
   cfg = config.services.shadowsocks;
 
@@ -12,10 +9,10 @@ let
     mode = cfg.mode;
     user = "nobody";
     fast_open = cfg.fastOpen;
-  } // optionalAttrs (cfg.plugin != null) {
+  } // lib.optionalAttrs (cfg.plugin != null) {
     plugin = cfg.plugin;
     plugin_opts = cfg.pluginOpts;
-  } // optionalAttrs (cfg.password != null) {
+  } // lib.optionalAttrs (cfg.password != null) {
     password = cfg.password;
   } // cfg.extraConfig;
 
@@ -31,81 +28,81 @@ in
 
     services.shadowsocks = {
 
-      enable = mkOption {
-        type = types.bool;
+      enable = lib.mkOption {
+        type = lib.types.bool;
         default = false;
         description = ''
           Whether to run shadowsocks-libev shadowsocks server.
         '';
       };
 
-      localAddress = mkOption {
-        type = types.coercedTo types.str singleton (types.listOf types.str);
+      localAddress = lib.mkOption {
+        type = lib.types.coercedTo lib.types.str lib.singleton (lib.types.listOf lib.types.str);
         default = [ "[::0]" "0.0.0.0" ];
         description = ''
           Local addresses to which the server binds.
         '';
       };
 
-      port = mkOption {
-        type = types.port;
+      port = lib.mkOption {
+        type = lib.types.port;
         default = 8388;
         description = ''
           Port which the server uses.
         '';
       };
 
-      password = mkOption {
-        type = types.nullOr types.str;
+      password = lib.mkOption {
+        type = lib.types.nullOr lib.types.str;
         default = null;
         description = ''
           Password for connecting clients.
         '';
       };
 
-      passwordFile = mkOption {
-        type = types.nullOr types.path;
+      passwordFile = lib.mkOption {
+        type = lib.types.nullOr lib.types.path;
         default = null;
         description = ''
           Password file with a password for connecting clients.
         '';
       };
 
-      mode = mkOption {
-        type = types.enum [ "tcp_only" "tcp_and_udp" "udp_only" ];
+      mode = lib.mkOption {
+        type = lib.types.enum [ "tcp_only" "tcp_and_udp" "udp_only" ];
         default = "tcp_and_udp";
         description = ''
           Relay protocols.
         '';
       };
 
-      fastOpen = mkOption {
-        type = types.bool;
+      fastOpen = lib.mkOption {
+        type = lib.types.bool;
         default = true;
         description = ''
           use TCP fast-open
         '';
       };
 
-      encryptionMethod = mkOption {
-        type = types.str;
+      encryptionMethod = lib.mkOption {
+        type = lib.types.str;
         default = "chacha20-ietf-poly1305";
         description = ''
           Encryption method. See <https://github.com/shadowsocks/shadowsocks-org/wiki/AEAD-Ciphers>.
         '';
       };
 
-      plugin = mkOption {
-        type = types.nullOr types.str;
+      plugin = lib.mkOption {
+        type = lib.types.nullOr lib.types.str;
         default = null;
-        example = literalExpression ''"''${pkgs.shadowsocks-v2ray-plugin}/bin/v2ray-plugin"'';
+        example = lib.literalExpression ''"''${pkgs.shadowsocks-v2ray-plugin}/bin/v2ray-plugin"'';
         description = ''
           SIP003 plugin for shadowsocks
         '';
       };
 
-      pluginOpts = mkOption {
-        type = types.str;
+      pluginOpts = lib.mkOption {
+        type = lib.types.str;
         default = "";
         example = "server;host=example.com";
         description = ''
@@ -113,8 +110,8 @@ in
         '';
       };
 
-      extraConfig = mkOption {
-        type = types.attrs;
+      extraConfig = lib.mkOption {
+        type = lib.types.attrs;
         default = {};
         example = {
           nameserver = "8.8.8.8";
@@ -135,7 +132,7 @@ in
 
   ###### implementation
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     assertions = [
       {
         # xor, make sure either password or passwordFile be set.
@@ -151,10 +148,10 @@ in
       description = "shadowsocks-libev Daemon";
       after = [ "network.target" ];
       wantedBy = [ "multi-user.target" ];
-      path = [ pkgs.shadowsocks-libev ] ++ optional (cfg.plugin != null) cfg.plugin ++ optional (cfg.passwordFile != null) pkgs.jq;
+      path = [ pkgs.shadowsocks-libev ] ++ lib.optional (cfg.plugin != null) cfg.plugin ++ lib.optional (cfg.passwordFile != null) pkgs.jq;
       serviceConfig.PrivateTmp = true;
       script = ''
-        ${optionalString (cfg.passwordFile != null) ''
+        ${lib.optionalString (cfg.passwordFile != null) ''
           cat ${configFile} | jq --arg password "$(cat "${cfg.passwordFile}")" '. + { password: $password }' > /tmp/shadowsocks.json
         ''}
         exec ss-server -c ${if cfg.passwordFile != null then "/tmp/shadowsocks.json" else configFile}
