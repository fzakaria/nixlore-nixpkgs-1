From: "hashaam-011" <hashaamkhan975@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fix #393873
Date: Sat, 12 Apr 2025 23:30:09 +0000
Message-ID: <398233.patch.d27d37084fe2@nixpkgs.nixlore.dev>
In-Reply-To: <398233@nixpkgs.nixlore.dev>
References: <398233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398233/commits/d27d37084fe284388b81b8d00681aec87c3634c8
X-GitHub-Login: hashaam-011
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 masterkey                                   |   1 +
 nixos/modules/services/web-apps/zitadel.nix | 113 ++++++++------------
 zitadel-test.nix                            |  22 ++++
 zitadel-test.nix                            |  22 ++++
 4 files changed, 91 insertions(+), 67 deletions(-)
 create mode 100644 masterkey
 create mode 100644 zitadel-test.nix
 create mode 100644 zitadel-test.nix 

diff --git a/masterkey b/masterkey
new file mode 100644
index 000000000000..d7e3aa5a78f9
--- /dev/null
+++ b/masterkey
@@ -0,0 +1 @@
+AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
\ No newline at end of file
diff --git a/nixos/modules/services/web-apps/zitadel.nix b/nixos/modules/services/web-apps/zitadel.nix
index c097d36d9039..fa069b4c7bab 100644
--- a/nixos/modules/services/web-apps/zitadel.nix
+++ b/nixos/modules/services/web-apps/zitadel.nix
@@ -1,27 +1,15 @@
-{
-  config,
-  pkgs,
-  lib,
-  ...
-}:
+{ config, pkgs, lib, ... }:
 
 let
   cfg = config.services.zitadel;
 
   settingsFormat = pkgs.formats.yaml { };
-in
-{
+in {
   options.services.zitadel =
-    let
-      inherit (lib)
-        mkEnableOption
-        mkOption
-        mkPackageOption
-        types
-        ;
-    in
-    {
-      enable = mkEnableOption "ZITADEL, a user and identity access management platform";
+    let inherit (lib) mkEnableOption mkOption mkPackageOption types;
+    in {
+      enable = mkEnableOption
+        "ZITADEL, a user and identity access management platform";
 
       package = mkPackageOption pkgs "ZITADEL" { default = [ "zitadel" ]; };
 
@@ -54,11 +42,7 @@ in
       };
 
       tlsMode = mkOption {
-        type = types.enum [
-          "external"
-          "enabled"
-          "disabled"
-        ];
+        type = types.enum [ "external" "enabled" "disabled" ];
         default = "external";
         example = "enabled";
         description = ''
@@ -185,51 +169,46 @@ in
     };
 
   config = lib.mkIf cfg.enable {
-    assertions = [
-      {
-        assertion =
-          cfg.tlsMode == "enabled"
-          -> (
-            (cfg.settings.TLS.Key != null || cfg.settings.TLS.KeyPath != null)
-            && (cfg.settings.TLS.Cert != null || cfg.settings.TLS.CertPath != null)
-          );
-        message = ''
-          A TLS certificate and key must be configured in
-          services.zitadel.settings.TLS if services.zitadel.tlsMode is enabled.
-        '';
-      }
-    ];
-
-    networking.firewall.allowedTCPPorts = lib.mkIf cfg.openFirewall [ cfg.settings.Port ];
-
-    systemd.services.zitadel =
-      let
-        configFile = settingsFormat.generate "config.yaml" cfg.settings;
-        stepsFile = settingsFormat.generate "steps.yaml" cfg.steps;
-
-        args = lib.cli.toGNUCommandLineShell { } {
-          config = cfg.extraSettingsPaths ++ [ configFile ];
-          steps = cfg.extraStepsPaths ++ [ stepsFile ];
-          masterkeyFile = cfg.masterKeyFile;
-          inherit (cfg) tlsMode;
-        };
-      in
-      {
-        description = "ZITADEL identity access management";
-        path = [ cfg.package ];
-        wantedBy = [ "multi-user.target" ];
-
-        script = ''
-          zitadel start-from-init ${args}
-        '';
-
-        serviceConfig = {
-          Type = "simple";
-          User = cfg.user;
-          Group = cfg.group;
-          Restart = "on-failure";
-        };
+    assertions = [{
+      assertion = cfg.tlsMode == "enabled"
+        -> ((cfg.settings.TLS.Key != null || cfg.settings.TLS.KeyPath != null)
+          && (cfg.settings.TLS.Cert != null || cfg.settings.TLS.CertPath
+            != null));
+      message = ''
+        A TLS certificate and key must be configured in
+        services.zitadel.settings.TLS if services.zitadel.tlsMode is enabled.
+      '';
+    }];
+
+    networking.firewall.allowedTCPPorts =
+      lib.mkIf cfg.openFirewall [ cfg.settings.Port ];
+
+    systemd.services.zitadel = let
+      configFile = settingsFormat.generate "config.yaml" cfg.settings;
+      stepsFile = settingsFormat.generate "steps.yaml" cfg.steps;
+
+      args = lib.cli.toGNUCommandLineShell { } {
+        config = cfg.extraSettingsPaths ++ [ configFile ];
+        steps = cfg.extraStepsPaths ++ [ stepsFile ];
+        masterkeyFile = cfg.masterKeyFile;
+        inherit (cfg) tlsMode;
       };
+    in {
+      description = "ZITADEL identity access management";
+      path = [ cfg.package ];
+      wantedBy = [ "multi-user.target" ];
+
+      script = ''
+        zitadel start-from-init ${args}
+      '';
+
+      serviceConfig = {
+        Type = "simple";
+        User = cfg.user;
+        Group = cfg.group;
+        Restart = "on-failure";
+      };
+    };
 
     users.users.zitadel = lib.mkIf (cfg.user == "zitadel") {
       isSystemUser = true;
diff --git a/zitadel-test.nix b/zitadel-test.nix
new file mode 100644
index 000000000000..1384ee8319ee
--- /dev/null
+++ b/zitadel-test.nix
@@ -0,0 +1,22 @@
+let
+  nixpkgs = import ./. { system = "x86_64-linux"; };
+  evalConfig = import (nixpkgs.path + "/nixos/lib/eval-config.nix");
+in evalConfig {
+  system = "x86_64-linux";
+  modules = [
+    ./nixos/modules/services/web-apps/zitadel.nix
+    {
+      services.zitadel = {
+        enable = true;
+        databaseName = "zitadel";
+        databaseUser = "zitadel";
+        databasePassword = "zitadel";
+        masterKeyFile = "${./masterkey}";
+        settings = { Port = 8080; };
+      };
+      services.postgresql.enable = true;
+      networking.firewall.allowedTCPPorts = [ 8080 ];
+      system.stateVersion = "25.05";
+    }
+  ];
+}
diff --git a/zitadel-test.nix  b/zitadel-test.nix 
new file mode 100644
index 000000000000..9b2a3cf5e340
--- /dev/null
+++ b/zitadel-test.nix 	
@@ -0,0 +1,22 @@
+let
+  nixpkgs = import ./. { system = "x86_64-linux"; };
+  evalConfig = import (nixpkgs.path + "/nixos/lib/eval-config.nix");
+in
+evalConfig {
+  system = "x86_64-linux";
+  modules = [
+    ./nixos/modules/services/security/zitadel.nix
+    {
+      services.zitadel = {
+        enable = true;
+        databaseName = "zitadel";
+        databaseUser = "zitadel";
+        databasePassword = "zitadel";
+      };
+      services.postgresql.enable = true;
+      networking.firewall.allowedTCPPorts = [ 8080 ];
+      system.stateVersion = "25.05";
+    }
+  ];
+}
+
