From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/localsend: init module
Date: Thu, 11 Jul 2024 20:35:59 +0000
Message-ID: <326378.patch.88839916546b@nixpkgs.nixlore.dev>
In-Reply-To: <326378@nixpkgs.nixlore.dev>
References: <326378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326378/commits/88839916546ba7996b88a8a74605cc7f8b81173d
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix        |  1 +
 nixos/modules/programs/localsend.nix | 43 ++++++++++++++++++++++++++++
 2 files changed, 44 insertions(+)
 create mode 100644 nixos/modules/programs/localsend.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index eb2f049985c9..d8d7b872a3e0 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -225,6 +225,7 @@
   ./programs/less.nix
   ./programs/liboping.nix
   ./programs/light.nix
+  ./programs/localsend.nix
   ./programs/mdevctl.nix
   ./programs/mepo.nix
   ./programs/mininet.nix
diff --git a/nixos/modules/programs/localsend.nix b/nixos/modules/programs/localsend.nix
new file mode 100644
index 000000000000..c6316a578ddd
--- /dev/null
+++ b/nixos/modules/programs/localsend.nix
@@ -0,0 +1,43 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.programs.localsend;
+in
+{
+
+  options = {
+    programs.localsend = {
+      enable = lib.mkEnableOption "localsend";
+
+      package = lib.mkPackageOption pkgs "localsend" {};
+
+      openFirewall = lib.mkEnableOption "the default ports in the firewall for localsend" // {
+        default = true;
+      };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    services.avahi = {
+      enable = true;
+      publish = {
+        enable = true;
+        userServices = true;
+      };
+    };
+
+    environment.systemPackages = [ cfg.package ];
+
+    networking.firewall = lib.mkIf cfg.openFirewall {
+      allowedTCPPorts = [ 53317 ];
+      allowedUDPPorts = [ 53317 ];
+    };
+  };
+
+  meta.maintainers = pkgs.localsend.meta.maintainers;
+}
