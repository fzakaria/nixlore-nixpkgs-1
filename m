From: "oluceps" <i@oluceps.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/cgproxy: init
Date: Mon, 11 Dec 2023 07:36:09 +0000
Message-ID: <273492.patch.04d12b95650f@nixpkgs.nixlore.dev>
In-Reply-To: <273492@nixpkgs.nixlore.dev>
References: <273492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273492/commits/04d12b95650f7c575bb9b7ad9fb5c609c579c9fe
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/networking/cgproxy.nix | 110 ++++++++++++++++++
 2 files changed, 111 insertions(+)
 create mode 100644 nixos/modules/services/networking/cgproxy.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 674707ec69e7..df1ea76daa90 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -892,6 +892,7 @@
   ./services/networking/blocky.nix
   ./services/networking/centrifugo.nix
   ./services/networking/cgit.nix
+  ./services/networking/cgproxy.nix
   ./services/networking/charybdis.nix
   ./services/networking/chisel-server.nix
   ./services/networking/cjdns.nix
diff --git a/nixos/modules/services/networking/cgproxy.nix b/nixos/modules/services/networking/cgproxy.nix
new file mode 100644
index 000000000000..8e8dce0f55c9
--- /dev/null
+++ b/nixos/modules/services/networking/cgproxy.nix
@@ -0,0 +1,110 @@
+{ config, lib, pkgs, ... }:
+
+with lib;
+
+let
+  cfg = config.services.cgproxy;
+  settingsFormat = pkgs.formats.json { };
+  settingsFile = settingsFormat.generate "config.json" cfg.settings;
+in
+{
+
+  options = {
+    services.cgproxy = {
+      enable = mkEnableOption (lib.mdDoc "cgproxy");
+
+      settings = mkOption {
+        description = lib.mdDoc ''
+          options priority:
+          program_noproxy > program_proxy > cgroup_noproxy > cgroup_proxy
+          enable_ipv6 = enable_ipv4 > enable_dns > enable_tcp = enable_udp
+          command cgproxy and cgnoproxy always have highest priority
+
+          See: <https://github.com/springzfx/cgproxy/blob/master/readme.md#configuration>
+        '';
+        default = { };
+        type = types.submodule {
+          freeformType = settingsFormat.type;
+          options = {
+            port = mkOption {
+              type = types.port;
+              default = 12345;
+              defaultText = literalExpression "12345";
+              description = lib.mdDoc "tproxy listenning port";
+            };
+            program_noproxy = mkOption {
+              type = types.listOf types.str;
+              default = [ "v2ray" "qv2ray" ];
+              defaultText = literalExpression ''[ "v2ray" "qv2ray" ]'';
+              description = lib.mdDoc ''
+                Programs that won't be proxied.
+              '';
+            };
+            program_proxy = mkOption {
+              type = types.listOf types.str;
+              default = [ ];
+              defaultText = literalExpression "";
+              description = lib.mdDoc ''
+                Programs that need to be proxied.
+              '';
+            };
+            cgroup_noproxy = mkOption {
+              type = types.listOf types.str;
+              default = [ "/system.slice/v2ray.service" ];
+              defaultText = literalExpression ''"/system.slice/v2ray.service"'';
+              description = lib.mdDoc ''
+                cgroup array that should not be proxied, `/noproxy.slice` is preserved
+              '';
+            };
+
+            cgroup_proxy = mkOption {
+              type = types.listOf types.str;
+              default = [ ];
+              defaultText = literalExpression "";
+              description = lib.mdDoc ''
+                cgroup array that need to be proxied, `/proxy.slice` is preserved
+              '';
+            };
+
+            enable_gateway = mkOption {
+              type = types.bool;
+              default = false;
+              defaultText = literalExpression "false";
+              description = lib.mdDoc ''
+                Enable gateway proxy for local devices.
+              '';
+            };
+
+            enable_dns = mkOption {
+              type = types.bool;
+              default = true;
+              defaultText = literalExpression "true";
+              description = lib.mdDoc ''
+                Enable dns to go through the proxy.
+              '';
+            };
+          };
+
+        };
+      };
+
+      package = mkPackageOptionMD pkgs "cgproxy" { };
+
+    };
+  };
+
+  config = mkIf cfg.enable {
+
+    environment.systemPackages = [ cfg.package ];
+
+    environment.etc."cgproxy/config.json".source = settingsFile;
+
+    systemd.packages = [ cfg.package ];
+
+    systemd.services.cgproxy = {
+      wantedBy = [ "multi-user.target" ];
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [ oluceps ];
+}
