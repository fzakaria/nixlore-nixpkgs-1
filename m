From: "Jack Wilsdon" <jack@wilsdon.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/dufs: init module
Date: Mon, 21 Apr 2025 17:45:31 +0000
Message-ID: <400582.patch.fab3444527c4@nixpkgs.nixlore.dev>
In-Reply-To: <400582@nixpkgs.nixlore.dev>
References: <400582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400582/commits/fab3444527c4bacc4fd0e2dccc93480c725de61f
X-GitHub-Login: jackwilsdon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2605.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/misc/dufs.nix          | 234 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/dufs.nix                          |  28 +++
 5 files changed, 266 insertions(+)
 create mode 100644 nixos/modules/services/misc/dufs.nix
 create mode 100644 nixos/tests/dufs.nix

diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
index 4fee9fb92e5e..762bf8f0c39a 100644
--- a/nixos/doc/manual/release-notes/rl-2605.section.md
+++ b/nixos/doc/manual/release-notes/rl-2605.section.md
@@ -12,6 +12,8 @@
 
 - [knot-resolver](https://www.knot-resolver.cz/) in version 6. Available as `services.knot-resolver`. A module for knot-resolver 5 was already available as `services.kresd`.
 
+- [dufs](https://github.com/sigoden/dufs), a file server that supports static serving, uploading, searching, accessing control and webdav. Available as [services.dufs](options.html#opt-services.dufs.enable).
+
 - [ImmichFrame](https://immichframe.dev/), display your photos from Immich as a digital photo frame. Available as `services.immichframe`.
 
 - [udp-over-tcp](https://github.com/mullvad/udp-over-tcp), a tunnel for proxying UDP traffic over a TCP stream. Available as `services.udp-over-tcp`.
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 430872242d57..8570b0b033e9 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -834,6 +834,7 @@
   ./services/misc/domoticz.nix
   ./services/misc/duckdns.nix
   ./services/misc/duckling.nix
+  ./services/misc/dufs.nix
   ./services/misc/dump1090-fa.nix
   ./services/misc/dwm-status.nix
   ./services/misc/dysnomia.nix
diff --git a/nixos/modules/services/misc/dufs.nix b/nixos/modules/services/misc/dufs.nix
new file mode 100644
index 000000000000..e8192f15a003
--- /dev/null
+++ b/nixos/modules/services/misc/dufs.nix
@@ -0,0 +1,234 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.dufs;
+  types = lib.types;
+in
+{
+  options.services.dufs = {
+    enable = lib.mkEnableOption "the dufs server";
+    package = lib.mkPackageOption pkgs "dufs" { };
+    settings = lib.mkOption {
+      type = types.submodule {
+        options = {
+          serve-path = lib.mkOption {
+            type = types.path;
+            description = "Specific path to serve.";
+          };
+          bind = lib.mkOption {
+            type = types.nullOr types.str;
+            description = "Specify bind address or unix socket.";
+            default = null;
+          };
+          port = lib.mkOption {
+            type = types.port;
+            description = "Specify port to listen on.";
+            default = 5000;
+          };
+          path-prefix = lib.mkOption {
+            type = types.nullOr types.path;
+            description = "Specify a path prefix.";
+            default = null;
+          };
+          hidden = lib.mkOption {
+            type = types.listOf types.str;
+            description = "Hide paths from directory listings, e.g. tmp,*.log,*.lock.";
+            default = [ ];
+            example = lib.literalExpression ''
+              [
+                "tmp"
+                "*.log"
+                "*.lock."
+              ]
+            '';
+          };
+          allow-all = lib.mkOption {
+            type = types.bool;
+            description = "Allow all operations.";
+            default = true;
+          };
+          allow-upload = lib.mkOption {
+            type = types.bool;
+            description = "Allow upload files/folders.";
+            default = false;
+          };
+          allow-delete = lib.mkOption {
+            type = types.bool;
+            description = "Allow delete files/folders.";
+            default = false;
+          };
+          allow-search = lib.mkOption {
+            type = types.bool;
+            description = "Allow search files/folders.";
+            default = false;
+          };
+          allow-symlink = lib.mkOption {
+            type = types.bool;
+            description = "Allow symlink to files/folders outside root directory.";
+            default = false;
+          };
+          allow-archive = lib.mkOption {
+            type = types.bool;
+            description = "Allow zip archive generation.";
+            default = false;
+          };
+          enable-cors = lib.mkOption {
+            type = types.bool;
+            description = "Enable CORS, sets `Access-Control-Allow-Origin: *`.";
+            default = false;
+          };
+          render-index = lib.mkOption {
+            type = types.bool;
+            description = "Serve index.html when requesting a directory, returns 404 if not found index.html.";
+            default = false;
+          };
+          render-try-index = lib.mkOption {
+            type = types.bool;
+            description = "Serve index.html when requesting a directory, returns directory listing if not found index.html.";
+            default = false;
+          };
+          render-spa = lib.mkOption {
+            type = types.bool;
+            description = "Serve SPA(Single Page Application).";
+            default = false;
+          };
+          assets = lib.mkOption {
+            type = types.nullOr types.path;
+            description = "Set the path to the assets directory for overriding the built-in assets.";
+            default = null;
+          };
+          log-format = lib.mkOption {
+            type = types.nullOr types.str;
+            description = "Customize http log format.";
+            default = null;
+            example = lib.literalExpression ''
+              "$remote_addr \"$request\" $status"
+            '';
+          };
+          compress = lib.mkOption {
+            type = types.enum [
+              "none"
+              "low"
+              "medium"
+              "high"
+            ];
+            description = "Customize http log format.";
+            default = "none";
+          };
+          tls-cert = lib.mkOption {
+            type = types.nullOr types.path;
+            description = "Path to an SSL/TLS certificate to serve with HTTPS.";
+            default = null;
+          };
+          tls-key = lib.mkOption {
+            type = types.nullOr types.path;
+            description = "Path to the SSL/TLS certificate's private key.";
+            default = null;
+          };
+        };
+      };
+      description = "Settings for dufs.";
+    };
+    authFile = lib.mkOption {
+      type = types.nullOr types.path;
+      description = ''
+        Path to file containing auth roles (e.g. user:pass@/dir1:rw,/dir2), one per line.
+
+        Passwords may be hashed, see https://github.com/sigoden/dufs#hashed-password.
+      '';
+      default = null;
+    };
+    openFirewall = lib.mkOption {
+      type = types.bool;
+      description = "Open firewall on configured port.";
+      default = false;
+    };
+    user = lib.mkOption {
+      type = types.str;
+      description = "User to run dufs under.";
+      default = "dufs";
+    };
+    group = lib.mkOption {
+      type = types.str;
+      description = "Group to run dufs under.";
+      default = "dufs";
+    };
+  };
+  config = lib.mkIf cfg.enable {
+    networking.firewall.allowedTCPPorts = lib.mkIf cfg.openFirewall [ cfg.settings.port ];
+    systemd.services.dufs =
+      let
+        settings = lib.filterAttrs (_: v: v != null) cfg.settings;
+        pathWritable = settings.allow-all || settings.allow-upload || settings.allow-delete;
+      in
+      {
+        after = [ "network.target" ];
+        wantedBy = [ "multi-user.target" ];
+        environment.DUFS_CONFIG = (pkgs.formats.yaml { }).generate "dufs-config.yaml" settings;
+        script = ''
+          ${lib.optionalString (cfg.authFile != null) ''
+            export DUFS_AUTH=$(tr '\n' '|' < ${lib.escapeShellArg cfg.authFile} | sed 's/|$//')
+          ''}
+          exec ${lib.escapeShellArg (lib.getExe cfg.package)}
+        '';
+        serviceConfig = {
+          BindReadOnlyPaths = [
+            builtins.storeDir
+          ]
+          ++ lib.optional (!pathWritable) settings.serve-path
+          ++ lib.optional (cfg.authFile != null) cfg.authFile;
+          BindPaths = lib.mkIf pathWritable settings.serve-path;
+          CapabilityBoundingSet = "";
+          DeviceAllow = "";
+          Group = cfg.group;
+          LockPersonality = true;
+          MemoryDenyWriteExecute = true;
+          NoNewPrivileges = true;
+          PrivateDevices = true;
+          PrivateTmp = true;
+          PrivateUsers = true;
+          ProcSubset = "pid";
+          ProtectClock = true;
+          ProtectControlGroups = true;
+          ProtectHome = true;
+          ProtectHostname = true;
+          ProtectKernelLogs = true;
+          ProtectKernelModules = true;
+          ProtectKernelTunables = true;
+          ProtectProc = "invisible";
+          ProtectSystem = "strict";
+          RemoveIPC = true;
+          RestrictAddressFamilies = [
+            "AF_INET"
+            "AF_INET6"
+            "AF_NETLINK"
+          ];
+          RestrictNamespaces = true;
+          RestrictRealtime = true;
+          RestrictSUIDSGID = true;
+          RootDirectory = "/run/dufs";
+          RuntimeDirectory = "dufs";
+          SystemCallArchitectures = "native";
+          SystemCallFilter = [
+            "@system-service"
+            "~@resources"
+            "~@privileged"
+          ];
+          User = cfg.user;
+        };
+      };
+    users = {
+      users.dufs = lib.mkIf (cfg.user == "dufs") {
+        group = cfg.group;
+        home = cfg.settings.serve-path;
+        isSystemUser = true;
+      };
+      groups.dufs = lib.mkIf (cfg.group == "dufs") { };
+    };
+  };
+  meta.maintainers = with lib.maintainers; [ jackwilsdon ];
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 515d834237fa..41d6d444438f 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -494,6 +494,7 @@ in
   druid = handleTestOn [ "x86_64-linux" ] ./druid { };
   drupal = runTest ./drupal.nix;
   dublin-traceroute = runTest ./dublin-traceroute.nix;
+  dufs = runTest ./dufs.nix;
   dwl = runTestOn [ "x86_64-linux" "aarch64-linux" ] ./dwl.nix;
   early-mount-options = runTest ./early-mount-options.nix;
   earlyoom = runTestOn [ "x86_64-linux" ] ./earlyoom.nix;
diff --git a/nixos/tests/dufs.nix b/nixos/tests/dufs.nix
new file mode 100644
index 000000000000..e46b256f38d0
--- /dev/null
+++ b/nixos/tests/dufs.nix
@@ -0,0 +1,28 @@
+{ lib, ... }:
+{
+  name = "dufs";
+  meta.maintainers = with lib.maintainers; [ jackwilsdon ];
+
+  nodes.machine =
+    { ... }:
+    {
+      environment.etc."dufs".text = ''
+        readwrite:password@/:rw
+        readonly:password@/
+      '';
+      services.dufs = {
+        enable = true;
+        settings.serve-path = "/tmp";
+        authFile = "/etc/dufs";
+      };
+    };
+
+  testScript = ''
+    machine.wait_for_unit("dufs.service")
+    machine.wait_for_open_port(5000)
+
+    machine.succeed("curl --fail --request PUT --data \"test file\" --user readwrite:password http://localhost:5000/test.txt")
+    machine.succeed("curl --fail --user readonly:password http://localhost:5000/test.txt | grep \"^test file$\"")
+    machine.fail("curl --fail http://localhost:5000/test.txt")
+  '';
+}
