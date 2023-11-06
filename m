From: "Sophie Tauchert" <sophie@999eagle.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] nixos/invidious: bind to 127.0.0.1 instead of 0.0.0.0 if nginx is used
Date: Mon, 06 Nov 2023 14:23:01 +0000
Message-ID: <265857.patch.d41706bae276@nixpkgs.nixlore.dev>
In-Reply-To: <265857@nixpkgs.nixlore.dev>
References: <265857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265857/commits/d41706bae27673db9e307e6165eb47d75ee74ce6
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/invidious.nix | 21 ++++++++++++++++---
 1 file changed, 18 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/web-apps/invidious.nix b/nixos/modules/services/web-apps/invidious.nix
index b281345db197..a91132c9b85c 100644
--- a/nixos/modules/services/web-apps/invidious.nix
+++ b/nixos/modules/services/web-apps/invidious.nix
@@ -123,6 +123,8 @@ let
         # Not needed because peer authentication is enabled
         password = lib.mkIf (cfg.database.host == null) "";
       };
+
+      host_binding = cfg.address;
     } // (lib.optionalAttrs (cfg.domain != null) {
       inherit (cfg) domain;
     });
@@ -175,12 +177,15 @@ let
       external_port = 80;
     };
 
-    services.nginx = {
+    services.nginx = let
+      ip = if cfg.address == "0.0.0.0" then "127.0.0.1" else cfg.address;
+    in
+    {
       enable = true;
       virtualHosts.${cfg.domain} = {
         locations."/".proxyPass =
           if cfg.serviceScale == 1 then
-            "http://127.0.0.1:${toString cfg.port}"
+            "http://${ip}:${toString cfg.port}"
           else "http://upstream-invidious";
 
         enableACME = lib.mkDefault true;
@@ -189,7 +194,7 @@ let
       upstreams = lib.mkIf (cfg.serviceScale > 1) {
         "upstream-invidious".servers = builtins.listToAttrs (builtins.genList
           (scaleIndex: {
-            name = "127.0.0.1:${toString (cfg.port + scaleIndex)}";
+            name = "${ip}:${toString (cfg.port + scaleIndex)}";
             value = { };
           })
           cfg.serviceScale);
@@ -268,6 +273,16 @@ in
       '';
     };
 
+    address = lib.mkOption {
+      type = types.str;
+      # default from https://github.com/iv-org/invidious/blob/master/config/config.example.yml
+      default = if cfg.nginx.enable then "127.0.0.1" else "0.0.0.0";
+      defaultText = lib.literalExpression ''if config.services.invidious.nginx.enable then "127.0.0.1" else "0.0.0.0"'';
+      description = lib.mdDoc ''
+        The IP address Invidious should bind to.
+      '';
+    };
+
     port = lib.mkOption {
       type = types.port;
       # Default from https://docs.invidious.io/Configuration.md
