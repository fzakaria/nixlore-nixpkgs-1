From: "psondej" <patryk.sondej@grupawp.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/certmonger: init
Date: Thu, 22 Feb 2024 23:52:12 +0000
Message-ID: <290729.patch.652b3fd3b440@nixpkgs.nixlore.dev>
In-Reply-To: <290729@nixpkgs.nixlore.dev>
References: <290729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290729/commits/652b3fd3b44078fa34067cb8748800be658f444b
X-GitHub-Login: patryk4815
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  1 +
 .../modules/services/security/certmonger.nix  | 75 +++++++++++++++++++
 2 files changed, 76 insertions(+)
 create mode 100644 nixos/modules/services/security/certmonger.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index c0bd0b1600b9..57536e39e8ca 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1170,6 +1170,7 @@
   ./services/security/aesmd.nix
   ./services/security/authelia.nix
   ./services/security/certmgr.nix
+  ./services/security/certmonger.nix
   ./services/security/cfssl.nix
   ./services/security/clamav.nix
   ./services/security/endlessh-go.nix
diff --git a/nixos/modules/services/security/certmonger.nix b/nixos/modules/services/security/certmonger.nix
new file mode 100644
index 000000000000..e8427210c183
--- /dev/null
+++ b/nixos/modules/services/security/certmonger.nix
@@ -0,0 +1,75 @@
+{ pkgs, lib, config, ... }:
+let
+  cfg = config.services.certmonger;
+
+  cfgFile = pkgs.writeText "certmonger.conf" cfg.config;
+in
+{
+  options.services.certmonger = {
+    enable = lib.mkEnableOption (lib.mdDoc "certmonger service");
+
+    package = lib.mkOption {
+      type = lib.types.package;
+      default = pkgs.certmonger;
+      defaultText = lib.literalExpression "pkgs.certmonger";
+      description = lib.mdDoc "certmonger package";
+    };
+
+    overrideHosts = lib.mkOption {
+      type = lib.types.bool;
+      default = true;
+      description = lib.mdDoc ''
+        Remove /etc/hosts entries for "127.0.0.2" and "::1" defined in nixos/modules/config/networking.nix
+        networking.fqdn must be able to resolve their hostnames to their IP addresses, through PTR records
+        or /etc/hosts entries. Overwise IPA krb5 Keytab will try register as localhost.
+      '';
+    };
+
+    config = lib.mkOption {
+      type = lib.types.lines;
+      description = lib.mdDoc ''
+        Contents of {file}`certmonger.conf`.
+
+        The certmonger.conf file contains default settings used by certmonger.
+        Its format is more or less that of a typical INI-style file.
+        The only sections currently of note are named defaults, selfsign and local.
+
+        For more details see {manpage}`certmonger.conf(5)`.
+      '';
+      default = "";
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    networking.hosts = lib.mkIf cfg.overrideHosts {
+      "127.0.0.2" = lib.mkForce [ ];
+      "::1" = lib.mkForce [ ];
+    };
+
+    environment.systemPackages = [ cfg.package ];
+
+    environment.etc."certmonger/certmonger.conf".source = cfgFile;
+
+    systemd.services.certmonger = {
+      after = [ "network.target" "dbus.service" ];
+      partOf = [ "dbus.service" ];
+      wantedBy = [ "multi-user.target" ];
+
+      restartTriggers = [ cfgFile ];
+      environment = {
+        CERTMONGER_CONFIG_DIR = "/etc/certmonger";
+      };
+
+      serviceConfig = {
+        Type = "dbus";
+        StateDirectory = "certmonger";
+        RuntimeDirectory = "certmonger";
+        StateDirectoryMode = "0750";
+        RuntimeDirectoryMode = "0750";
+        PIDFile = "/run/certmonger/certmonger.pid";
+        ExecStart = "${cfg.package}/bin/certmonger -S -p /run/certmonger/certmonger.pid -n";
+        BusName = "org.fedorahosted.certmonger";
+      };
+    };
+  };
+}
