From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos: Rename module services.murmur to services.mumble-server
Date: Mon, 16 Jun 2025 00:47:17 +0000
Message-ID: <417105.patch.fd33ec179248@nixpkgs.nixlore.dev>
In-Reply-To: <417105@nixpkgs.nixlore.dev>
References: <417105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417105/commits/fd33ec1792489e5f42583b8a079569762e1bcf93
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 .../modules/services/networking/mumble-server.nix  | 14 +++++++++-----
 nixos/tests/mumble.nix                             | 10 +++++-----
 2 files changed, 14 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/networking/mumble-server.nix b/nixos/modules/services/networking/mumble-server.nix
index 2bb3cf3a7e33..04ce3edb492f 100644
--- a/nixos/modules/services/networking/mumble-server.nix
+++ b/nixos/modules/services/networking/mumble-server.nix
@@ -6,7 +6,7 @@
 }:
 
 let
-  cfg = config.services.murmur;
+  cfg = config.services.mumble-server;
   forking = cfg.logFile != null;
   configFile = pkgs.writeText "murmurd.ini" ''
     database=${cfg.stateDir}/murmur.sqlite
@@ -51,8 +51,12 @@ let
   '';
 in
 {
+  imports = [
+    (lib.mkRenamedOptionModule [ "services" "murmur" ] [ "services" "mumble-server" ])
+  ];
+
   options = {
-    services.murmur = {
+    services.mumble-server = {
       enable = lib.mkEnableOption "Mumble server";
 
       openFirewall = lib.mkEnableOption "opening ports in the firewall for the Mumble server";
@@ -260,7 +264,7 @@ in
       environmentFile = lib.mkOption {
         type = lib.types.nullOr lib.types.path;
         default = null;
-        example = lib.literalExpression ''"''${config.services.murmur.stateDir}/murmurd.env"'';
+        example = lib.literalExpression ''"''${config.services.mumble-server.stateDir}/murmurd.env"'';
         description = ''
           Environment file as defined in {manpage}`systemd.exec(5)`.
 
@@ -270,7 +274,7 @@ in
 
           ```
             # snippet of murmur-related config
-            services.murmur.password = "$MURMURD_PASSWORD";
+            services.mumble-server.password = "$MURMURD_PASSWORD";
           ```
 
           ```
@@ -312,7 +316,7 @@ in
       allowedUDPPorts = [ cfg.port ];
     };
 
-    systemd.services.murmur = {
+    systemd.services.mumble-server = {
       description = "Murmur Chat Service";
       wantedBy = [ "multi-user.target" ];
       after = [ "network.target" ];
diff --git a/nixos/tests/mumble.nix b/nixos/tests/mumble.nix
index f4b5405a2e4c..477673e60f56 100644
--- a/nixos/tests/mumble.nix
+++ b/nixos/tests/mumble.nix
@@ -25,11 +25,11 @@ in
       { config, ... }:
       {
         security.apparmor.enable = true;
-        services.murmur.enable = true;
-        services.murmur.registerName = "NixOS tests";
-        services.murmur.password = "$MURMURD_PASSWORD";
-        services.murmur.environmentFile = envFile;
-        networking.firewall.allowedTCPPorts = [ config.services.murmur.port ];
+        services.mumble-server.enable = true;
+        services.mumble-server.registerName = "NixOS tests";
+        services.mumble-server.password = "$MURMURD_PASSWORD";
+        services.mumble-server.environmentFile = envFile;
+        networking.firewall.allowedTCPPorts = [ config.services.mumble-server.port ];
       };
 
     client1 = client;
