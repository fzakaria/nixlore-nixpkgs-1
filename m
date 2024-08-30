From: "Matei Dibu" <contact@mateidibu.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/vanta: init
Date: Fri, 30 Aug 2024 11:27:23 +0000
Message-ID: <338387.patch.22dbd29121f2@nixpkgs.nixlore.dev>
In-Reply-To: <338387@nixpkgs.nixlore.dev>
References: <338387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338387/commits/22dbd29121f2dea43e837655e81667503feb97eb
X-GitHub-Login: matdibu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix             |  1 +
 nixos/modules/services/security/vanta.nix | 34 +++++++++++++++++++++++
 2 files changed, 35 insertions(+)
 create mode 100644 nixos/modules/services/security/vanta.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 210ca98e2f27..d70112389990 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1325,6 +1325,7 @@
   ./services/security/torify.nix
   ./services/security/torsocks.nix
   ./services/security/usbguard.nix
+  ./services/security/vanta.nix
   ./services/security/vault.nix
   ./services/security/vault-agent.nix
   ./services/security/vaultwarden/default.nix
diff --git a/nixos/modules/services/security/vanta.nix b/nixos/modules/services/security/vanta.nix
new file mode 100644
index 000000000000..4a193ec533a4
--- /dev/null
+++ b/nixos/modules/services/security/vanta.nix
@@ -0,0 +1,34 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.vanta-agent;
+in
+{
+  options = {
+    services.vanta-agent = {
+      enable = lib.mkEnableOption "Vanta Agent";
+      package = lib.mkPackageOption pkgs "vanta-agent" { };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+
+    systemd.packages = [ cfg.package ];
+
+    systemd.tmpfiles.rules = [
+      "L+ /var/vanta - - - - /var/lib/vanta"
+    ];
+
+    systemd.services.vanta.serviceConfig = {
+      StateDirectory = "vanta";
+      ExecStartPre = [
+        "${pkgs.bash}/bin/bash -c 'cp ${cfg.package}/var/vanta/* /var/vanta/'"
+      ];
+    };
+  };
+}
