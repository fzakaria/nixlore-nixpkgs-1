From: "oluceps" <i@oluceps.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/juicity: init
Date: Mon, 18 Mar 2024 18:20:40 +0000
Message-ID: <296972.patch.ff155b35af48@nixpkgs.nixlore.dev>
In-Reply-To: <296972@nixpkgs.nixlore.dev>
References: <296972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296972/commits/ff155b35af487e36a6d3e6795f2249dc7d538b40
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Aleksana <alexander.huang.y@gmail.com>
Co-authored-by: h7x4 <h7x4@nani.wtf>
---
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/networking/juicity.nix | 106 ++++++++++++++++++
 2 files changed, 107 insertions(+)
 create mode 100644 nixos/modules/services/networking/juicity.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 0537dbf3ad1c..2ff0d91a9b66 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1084,6 +1084,7 @@
   ./services/networking/iscsi/target.nix
   ./services/networking/ivpn.nix
   ./services/networking/iwd.nix
+  ./services/networking/juicity.nix
   ./services/networking/jibri/default.nix
   ./services/networking/jicofo.nix
   ./services/networking/jigasi.nix
diff --git a/nixos/modules/services/networking/juicity.nix b/nixos/modules/services/networking/juicity.nix
new file mode 100644
index 000000000000..afffa1d8972c
--- /dev/null
+++ b/nixos/modules/services/networking/juicity.nix
@@ -0,0 +1,106 @@
+{
+  pkgs,
+  config,
+  lib,
+  ...
+}:
+let
+  inherit (lib)
+    mkOption
+    types
+    mkPackageOption
+    nameValuePair
+    mkEnableOption
+    mapAttrs'
+    optional
+    mkIf
+    ;
+  cfg = config.services.juicity;
+in
+{
+  meta = {
+    maintainers = with lib.maintainers; [ oluceps ];
+  };
+
+  options.services.juicity = {
+    instances = mkOption {
+      description = "list of juicity instance";
+      type = types.attrsOf (
+        types.submodule {
+          options = {
+            enable = mkEnableOption "enable this juicity instance";
+            package = mkPackageOption pkgs "juicity" { };
+            credentials = mkOption {
+              type = types.listOf types.str;
+              default = [ ];
+              description = ''
+                Load extra credentials.
+                Could be written as systemd `LoadCredentials` format e.g.
+                `["key:/etc/juicity-key"]` and access in config with
+                `/run/credentials/juicity-$\{name}.service/key`
+              '';
+            };
+            openFirewall = mkOption {
+              type = with types; nullOr port;
+              default = null;
+              description = "Open firewall port";
+            };
+            serve = mkEnableOption "using `juicity-server` instead of `juicity-client`";
+            configFile = mkOption {
+              type = types.str;
+              default = "/etc/juicity/server.json";
+              description = "Config file location, absolute path";
+            };
+          };
+        }
+      );
+      default = { };
+    };
+  };
+
+  config = mkIf (cfg.instances != { }) {
+    environment.systemPackages = lib.concatMap (s: optional s.enable s.package) (
+      builtins.attrValues cfg.instances
+    );
+
+    # only allow udp port since juicity based on udp
+    networking.firewall.allowedUDPPorts = lib.concatMap (
+      s: lib.optional (s.enable && (s.openFirewall != null)) s.openFirewall
+    ) (builtins.attrValues cfg.instances);
+
+    systemd.services = mapAttrs' (
+      name: opts:
+      nameValuePair "juicity-${name}" {
+        wantedBy = [ "multi-user.target" ];
+        after = [
+          "network.target"
+          "nss-lookup.target"
+        ];
+        description = "juicity daemon";
+        serviceConfig =
+          let
+            binSuffix = if opts.serve then "server" else "client";
+          in
+          {
+            Type = "simple";
+            DynamicUser = true;
+            ExecStart = "${opts.package}/bin/juicity-${binSuffix} run -c $\{CREDENTIALS_DIRECTORY}/config";
+            LoadCredential = [ "config:${opts.configFile}" ] ++ opts.credentials;
+            AmbientCapabilities = [
+              "CAP_NET_ADMIN"
+              "CAP_NET_BIND_SERVICE"
+              "CAP_NET_RAW"
+            ];
+            CapabilityBoundingSet = [
+              "CAP_NET_ADMIN"
+              "CAP_NET_BIND_SERVICE"
+              "CAP_NET_RAW"
+            ];
+            LimitNPROC = 512;
+            LimitNOFILE = "infinity";
+            Restart = "on-failure";
+          };
+      }
+    ) (lib.filterAttrs (_: v: v.enable) cfg.instances);
+  };
+}
