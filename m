From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] nixos/wizarr: init module
Date: Thu, 21 Nov 2024 16:58:13 +0000
Message-ID: <357939.patch.b31628c72648@nixpkgs.nixlore.dev>
In-Reply-To: <357939@nixpkgs.nixlore.dev>
References: <357939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357939/commits/b31628c72648d3abc343aff585dab69bd89950b2
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix              |   1 +
 nixos/modules/services/web-apps/wizarr.nix | 105 +++++++++++++++++++++
 2 files changed, 106 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/wizarr.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index e7a898f51af4..087abfed1032 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1531,6 +1531,7 @@
   ./services/web-apps/whitebophir.nix
   ./services/web-apps/wiki-js.nix
   ./services/web-apps/windmill.nix
+  ./services/web-apps/wizarr.nix
   ./services/web-apps/wordpress.nix
   ./services/web-apps/writefreely.nix
   ./services/web-apps/your_spotify.nix
diff --git a/nixos/modules/services/web-apps/wizarr.nix b/nixos/modules/services/web-apps/wizarr.nix
new file mode 100644
index 000000000000..88a5318da9bc
--- /dev/null
+++ b/nixos/modules/services/web-apps/wizarr.nix
@@ -0,0 +1,105 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.wizarr;
+in
+{
+  options.services.wizarr = {
+    enable = lib.mkEnableOption "Wizarr, an advanced user invitation and management system for Jellyfin, Plex, Emby etc.";
+
+    host = lib.mkOption {
+      type = lib.types.str;
+      default = "0.0.0.0";
+      description = ''
+        Host to bind Wizarr to.
+      '';
+    };
+
+    port = lib.mkOption {
+      type = lib.types.port;
+      default = 5960;
+      description = ''
+        Port to bind Wizarr to.
+      '';
+    };
+
+    openFirewall = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      example = true;
+      description = ''
+        Whether to open the port in the firewall for Wizarr.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    systemd.services.wizarr = {
+      description = "Wizarr - user invitation and management system";
+      after = [ "network-online.target" ];
+      wants = [ "network-online.target" ];
+      wantedBy = [ "multi-user.target" ];
+
+      environment.DATABASE_DIR = "/var/lib/wizarr";
+
+      script = ''
+        ${lib.getExe pkgs.wizarr} -D \
+          -b 0.0.0.0:${toString cfg.port} \
+          --workers 3 \
+          --log-level=info
+      '';
+
+      serviceConfig = {
+        Type = "forking";
+
+        DynamicUser = true;
+        User = "wizarr";
+        RuntimeDirectory = "wizarr";
+        StateDirectory = "wizarr";
+
+        # Hardening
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
+        MemoryDenyWriteExecute = false; # Java does not like w^x :(
+        LockPersonality = true;
+        AmbientCapabilities = lib.optional (cfg.port < 1024) "CAP_NET_BIND_SERVICE";
+        CapabilityBoundingSet = "";
+        SystemCallArchitectures = "native";
+        SystemCallFilter = [
+          "@system-service"
+          "~@resources"
+          "~@privileged"
+        ];
+        UMask = "0027";
+      };
+    };
+
+    networking.firewall = lib.mkIf cfg.openFirewall {
+      allowedTCPPorts = [ cfg.port ];
+    };
+  };
+}
