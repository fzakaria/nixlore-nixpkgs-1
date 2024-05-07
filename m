From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/caddy: Remove "http://" prefix from default log file definition
Date: Tue, 07 May 2024 18:45:12 +0000
Message-ID: <309908.patch.d2d2bdd49037@nixpkgs.nixlore.dev>
In-Reply-To: <309908@nixpkgs.nixlore.dev>
References: <309908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309908/commits/d2d2bdd4903706ddeeb39e5a1a25a4460c30ec6e
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is to prevent "access-http:" from being created as a subdirectory
for virtual hosts which are not enabled for HTTPS.
---
 nixos/modules/services/web-servers/caddy/vhost-options.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-servers/caddy/vhost-options.nix b/nixos/modules/services/web-servers/caddy/vhost-options.nix
index c092f2d79637..e9b87a5e9cdc 100644
--- a/nixos/modules/services/web-servers/caddy/vhost-options.nix
+++ b/nixos/modules/services/web-servers/caddy/vhost-options.nix
@@ -1,7 +1,7 @@
 { cfg }:
 { config, lib, name, ... }:
 let
-  inherit (lib) literalExpression mkOption types;
+  inherit (lib) literalExpression mkOption removePrefix types;
 in
 {
   options = {
@@ -47,7 +47,7 @@ in
     logFormat = mkOption {
       type = types.lines;
       default = ''
-        output file ${cfg.logDir}/access-${config.hostName}.log
+        output file ${cfg.logDir}/access-${removePrefix "http://" config.hostName}.log
       '';
       defaultText = ''
         output file ''${config.services.caddy.logDir}/access-''${hostName}.log
