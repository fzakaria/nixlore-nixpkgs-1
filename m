From: "Thomas" <thomas@mcth.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/garage: Adding LoadCredential and default RPC
Date: Fri, 29 Mar 2024 22:16:06 +0000
Message-ID: <300100.patch.665310d250c0@nixpkgs.nixlore.dev>
In-Reply-To: <300100@nixpkgs.nixlore.dev>
References: <300100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300100/commits/665310d250c0dcff2591212e43aae63c039fb201
X-GitHub-Login: tcheronneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-servers/garage.nix | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-servers/garage.nix b/nixos/modules/services/web-servers/garage.nix
index 39ea8f21b126..63035ba64476 100644
--- a/nixos/modules/services/web-servers/garage.nix
+++ b/nixos/modules/services/web-servers/garage.nix
@@ -10,7 +10,7 @@ in
 {
   meta = {
     doc = ./garage.md;
-    maintainers = with pkgs.lib.maintainers; [ raitobezarius ];
+    maintainers = with pkgs.lib.maintainers; [ raitobezarius tcheronneau ];
   };
 
   options.services.garage = {
@@ -36,6 +36,12 @@ in
       description = "Garage log level, see <https://garagehq.deuxfleurs.fr/documentation/quick-start/#launching-the-garage-server> for examples.";
     };
 
+    systemdLoadCredential = mkOption {
+      type = types.listOf types.str;
+      default = [];
+      description = lib.mdDoc "Optional load credential for systemd. Useful if you want to use sops or agenix to manage your secrets.";
+    };
+
     settings = mkOption {
       type = types.submodule {
         freeformType = toml.type;
@@ -59,6 +65,12 @@ in
             apply = v: toString v;
             description = "Garage replication mode, defaults to none, see: <https://garagehq.deuxfleurs.fr/documentation/reference-manual/configuration/#replication-mode> for reference.";
           };
+
+          rpc_bind_addr = mkOption {
+            default = "[::]:3901";
+            type = types.str;
+            description = lib.mdDoc "The address and port on which to bind for inter-cluster communications.";
+          };
         };
       };
       description = "Garage configuration, see <https://garagehq.deuxfleurs.fr/documentation/reference-manual/configuration/> for reference.";
@@ -71,6 +83,7 @@ in
   };
 
   config = mkIf cfg.enable {
+
     environment.etc."garage.toml" = {
       source = configFile;
     };
@@ -103,6 +116,7 @@ in
         ProtectHome = true;
         NoNewPrivileges = true;
         EnvironmentFile = lib.optional (cfg.environmentFile != null) cfg.environmentFile;
+        LoadCredential = [] ++ cfg.systemdLoadCredential;
       };
       environment = {
         RUST_LOG = lib.mkDefault "garage=${cfg.logLevel}";
