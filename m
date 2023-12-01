From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/etebase-server: use Dynamic user
Date: Fri, 01 Dec 2023 01:48:44 +0000
Message-ID: <271338.patch.445f0a9f2880@nixpkgs.nixlore.dev>
In-Reply-To: <271338@nixpkgs.nixlore.dev>
References: <271338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271338/commits/445f0a9f2880541d094bb68811b28eaa31d5b94c
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/misc/etebase-server.nix  | 40 ++++---------------
 1 file changed, 7 insertions(+), 33 deletions(-)

diff --git a/nixos/modules/services/misc/etebase-server.nix b/nixos/modules/services/misc/etebase-server.nix
index 045048a1a2e3..46a78a041e39 100644
--- a/nixos/modules/services/misc/etebase-server.nix
+++ b/nixos/modules/services/misc/etebase-server.nix
@@ -11,8 +11,6 @@ let
   iniFmt = pkgs.formats.ini {};
 
   configIni = iniFmt.generate "etebase-server.ini" cfg.settings;
-
-  defaultUser = "etebase-server";
 in
 {
   imports = [
@@ -32,19 +30,14 @@ in
 
   options = {
     services.etebase-server = {
-      enable = mkOption {
-        type = types.bool;
-        default = false;
-        example = true;
-        description = lib.mdDoc ''
+      enable = mkEnableOption (mdDoc ''
           Whether to enable the Etebase server.
 
           Once enabled you need to create an admin user by invoking the
           shell command `etebase-server createsuperuser` with
           the user specified by the `user` option or a superuser.
           Then you can login and create accounts on your-etebase-server.com/admin
-        '';
-      };
+      '');
 
       dataDir = mkOption {
         type = types.str;
@@ -110,7 +103,7 @@ in
             allowed_hosts = {
               allowed_host1 = mkOption {
                 type = types.str;
-                default = "0.0.0.0";
+                default = "127.0.0.1";
                 example = "localhost";
                 description = lib.mdDoc ''
                   The main host that is allowed access.
@@ -149,12 +142,6 @@ in
           };
         };
       };
-
-      user = mkOption {
-        type = types.str;
-        default = defaultUser;
-        description = lib.mdDoc "User under which Etebase server runs.";
-      };
     };
   };
 
@@ -171,19 +158,16 @@ in
       '')
     ];
 
-    systemd.tmpfiles.rules = [
-      "d '${cfg.dataDir}' - ${cfg.user} ${config.users.users.${cfg.user}.group} - -"
-    ];
-
     systemd.services.etebase-server = {
       description = "An Etebase (EteSync 2.0) server";
       after = [ "network.target" "systemd-tmpfiles-setup.service" ];
       wantedBy = [ "multi-user.target" ];
       path = [ pythonEnv ];
       serviceConfig = {
-        User = cfg.user;
+        User = "etebase-server";
+        DynamicUser = true;
         Restart = "always";
-        WorkingDirectory = cfg.dataDir;
+        StateDirectory = cfg.dataDir;
       };
       environment = {
         ETEBASE_EASY_CONFIG_PATH = configIni;
@@ -201,7 +185,7 @@ in
         let
           networking = if cfg.unixSocket != null
           then "-u ${cfg.unixSocket}"
-          else "-b 0.0.0.0 -p ${toString cfg.port}";
+          else "-b 127.0.0.1 -p ${toString cfg.port}";
         in ''
           cd "${pythonEnv}/lib/etebase-server";
           daphne ${networking} \
@@ -209,16 +193,6 @@ in
         '';
     };
 
-    users = optionalAttrs (cfg.user == defaultUser) {
-      users.${defaultUser} = {
-        isSystemUser = true;
-        group = defaultUser;
-        home = cfg.dataDir;
-      };
-
-      groups.${defaultUser} = {};
-    };
-
     networking.firewall = mkIf cfg.openFirewall {
       allowedTCPPorts = [ cfg.port ];
     };
