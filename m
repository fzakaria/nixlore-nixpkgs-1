From: "Krzysztof Nazarewski" <gpg@kdn.im>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] nixos/netclient: add missing configs, move to common netmaker directory
Date: Thu, 25 Jan 2024 13:36:44 +0000
Message-ID: <283768.patch.3269f911ed30@nixpkgs.nixlore.dev>
In-Reply-To: <283768@nixpkgs.nixlore.dev>
References: <283768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283768/commits/3269f911ed3074b56dca7758d1a7a7b017c35209
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  2 +-
 .../modules/services/networking/netclient.nix | 27 -------
 .../networking/netmaker/netclient.nix         | 74 +++++++++++++++++++
 3 files changed, 75 insertions(+), 28 deletions(-)
 delete mode 100644 nixos/modules/services/networking/netclient.nix
 create mode 100644 nixos/modules/services/networking/netmaker/netclient.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index d340ccaedb83..2f1f9e38aa37 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1030,7 +1030,7 @@
   ./services/networking/ndppd.nix
   ./services/networking/nebula.nix
   ./services/networking/netbird.nix
-  ./services/networking/netclient.nix
+  ./services/networking/netmaker/netclient.nix
   ./services/networking/netmaker/netmaker.nix
   ./services/networking/networkd-dispatcher.nix
   ./services/networking/networkmanager.nix
diff --git a/nixos/modules/services/networking/netclient.nix b/nixos/modules/services/networking/netclient.nix
deleted file mode 100644
index 43b8f07cca04..000000000000
--- a/nixos/modules/services/networking/netclient.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{ config, pkgs, lib, ... }:
-let
-  cfg = config.services.netclient;
-in
-{
-  meta.maintainers = with lib.maintainers; [ wexder ];
-
-  options.services.netclient = {
-    enable = lib.mkEnableOption (lib.mdDoc "Netclient Daemon");
-    package = lib.mkPackageOption pkgs "netclient" { };
-  };
-
-  config = lib.mkIf cfg.enable {
-    environment.systemPackages = [ cfg.package ];
-    systemd.services.netclient = {
-      wantedBy = [ "multi-user.target" ];
-      after = [ "network-online.target" ];
-      description = "Netclient Daemon";
-      serviceConfig = {
-        Type = "simple";
-        ExecStart = "${lib.getExe cfg.package} daemon";
-        Restart = "on-failure";
-        RestartSec = "15s";
-      };
-    };
-  };
-}
diff --git a/nixos/modules/services/networking/netmaker/netclient.nix b/nixos/modules/services/networking/netmaker/netclient.nix
new file mode 100644
index 000000000000..44c0399c3166
--- /dev/null
+++ b/nixos/modules/services/networking/netmaker/netclient.nix
@@ -0,0 +1,74 @@
+{ config, pkgs, lib, ... }:
+let
+  cfg = config.services.netclient;
+in
+{
+  meta.maintainers = with lib.maintainers; [ wexder nazarewk ];
+
+  options.services.netclient = {
+    enable = lib.mkEnableOption (lib.mdDoc "Netclient Daemon");
+    package = lib.mkPackageOption pkgs "netclient" { };
+
+    verbosity = lib.mkOption {
+      type = with lib.types; enum [ 1 2 3 4 ];
+      default = config.services.netmaker.verbosity;
+      defaultText = lib.literalExpression ''config.services.netmaker.verbosity'';
+      description = lib.mdDoc ''
+        Verbosity level of Netclient logging.
+      '';
+    };
+
+    firewall.trusted = lib.mkOption {
+      type = with lib.types; bool;
+      default = true;
+      description = lib.mdDoc ''
+        Trusts all traffic coming from Netmaker interface.
+
+        See the example for setting up your own untrusted rules.
+      '';
+      example = lib.literalExpression ''
+        # setting up untrusted firewall:
+        {
+          services.netclient.firewall.trusted = false;
+
+          networking.firewall.interfaces."''${config.services.netclient.firewall.interface}+" = {
+            allowedTCPPorts = [ 80 443 ];
+            allowedTCPPortRanges = [];
+            allowedUDPPorts = [];
+            allowedUDPPortRanges = [
+              {
+                from = 60000;
+                to = 61000;
+              }
+            ];
+          };
+        }
+      '';
+    };
+    firewall.interface = lib.mkOption {
+      type = with lib.types; str;
+      internal = true;
+      readOnly = true;
+      default = "netmaker";
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+    systemd.services.netclient = {
+      path = let fw = config.networking.firewall; in lib.optionals fw.enable [ fw.package ];
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network-online.target" ];
+      wants = [ "network-online.target" ];
+      description = "Netclient Daemon";
+      serviceConfig = {
+        Type = "simple";
+        ExecStart = "${lib.getExe cfg.package} daemon --verbosity=${builtins.toString cfg.verbosity}";
+        Restart = "on-failure";
+        RestartSec = "15s";
+      };
+    };
+    networking.networkmanager.unmanaged = [ "interface-name:${cfg.firewall.interface}*" ];
+    networking.firewall.trustedInterfaces = with cfg.firewall; lib.optional trusted "${interface}+";
+  };
+}
