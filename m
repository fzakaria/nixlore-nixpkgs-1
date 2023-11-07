From: "Dmytro Kyrychuk" <dmytro@kyrych.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/spice-vdagent: init
Date: Tue, 07 Nov 2023 15:37:56 +0000
Message-ID: <266080.patch.3fe181cd9532@nixpkgs.nixlore.dev>
In-Reply-To: <266080@nixpkgs.nixlore.dev>
References: <266080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266080/commits/3fe181cd95323bcf9c8f7b83c78579da82b280d2
X-GitHub-Login: dmytrokyrychuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This service can be used in place of the autostart .desktop file
that comes with spice-vdagent package. Upstream package ships
a similar systemd service since 0.22.0.
---
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/services/misc/spice-vdagent.nix | 27 +++++++++++++++++++
 .../modules/services/misc/spice-vdagentd.nix  |  4 +--
 3 files changed, 30 insertions(+), 2 deletions(-)
 create mode 100644 nixos/modules/services/misc/spice-vdagent.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 81b7b981a446..9ad92cb2bcba 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -739,6 +739,7 @@
   ./services/misc/sonarr.nix
   ./services/misc/sourcehut
   ./services/misc/spice-autorandr.nix
+  ./services/misc/spice-vdagent.nix
   ./services/misc/spice-vdagentd.nix
   ./services/misc/spice-webdavd.nix
   ./services/misc/ssm-agent.nix
diff --git a/nixos/modules/services/misc/spice-vdagent.nix b/nixos/modules/services/misc/spice-vdagent.nix
new file mode 100644
index 000000000000..e21a56b7c830
--- /dev/null
+++ b/nixos/modules/services/misc/spice-vdagent.nix
@@ -0,0 +1,27 @@
+{ config, pkgs, lib, ... }:
+
+with lib;
+let
+  cfg = config.services.spice-vdagent;
+in
+{
+  options = {
+    services.spice-vdagent = {
+      enable = mkEnableOption (lib.mdDoc "Spice guest vdagent user daemon");
+    };
+  };
+
+  config = mkIf cfg.enable {
+
+    environment.systemPackages = [ pkgs.spice-vdagent ];
+
+    systemd.user.services.spice-vdagent = {
+      description = "spice-vdagent user daemon";
+      wantedBy = [ "spice-vdagentd.target" ];
+      after = [ "spice-vdagentd.service" ];
+      serviceConfig = {
+        ExecStart = "${pkgs.spice-vdagent}/bin/spice-vdagent --foreground";
+      };
+    };
+  };
+}
diff --git a/nixos/modules/services/misc/spice-vdagentd.nix b/nixos/modules/services/misc/spice-vdagentd.nix
index bde64847d89e..174aa15948fb 100644
--- a/nixos/modules/services/misc/spice-vdagentd.nix
+++ b/nixos/modules/services/misc/spice-vdagentd.nix
@@ -7,7 +7,7 @@ in
 {
   options = {
     services.spice-vdagentd = {
-      enable = mkEnableOption (lib.mdDoc "Spice guest vdagent daemon");
+      enable = mkEnableOption (lib.mdDoc "Spice guest vdagent system daemon");
     };
   };
 
@@ -16,7 +16,7 @@ in
     environment.systemPackages = [ pkgs.spice-vdagent ];
 
     systemd.services.spice-vdagentd = {
-      description = "spice-vdagent daemon";
+      description = "spice-vdagent system daemon";
       wantedBy = [ "graphical.target" ];
       preStart = ''
         mkdir -p "/run/spice-vdagentd/"
