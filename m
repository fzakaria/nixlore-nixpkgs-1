From: "Emery Hemingway" <emery@slow.janky.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/proxychains: fixes for proxy list
Date: Fri, 21 Feb 2025 10:41:26 +0000
Message-ID: <383890.patch.0ac6adf2e91e@nixpkgs.nixlore.dev>
In-Reply-To: <383890@nixpkgs.nixlore.dev>
References: <383890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383890/commits/0ac6adf2e91ee242599abcd7238143efcc05dce8
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Enable proxy declarations by default
- Add "after" attr for sorting the proxy attrset to a list
- Fix assertion for random proxy order
---
 nixos/modules/programs/proxychains.nix | 109 +++++++++++++++----------
 1 file changed, 67 insertions(+), 42 deletions(-)

diff --git a/nixos/modules/programs/proxychains.nix b/nixos/modules/programs/proxychains.nix
index 6a3e29487be0..cddada513921 100644
--- a/nixos/modules/programs/proxychains.nix
+++ b/nixos/modules/programs/proxychains.nix
@@ -20,38 +20,25 @@ let
     tcp_connect_time_out ${builtins.toString cfg.tcpConnectTimeOut}
     localnet ${cfg.localnet}
     [ProxyList]
-    ${builtins.concatStringsSep "\n" (
-      lib.mapAttrsToList (k: v: "${v.type} ${v.host} ${builtins.toString v.port}") (
-        lib.filterAttrs (k: v: v.enable) cfg.proxies
-      )
+    ${lib.concatStrings (
+      lib.textClosureList (lib.mapAttrs (
+        name:
+        {
+          enable,
+          type,
+          host,
+          port,
+          after,
+        }:
+        {
+          text = lib.optionalString enable ''
+            ${type} ${host} ${builtins.toString port}
+          '';
+          deps = after;
+        }
+      ) cfg.proxies) (builtins.attrNames cfg.proxies)
     )}
   '';
-
-  proxyOptions = {
-    options = {
-      enable = lib.mkEnableOption "this proxy";
-
-      type = lib.mkOption {
-        type = lib.types.enum [
-          "http"
-          "socks4"
-          "socks5"
-        ];
-        description = "Proxy type.";
-      };
-
-      host = lib.mkOption {
-        type = lib.types.str;
-        description = "Proxy host or IP address.";
-      };
-
-      port = lib.mkOption {
-        type = lib.types.port;
-        description = "Proxy port";
-      };
-    };
-  };
-
 in
 {
 
@@ -139,19 +126,57 @@ in
       };
 
       proxies = lib.mkOption {
-        type = lib.types.attrsOf (lib.types.submodule proxyOptions);
+        type = lib.types.attrsOf (
+          lib.types.submodule {
+            options = {
+              enable = (lib.mkEnableOption "this proxy") // {
+                default = true;
+              };
+
+              type = lib.mkOption {
+                type = lib.types.enum [
+                  "http"
+                  "socks4"
+                  "socks5"
+                ];
+                description = "Proxy type.";
+              };
+
+              host = lib.mkOption {
+                type = lib.types.str;
+                description = "Proxy host or IP address.";
+              };
+
+              port = lib.mkOption {
+                type = lib.types.port;
+                description = "Proxy port";
+              };
+
+              after = lib.mkOption {
+                type = lib.types.listOf lib.types.str;
+                default = [ ];
+                description = "Names of proxies that must be ordered before this one.";
+              };
+            };
+          }
+        );
         description = ''
           Proxies to be used by proxychains.
         '';
 
-        example = lib.literalExpression ''
-          { myproxy =
-            { type = "socks4";
-              host = "127.0.0.1";
-              port = 1337;
-            };
-          }
-        '';
+        example = {
+          localproxy = {
+            type = "socks4";
+            host = "127.0.0.1";
+            port = 1337;
+          };
+          remoteproxy = {
+            type = "socks4";
+            host = "proxy.example.org";
+            port = 1080;
+            after = [ "localproxy" ];
+          };
+        };
       };
 
     };
@@ -165,10 +190,10 @@ in
   config = lib.mkIf cfg.enable {
 
     assertions = lib.singleton {
-      assertion = cfg.chain.type != "random" && cfg.chain.length == null;
+      assertion = cfg.chain.type == "random" -> cfg.chain.length != null;
       message = ''
-        Option `programs.proxychains.chain.length`
-        only makes sense with `programs.proxychains.chain.type` = "random".
+        Option `programs.proxychains.chain.length` must be specified
+        when `programs.proxychains.chain.type` = "random".
       '';
     };
 
