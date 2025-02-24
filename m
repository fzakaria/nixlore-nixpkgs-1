From: "Christoph Heiss" <christoph@c8h4.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/conduwuit: drop useless `user` and `group` option
Date: Mon, 24 Feb 2025 19:27:34 +0000
Message-ID: <384844.patch.2b7d024d1c8f@nixpkgs.nixlore.dev>
In-Reply-To: <384844@nixpkgs.nixlore.dev>
References: <384844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384844/commits/2b7d024d1c8f50579c7003922e82b5cb74f20968
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As conduwuit uses `DynamicUser=true`, the `User=` and `Group=` systemd
option do not have any effect anyway. (Actually, in such a case they
can be used to override the names of the transiently-managed user and
group. If unset, they are derived from the unit name, so no actual
change here.)

It makes the service definition quite a bit slicker.

Signed-off-by: Christoph Heiss <christoph@c8h4.io>
---
 nixos/modules/services/matrix/conduwuit.nix | 57 ++++++---------------
 1 file changed, 15 insertions(+), 42 deletions(-)

diff --git a/nixos/modules/services/matrix/conduwuit.nix b/nixos/modules/services/matrix/conduwuit.nix
index b4d9fdd1c95e..241e2df8ab93 100644
--- a/nixos/modules/services/matrix/conduwuit.nix
+++ b/nixos/modules/services/matrix/conduwuit.nix
@@ -6,8 +6,6 @@
 }:
 let
   cfg = config.services.conduwuit;
-  defaultUser = "conduwuit";
-  defaultGroup = "conduwuit";
 
   format = pkgs.formats.toml { };
   configFile = format.generate "conduwuit.toml" cfg.settings;
@@ -17,22 +15,6 @@ in
   options.services.conduwuit = {
     enable = lib.mkEnableOption "conduwuit";
 
-    user = lib.mkOption {
-      type = lib.types.nonEmptyStr;
-      description = ''
-        The user {command}`conduwuit` is run as.
-      '';
-      default = defaultUser;
-    };
-
-    group = lib.mkOption {
-      type = lib.types.nonEmptyStr;
-      description = ''
-        The group {command}`conduwuit` is run as.
-      '';
-      default = defaultGroup;
-    };
-
     extraEnvironment = lib.mkOption {
       type = lib.types.attrsOf lib.types.str;
       description = "Extra Environment variables to pass to the conduwuit server.";
@@ -171,6 +153,19 @@ in
     };
   };
 
+  imports = [
+    (lib.mkRemovedOptionModule [
+      "services"
+      "conduwuit"
+      "user"
+    ] "Removed without replacement, as the option did not have any effect.")
+    (lib.mkRemovedOptionModule [
+      "services"
+      "conduwuit"
+      "group"
+    ] "Removed without replacement, as the option did not have any effect.")
+  ];
+
   config = lib.mkIf cfg.enable {
     assertions = [
       {
@@ -181,44 +176,22 @@ in
           Leave one of the two options unset or explicitly set them to `null`.
         '';
       }
-      {
-        assertion = cfg.user != defaultUser -> config ? users.users.${cfg.user};
-        message = "If `services.conduwuit.user` is changed, the configured user must already exist.";
-      }
-      {
-        assertion = cfg.group != defaultGroup -> config ? users.groups.${cfg.group};
-        message = "If `services.conduwuit.group` is changed, the configured group must already exist.";
-      }
     ];
 
-    users.users = lib.mkIf (cfg.user == defaultUser) {
-      ${defaultUser} = {
-        group = cfg.group;
-        home = cfg.settings.global.database_path;
-        isSystemUser = true;
-      };
-    };
-
-    users.groups = lib.mkIf (cfg.group == defaultGroup) {
-      ${defaultGroup} = { };
-    };
-
     systemd.services.conduwuit = {
       description = "Conduwuit Matrix Server";
       documentation = [ "https://conduwuit.puppyirl.gay/" ];
       wantedBy = [ "multi-user.target" ];
       wants = [ "network-online.target" ];
       after = [ "network-online.target" ];
-      environment = lib.mkMerge ([
+      environment = lib.mkMerge [
         { CONDUWUIT_CONFIG = configFile; }
         cfg.extraEnvironment
-      ]);
+      ];
       startLimitBurst = 5;
       startLimitIntervalSec = 60;
       serviceConfig = {
         DynamicUser = true;
-        User = cfg.user;
-        Group = cfg.group;
 
         DevicePolicy = "closed";
         LockPersonality = true;
