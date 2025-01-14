From: "James Earl Douglas" <james@earldouglas.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/minidlna: add options for user and group
Date: Tue, 14 Jan 2025 01:44:55 +0000
Message-ID: <373604.patch.144f1edb62d4@nixpkgs.nixlore.dev>
In-Reply-To: <373604@nixpkgs.nixlore.dev>
References: <373604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373604/commits/144f1edb62d428212afb6cb8fbd5b43e50b43e83
X-GitHub-Login: earldouglas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds configuration options to specify the user/group to use for
running the MiniDLNA daemon.

The default `minidlna` user/group will not be created when a different
user/group is specified.

Co-authored-by: Arne Keller <2012gdwu+github@posteo.de>
---
 .../modules/services/networking/minidlna.nix  | 37 +++++++++++++++----
 1 file changed, 29 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/networking/minidlna.nix b/nixos/modules/services/networking/minidlna.nix
index d0de6cd4fdc6..52bb7da7a228 100644
--- a/nixos/modules/services/networking/minidlna.nix
+++ b/nixos/modules/services/networking/minidlna.nix
@@ -6,6 +6,8 @@ let
   cfg = config.services.minidlna;
   settingsFormat = pkgs.formats.keyValue { listsAsDuplicateKeys = true; };
   settingsFile = settingsFormat.generate "minidlna.conf" cfg.settings;
+  defaultUser = "minidlna";
+  defaultGroup = defaultUser;
 in
 
 {
@@ -107,6 +109,20 @@ in
     };
   };
 
+  options.services.minidlna.user = mkOption {
+    type = types.str;
+    default = defaultUser;
+    example = "yourUser";
+    description = "Overrides the default user used to run MiniDLNA.  Skips the creation of the default `${defaultUser}` user.";
+  };
+
+  options.services.minidlna.group = mkOption {
+    type = types.str;
+    default = defaultGroup;
+    example = "yourGroup";
+    description = "Overrides the default group used to run MiniDLNA.  Skips the creation of the default `${defaultGroup}` group.";
+  };
+
   imports = [
     (mkRemovedOptionModule [ "services" "minidlna" "config" ] "")
     (mkRemovedOptionModule [ "services" "minidlna" "extraConfig" ] "")
@@ -122,13 +138,18 @@ in
     networking.firewall.allowedTCPPorts = mkIf cfg.openFirewall [ cfg.settings.port ];
     networking.firewall.allowedUDPPorts = mkIf cfg.openFirewall [ 1900 ];
 
-    users.users.minidlna = {
-      description = "MiniDLNA daemon user";
-      group = "minidlna";
-      uid = config.ids.uids.minidlna;
-    };
+    users.users = mkIf (cfg.user == defaultUser) {
+      ${defaultUser} =
+        { group = cfg.group;
+          uid = config.ids.uids.minidlna;
+          description = "MiniDLNA daemon user";
+        };
+     };
 
-    users.groups.minidlna.gid = config.ids.gids.minidlna;
+    users.groups = mkIf (cfg.group == defaultGroup) {
+      ${defaultGroup}.gid =
+        config.ids.gids.minidlna;
+    };
 
     systemd.services.minidlna = {
       description = "MiniDLNA Server";
@@ -136,8 +157,8 @@ in
       after = [ "network.target" ];
 
       serviceConfig = {
-        User = "minidlna";
-        Group = "minidlna";
+        User = cfg.user;
+        Group = cfg.group;
         CacheDirectory = "minidlna";
         RuntimeDirectory = "minidlna";
         PIDFile = "/run/minidlna/pid";
