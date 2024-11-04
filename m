From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/fusion: init module
Date: Mon, 04 Nov 2024 09:28:20 +0000
Message-ID: <353616.patch.ac7ebadd11a3@nixpkgs.nixlore.dev>
In-Reply-To: <353616@nixpkgs.nixlore.dev>
References: <353616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353616/commits/ac7ebadd11a35a44611026f829106c6a8fe7c171
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix              |   1 +
 nixos/modules/services/web-apps/fusion.nix | 144 +++++++++++++++++++++
 2 files changed, 145 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/fusion.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 7b753937e808..75ea0896fea4 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1422,6 +1422,7 @@
   ./services/web-apps/flarum.nix
   ./services/web-apps/fluidd.nix
   ./services/web-apps/freshrss.nix
+  ./services/web-apps/fusion.nix
   ./services/web-apps/galene.nix
   ./services/web-apps/gancio.nix
   ./services/web-apps/gerrit.nix
diff --git a/nixos/modules/services/web-apps/fusion.nix b/nixos/modules/services/web-apps/fusion.nix
new file mode 100644
index 000000000000..d4eaf07a3bb5
--- /dev/null
+++ b/nixos/modules/services/web-apps/fusion.nix
@@ -0,0 +1,144 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.fusion;
+in
+{
+  options.services.fusion = {
+    enable = lib.mkEnableOption "Fusion, a lightweight, self-hosted friendly RSS aggregator and reader";
+
+    host = lib.mkOption {
+      type = lib.types.str;
+      default = "0.0.0.0";
+      example = "[::1]";
+      description = "The address that Fusion should listen on.";
+    };
+
+    port = lib.mkOption {
+      type = lib.types.port;
+      default = 8080;
+      description = "The port that Fusion should listen on.";
+    };
+
+    passwordFile = lib.mkOption {
+      type = lib.types.path;
+      example = "/run/keys/fusion-password";
+      description = ''
+        A file containing the password for the Fusion web interface.
+
+        This should be a path pointing to a file within a secure directory and NEVER
+        in the Nix store (which is world-readable)!
+      '';
+    };
+
+    tls = lib.mkOption {
+      type = lib.types.nullOr (
+        lib.types.submodule {
+          options = {
+            cert = lib.mkOption {
+              type = lib.types.path;
+              description = "Path to TLS certificate";
+            };
+            key = lib.mkOption {
+              type = lib.types.path;
+              description = "Path to TLS key";
+            };
+          };
+        }
+      );
+      default = null;
+      description = ''
+        The paths to the TLS certificate and key files for Fusion.
+
+        If these options are set, then Fusion can only be accessed through a secure
+        TLS connection. If you are using a reverse proxy like Nginx to handle HTTPS,
+        please leave these unset.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    systemd.services.fusion = {
+      description = "Fusion, a lightweight, self-hosted friendly RSS aggregator and reader";
+
+      wantedBy = [ "multi-user.target" ];
+      wants = [ "network-online.target" ];
+      after = [ "network-online.target" ];
+
+      environment = {
+        HOST = cfg.host;
+        PORT = toString cfg.port;
+        DB = "/var/lib/fusion/sqlite.db";
+
+        TLS_CERT = lib.mkIf (cfg.tls != null) cfg.tls.cert;
+        TLS_KEY = lib.mkIf (cfg.tls != null) cfg.tls.key;
+      };
+
+      script = ''
+        export PASSWORD=$(cat $CREDENTIALS_DIRECTORY/fusion)
+        ${lib.getExe pkgs.fusion}
+      '';
+
+      serviceConfig = {
+        DynamicUser = true;
+        User = "fusion";
+        LoadCredential = "fusion:${cfg.passwordFile}";
+        Restart = "on-failure";
+        TimeoutStopSec = 300;
+
+        # Hardening
+        WorkingDirectory = "/var/lib/fusion";
+        StateDirectory = "fusion";
+        RuntimeDirectory = "fusion";
+        RootDirectory = "/run/fusion";
+        RootDirectoryStartOnly = true;
+
+        BindReadOnlyPaths =
+          [ builtins.storeDir ]
+          ++ lib.optionals (cfg.tls != null) [
+            cfg.tls.cert
+            cfg.tls.key
+          ];
+
+        ProtectClock = true;
+        ProtectKernelLogs = true;
+        ProtectControlGroups = true;
+        ProtectKernelModules = true;
+        ProtectHostname = true;
+        ProtectKernelTunables = true;
+        ProtectProc = "invisible";
+        ProtectHome = true;
+        ProcSubset = "pid";
+
+        PrivateTmp = true;
+        PrivateNetwork = false;
+        PrivateUsers = cfg.port >= 1024;
+        PrivateDevices = true;
+
+        RestrictRealtime = true;
+        RestrictNamespaces = true;
+        RestrictAddressFamilies = [
+          "AF_INET"
+          "AF_INET6"
+        ];
+
+        MemoryDenyWriteExecute = true;
+        LockPersonality = true;
+        AmbientCapabilities = lib.optional (cfg.port < 1024) "CAP_NET_BIND_SERVICE";
+        CapabilityBoundingSet = "";
+        SystemCallArchitectures = "native";
+        SystemCallFilter = [
+          "@system-service"
+          "~@resources"
+          "~@privileged"
+          "setrlimit"
+        ];
+        UMask = "0066";
+      };
+    };
+  };
+}
