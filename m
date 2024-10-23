From: "Ayman Bagabas" <ayman.bagabas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prowlarr: add user, group, and dataDir options
Date: Wed, 23 Oct 2024 13:43:06 +0000
Message-ID: <350715.patch.bcd60235f246@nixpkgs.nixlore.dev>
In-Reply-To: <350715@nixpkgs.nixlore.dev>
References: <350715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350715/commits/bcd60235f246a7a9d4783142dcab085ee0b42821
X-GitHub-Login: aymanbagabas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit adds the `user`, `group`, and `dataDir` options to the
Prowlarr service module to allow changing the user and group that own
the Prowlarr process and data files, and the directory where Prowlarr
stores its data files.
---
 nixos/modules/services/misc/prowlarr.nix | 40 +++++++++++++++++++++---
 1 file changed, 36 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/misc/prowlarr.nix b/nixos/modules/services/misc/prowlarr.nix
index e37f0dc36d14..0de2b77345da 100644
--- a/nixos/modules/services/misc/prowlarr.nix
+++ b/nixos/modules/services/misc/prowlarr.nix
@@ -13,15 +13,38 @@ in
 
       package = mkPackageOption pkgs "prowlarr" { };
 
+      dataDir = mkOption {
+        type = types.str;
+        default = "/var/lib/prowlarr/.config/Prowlarr";
+        description = "The directory where prowlarr stores its data files.";
+      };
+
       openFirewall = mkOption {
         type = types.bool;
         default = false;
         description = "Open ports in the firewall for the Prowlarr web interface.";
       };
+
+      user = mkOption {
+        type = types.str;
+        default = "prowlarr";
+        description = "User account under which Prowlarr runs.";
+      };
+
+      group = mkOption {
+        type = types.str;
+        default = "prowlarr";
+        description = "Group under which Prowlarr runs.";
+      };
     };
   };
 
   config = mkIf cfg.enable {
+    systemd.tmpfiles.settings."10-prowlarr".${cfg.dataDir}.d = {
+      inherit (cfg) user group;
+      mode = "0700";
+    };
+
     systemd.services.prowlarr = {
       description = "Prowlarr";
       after = [ "network.target" ];
@@ -29,16 +52,25 @@ in
 
       serviceConfig = {
         Type = "simple";
-        DynamicUser = true;
-        StateDirectory = "prowlarr";
-        ExecStart = "${lib.getExe cfg.package} -nobrowser -data=/var/lib/prowlarr";
+        User = cfg.user;
+        Group = cfg.group;
+        ExecStart = "${lib.getExe cfg.package} -nobrowser -data='${cfg.dataDir}'";
         Restart = "on-failure";
       };
-      environment.HOME = "/var/empty";
     };
 
     networking.firewall = mkIf cfg.openFirewall {
       allowedTCPPorts = [ 9696 ];
     };
+
+    users.users = mkIf (cfg.user == "prowlarr") {
+      prowlarr = {
+        isSystemUser = true;
+        group = cfg.group;
+        home = cfg.dataDir;
+      };
+    };
+
+    users.groups = mkIf (cfg.group == "prowlarr") { prowlarr = { }; };
   };
 }
