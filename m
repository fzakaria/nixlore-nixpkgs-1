From: "Thomas" <thomas@mcth.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Change package to add default. Removal of lib.mdDoc since deprecated. Removal of deprecated settings in garage.
Date: Fri, 29 Mar 2024 22:16:07 +0000
Message-ID: <300100.patch.8ea634670dd0@nixpkgs.nixlore.dev>
In-Reply-To: <300100@nixpkgs.nixlore.dev>
References: <300100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300100/commits/8ea634670dd0d798ee819112972e43b0871a47f5
X-GitHub-Login: tcheronneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-servers/garage.nix | 16 +++-------------
 1 file changed, 3 insertions(+), 13 deletions(-)

diff --git a/nixos/modules/services/web-servers/garage.nix b/nixos/modules/services/web-servers/garage.nix
index 63035ba64476..ef2ce4372cc6 100644
--- a/nixos/modules/services/web-servers/garage.nix
+++ b/nixos/modules/services/web-servers/garage.nix
@@ -39,7 +39,7 @@ in
     systemdLoadCredential = mkOption {
       type = types.listOf types.str;
       default = [];
-      description = lib.mdDoc "Optional load credential for systemd. Useful if you want to use sops or agenix to manage your secrets.";
+      description = "Optional load credential for systemd. Useful if you want to use sops or agenix to manage your secrets.";
     };
 
     settings = mkOption {
@@ -59,27 +59,17 @@ in
             description = "The main data storage, put this on your large storage (e.g. high capacity HDD)";
           };
 
-          replication_mode = mkOption {
-            default = "none";
-            type = types.enum ([ "none" "1" "2" "3" "2-dangerous" "3-dangerous" "3-degraded" 1 2 3 ]);
-            apply = v: toString v;
-            description = "Garage replication mode, defaults to none, see: <https://garagehq.deuxfleurs.fr/documentation/reference-manual/configuration/#replication-mode> for reference.";
-          };
-
           rpc_bind_addr = mkOption {
             default = "[::]:3901";
             type = types.str;
-            description = lib.mdDoc "The address and port on which to bind for inter-cluster communications.";
+            description = "The address and port on which to bind for inter-cluster communications.";
           };
         };
       };
       description = "Garage configuration, see <https://garagehq.deuxfleurs.fr/documentation/reference-manual/configuration/> for reference.";
     };
 
-    package = mkOption {
-      type = types.package;
-      description = "Garage package to use, needs to be set explicitly. If you are upgrading from a major version, please read NixOS and Garage release notes for upgrade instructions.";
-    };
+    package = mkPackageOptionMD pkgs "garage" { };
   };
 
   config = mkIf cfg.enable {
