From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/headscale: add nginx config
Date: Mon, 20 May 2024 00:28:24 +0000
Message-ID: <313017.patch.8f689b1330b3@nixpkgs.nixlore.dev>
In-Reply-To: <313017@nixpkgs.nixlore.dev>
References: <313017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313017/commits/8f689b1330b3fe634bd47e769ae6b5db643e1404
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

headscale requires keepalive_timeout and proxy_buffering to be turned
off and in NixOS style we should supply that via the module.
---
 .../modules/services/networking/headscale.nix | 28 ++++++++++++++++++-
 1 file changed, 27 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/headscale.nix b/nixos/modules/services/networking/headscale.nix
index fa52c6cdfecb..11cda31c1d6f 100644
--- a/nixos/modules/services/networking/headscale.nix
+++ b/nixos/modules/services/networking/headscale.nix
@@ -45,6 +45,12 @@ in
         '';
       };
 
+      configureNginx = lib.mkOption {
+        type = lib.types.bool;
+        default = false;
+        description = "Configure nginx as a reverse proxy for headscale.";
+      };
+
       user = lib.mkOption {
         default = "headscale";
         type = lib.types.str;
@@ -128,7 +134,7 @@ in
               description = ''
                 The url clients will connect to.
               '';
-              example = "https://myheadscale.example.com:443";
+              example = "https://myheadscale.example.com";
             };
 
             noise.private_key_path = lib.mkOption {
@@ -745,6 +751,26 @@ in
       isSystemUser = true;
     };
 
+    services.nginx = lib.mkIf cfg.configureNginx {
+      enable = true;
+      virtualHosts."${toString (
+        lib.filter (x: lib.isList x) (
+          builtins.split "https*://([^:]*)[:]*[[:digit:]]*" cfg.settings.server_url
+        )
+      )}" =
+        {
+          forceSSL = true;
+          locations."/" = {
+            proxyPass = "http://${cfg.settings.listen_addr}";
+            proxyWebsockets = true;
+            extraConfig = ''
+              keepalive_timeout 0;
+              proxy_buffering off;
+            '';
+          };
+        };
+    };
+
     systemd.services.headscale = {
       description = "headscale coordination server for Tailscale";
       wants = [ "network-online.target" ];
