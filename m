From: "harrys522" <hsackman@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 044/100] Service implementation for xnode admin service.
Date: Mon, 05 Aug 2024 04:06:53 +0000
Message-ID: <332392.patch.580f13a4a6c7@nixpkgs.nixlore.dev>
In-Reply-To: <332392@nixpkgs.nixlore.dev>
References: <332392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332392/commits/580f13a4a6c74f117b935baea00231f032340a17
X-GitHub-Login: harrys522
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/openmesh/xnode/admin.nix | 31 +++++++++----------
 systems/iso.nix                               |  6 ++++
 2 files changed, 21 insertions(+), 16 deletions(-)

diff --git a/repo/modules/services/openmesh/xnode/admin.nix b/repo/modules/services/openmesh/xnode/admin.nix
index 5cd8abbd11c5..5c112a793af6 100644
--- a/repo/modules/services/openmesh/xnode/admin.nix
+++ b/repo/modules/services/openmesh/xnode/admin.nix
@@ -14,7 +14,7 @@ in
 
     localDir = mkOption {
       type = types.str;
-      default = "/xnode/config.nix";
+      default = "/var/lib/openmesh/config.nix";
       description = "Local repository for nix configurations, typically a cloned git repository.";
     };
 
@@ -26,31 +26,30 @@ in
 
     remoteDir = mkOption {
       type = types.str;
-      default = "openmesh.network/xnode/";
+      default = "openmesh.network/xnodes/functions";
       description = "The remote repository to pull down a configuration from.";
     };
 
     searchInterval = mkOption {
       type = types.int;
-      default = 120;
+      default = 0;
       description = "Number of seconds between fetching for changes to configuration.";
     };
-
-    serviceConfig = {
-      DynamicUser = true;
-      Restart = "always";
-      ExecStart = "${package}/src/nix_rebuilder.py \
-                  ${localDir} ${remoteDir} ${searchInterval}         
-                  ";
-    };
+    # Todo: UUID + PSK implementation
   };
 
   config = lib.mkIf cfg.enable {
-    environment.systemPackages = [ cfg.package ];
-
-#    systemd.services.openmesh-xnode-admin = {
-#      serviceConfig = cfg.serviceConfig
-#    }
+    #environment.systemPackages = [ cfg.package ];
+
+    systemd.services.openmesh-xnode-admin = {
+      serviceConfig = {
+        DynamicUser = true;
+        Restart = "always";
+        ExecStart = "${cfg.package}/src/nix_rebuilder.py \
+                    ${cfg.localDir} ${cfg.remoteDir} ${toString cfg.searchInterval}
+                    "; 
+      };
+    };
 
   };
 }
diff --git a/systems/iso.nix b/systems/iso.nix
index 8e45b1717b0a..9b27b62a7234 100644
--- a/systems/iso.nix
+++ b/systems/iso.nix
@@ -1,6 +1,9 @@
 { inputs, ... }@flakeContext:
 let
   isoModule = { config, lib, pkgs, ... }: {
+    imports = [
+      ../repo/modules/services/openmesh/xnode/admin.nix
+    ];
     config = {
       documentation = {
         nixos = {
@@ -14,6 +17,9 @@ let
         getty = {
           greetingLine = ''<<< Welcome to Openmesh Xnode/OS ${config.system.nixos.label} (\m) - \l >>>'';
         };
+        openmesh.xnode.admin = {
+          enable = true;
+        };
       };
       boot = {
         loader = {
