From: "David Casier" <david.casier@aevoo.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/15] [pdns-recursor YAML] pdns-recursor need dir, not file
Date: Wed, 29 Jan 2025 19:59:09 +0000
Message-ID: <377801.patch.3c90fa28b218@nixpkgs.nixlore.dev>
In-Reply-To: <377801@nixpkgs.nixlore.dev>
References: <377801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377801/commits/3c90fa28b21862d6547a4d141fb025ee36df61f9
X-GitHub-Login: dcasier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/networking/pdns-recursor.nix     | 53 +++++++++++++++++--
 1 file changed, 48 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/networking/pdns-recursor.nix b/nixos/modules/services/networking/pdns-recursor.nix
index 01228cd1dbe1..85043f3d2dba 100644
--- a/nixos/modules/services/networking/pdns-recursor.nix
+++ b/nixos/modules/services/networking/pdns-recursor.nix
@@ -10,9 +10,52 @@ with lib;
 let
   cfg = config.services.pdns-recursor;
 
-  configFile = (settingsFormat.generate "recursor.yml" cfg.settings);
+  cfgName = "recursor";
+
+  configDir =
+    pkgs.runCommand "${cfgName}.yml"
+      {
+        nativeBuildInputs = [ pkgs.remarshal ];
+        passAsFile = [ "value" ];
+        value = builtins.toJSON cfg.settings;
+      }
+      ''
+        mkdir "$out"
+        json2yaml -i "$valuePath" -o "$out/${cfgName}.yml"
+      '';
 
   settingsFormat = pkgs.formats.yaml { };
+
+  forwardZone = types.submodule {
+    options = {
+      zone = mkOption {
+        description = ''
+          zone
+        '';
+        type = types.str;
+      };
+      forwarders = mkOption {
+        description = ''
+          forwarders
+        '';
+        type = types.listOf types.str;
+      };
+      recurse = mkOption {
+        description = ''
+          recurse ?
+        '';
+        type = types.bool;
+        default = false;
+      };
+      notify_allowed = mkOption {
+        description = ''
+          Notify allowed ?
+        '';
+        type = types.bool;
+        default = false;
+      };
+    };
+  };
 in
 {
   options.services.pdns-recursor = {
@@ -175,7 +218,7 @@ in
                 };
 
                 forward_zones = mkOption {
-                  type = types.attrs;
+                  type = types.listOf forwardZone;
                   default = { };
                   description = ''
                     DNS zones to be forwarded to other authoritative servers.
@@ -183,7 +226,7 @@ in
                 };
 
                 forward_zones_recurse = mkOption {
-                  type = types.attrs;
+                  type = types.listOf forwardZone;
                   example = {
                     eth = "[::1]:5353";
                   };
@@ -273,7 +316,7 @@ in
 
   config = mkIf cfg.enable {
 
-    environment.etc."pdns-recursor".source = configFile;
+    environment.etc."pdns-recursor".source = configDir;
 
     services.pdns-recursor.settings = mkDefault {
       settings = {
@@ -296,7 +339,7 @@ in
       serviceConfig = {
         ExecStart = [
           ""
-          "${pkgs.pdns-recursor}/bin/pdns_recursor --config-dir=${configFile}"
+          "${pkgs.pdns-recursor}/bin/pdns_recursor --config-dir=${configDir}"
         ];
       };
     };
