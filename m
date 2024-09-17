From: "Rishi Desai" <rishi@saronic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/moq-relay: init moq-relay systemd service
Date: Tue, 17 Sep 2024 03:59:12 +0000
Message-ID: <342442.patch.5ba79098f025@nixpkgs.nixlore.dev>
In-Reply-To: <342442@nixpkgs.nixlore.dev>
References: <342442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342442/commits/5ba79098f0258445a2654bde9268842f7eac8ada
X-GitHub-Login: therishidesai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix              |   1 +
 nixos/modules/services/video/moq-relay.nix | 100 +++++++++++++++++++++
 2 files changed, 101 insertions(+)
 create mode 100644 nixos/modules/services/video/moq-relay.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index c5fc6e5097dd..a64086c3329b 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1377,6 +1377,7 @@
   ./services/video/mirakurun.nix
   ./services/video/photonvision.nix
   ./services/video/mediamtx.nix
+  ./services/video/moq-relay.nix
   ./services/video/v4l2-relayd.nix
   ./services/wayland/cage.nix
   ./services/wayland/hypridle.nix
diff --git a/nixos/modules/services/video/moq-relay.nix b/nixos/modules/services/video/moq-relay.nix
new file mode 100644
index 000000000000..bb2feb43cebe
--- /dev/null
+++ b/nixos/modules/services/video/moq-relay.nix
@@ -0,0 +1,100 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.moq-relay;
+in
+{
+  options.services.moq-relay = {
+    enable = lib.mkEnableOption "moq-relay";
+    port = lib.mkOption {
+      type = lib.types.port;
+      default = 443;
+      description = "Relay server port";
+    };
+    user = lib.mkOption {
+      type = with lib.types; uniq str;
+      description = ''
+        User account that runs moq-relay.
+
+        ::: {.note}
+        This user must have access to the TLS certificate and key.
+        :::
+      '';
+    };
+    group = lib.mkOption {
+      type = with lib.types; uniq str;
+      description = ''
+        Group account that runs moq-relay.
+
+        ::: {.note}
+        This group must have access to the TLS certificate and key.
+        :::
+      '';
+    };
+    tls = {
+      keyPath = lib.mkOption {
+        type = lib.types.path;
+        example = "/var/lib/acme/moq-relay.example.org/key.pem";
+        description = ''
+          Path to TLS private key
+        '';
+      };
+      certPath = lib.mkOption {
+        type = lib.types.path;
+        example = "/var/lib/acme/moq-relay.example.org/cert.pem";
+        description = ''
+          Path to TLS certificate
+        '';
+      };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    systemd.services.moq-relay = {
+      description = "Media over QUIC relay server";
+      wantedBy = [ "multi-user.target" ];
+
+      serviceConfig = {
+        User = cfg.user;
+        Group = cfg.group;
+        ExecStart = "${pkgs.moq-relay}/bin/moq-relay --bind [::]:${builtins.toString cfg.port} --tls-cert ${cfg.tls.certPath} --tls-key ${cfg.tls.keyPath}";
+        Restart = "on-failure";
+        RestartSec = "1";
+
+        # hardening
+        RemoveIPC = true;
+        CapabilityBoundingSet = [ "" ];
+        DynamicUser = true;
+        NoNewPrivileges = true;
+        PrivateDevices = true;
+        ProtectClock = true;
+        ProtectKernelLogs = true;
+        ProtectControlGroups = true;
+        ProtectKernelModules = true;
+        SystemCallArchitectures = "native";
+        SystemCallFilter = "@system-service";
+        RestrictNamespaces = true;
+        RestrictSUIDSGID = true;
+        ProtectHostname = true;
+        LockPersonality = true;
+        ProtectKernelTunables = true;
+        RestrictAddressFamilies = [
+          "AF_INET"
+          "AF_INET6"
+          "AF_UNIX"
+        ];
+        RestrictRealtime = true;
+        ProtectSystem = "strict";
+        ProtectProc = "invisible";
+        ProcSubset = "pid";
+        ProtectHome = true;
+        PrivateUsers = true;
+        PrivateTmp = true;
+      };
+    };
+  };
+}
