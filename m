From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 044/100] nixos/realmd: init
Date: Sat, 18 Jan 2025 19:16:23 +0000
Message-ID: <374868.patch.9107436c3f8d@nixpkgs.nixlore.dev>
In-Reply-To: <374868@nixpkgs.nixlore.dev>
References: <374868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374868/commits/9107436c3f8d29436c5bf21a6700dd84bf2634ee
X-GitHub-Login: jrhahn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix          |  1 +
 nixos/modules/services/misc/realmd.nix | 44 ++++++++++++++++++++++++++
 2 files changed, 45 insertions(+)
 create mode 100644 nixos/modules/services/misc/realmd.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index c95cd32f5a58..6816b26cfb7f 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -858,6 +858,7 @@
   ./services/misc/radarr.nix
   ./services/misc/radicle.nix
   ./services/misc/readarr.nix
+  ./services/misc/realmd.nix
   ./services/misc/redlib.nix
   ./services/misc/redmine.nix
   ./services/misc/renovate.nix
diff --git a/nixos/modules/services/misc/realmd.nix b/nixos/modules/services/misc/realmd.nix
new file mode 100644
index 000000000000..a62bba6e9eef
--- /dev/null
+++ b/nixos/modules/services/misc/realmd.nix
@@ -0,0 +1,44 @@
+{
+  config,
+  pkgs,
+  lib,
+  ...
+}:
+
+let
+  inherit (lib) mkEnableOption mkIf mkPackageOption;
+  cfg = config.services.realmd;
+in
+{
+  options.services.realmd = {
+    enable = mkEnableOption "realmd service for managing system enrollment in Active Directory domains";
+
+    package = mkPackageOption pkgs "realmd" { };
+  };
+
+  config = mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+
+    services.dbus = {
+      enable = true;
+      packages = [ cfg.package ];
+    };
+
+    systemd.services.realmd = {
+      description = "Realm and Domain Configuration";
+      wantedBy = [ "multi-user.target" ];
+      partOf = [ "dbus.service" ];
+      requires = [ "dbus.service" ];
+      after = [
+        "network.target"
+        "dbus.service"
+      ];
+      serviceConfig = {
+        Type = "dbus";
+        BusName = "org.freedesktop.realmd";
+        ExecStart = "${cfg.package}/libexec/realmd";
+        RuntimeDirectory = "realmd";
+      };
+    };
+  };
+}
