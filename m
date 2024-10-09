From: =?utf-8?q?Dawid_Ci=C4=99=C5=BCarkiewicz?= <dpc@dpc.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/fedimintd: make nginx url forwarding path configurable
Date: Wed, 09 Oct 2024 21:26:22 +0000
Message-ID: <347604.patch.570454c29542@nixpkgs.nixlore.dev>
In-Reply-To: <347604@nixpkgs.nixlore.dev>
References: <347604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347604/commits/570454c2954243d624b2e29854ed076ae161a049
X-GitHub-Login: dpc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some users would like to customize it.

Also, in current versions of fedimint p2p port in the URL
must be set, due to some bug, so update the example value
to reflect that.
---
 nixos/modules/services/networking/fedimintd.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/networking/fedimintd.nix b/nixos/modules/services/networking/fedimintd.nix
index 1ede3a50553d..c7d93854e21a 100644
--- a/nixos/modules/services/networking/fedimintd.nix
+++ b/nixos/modules/services/networking/fedimintd.nix
@@ -63,7 +63,7 @@ let
           };
           url = mkOption {
             type = types.str;
-            example = "fedimint://p2p.myfedimint.com";
+            example = "fedimint://p2p.myfedimint.com:8173";
             description = ''
               Public address for p2p connections from peers
             '';
@@ -159,6 +159,12 @@ let
             example = "api.myfedimint.com";
             description = "Public domain of the API address of the reverse proxy/tls terminator.";
           };
+          path = mkOption {
+            type = types.str;
+            example = "/";
+            default = "/ws/";
+            description = "Path to host the API on and forward to the daemon's api port";
+          };
           config = mkOption {
             type = types.submodule (
               recursiveUpdate (import ../web-servers/nginx/vhost-options.nix {
@@ -286,8 +292,7 @@ in
               # overriden by default value from vhost-options.nix
               enableACME = mkOverride 99 true;
               forceSSL = mkOverride 99 true;
-              # Currently Fedimint API only support JsonRPC on `/ws/` endpoint, so no need to handle `/`
-              locations."/ws/" = {
+              locations.${cfg.nginx.path} = {
                 proxyPass = "http://127.0.0.1:${toString cfg.api.port}/";
                 proxyWebsockets = true;
                 extraConfig = ''
