From: "3JlOy_PYCCKUI" <3jl0y_pycckui@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/stash: init
Date: Tue, 13 Feb 2024 01:22:16 +0000
Message-ID: <288428.patch.28580476ee19@nixpkgs.nixlore.dev>
In-Reply-To: <288428@nixpkgs.nixlore.dev>
References: <288428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288428/commits/28580476ee198808c13d79e83b105597a9cc4fb0
X-GitHub-Login: 3JlOy-PYCCKUi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2405.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/web-apps/stash.nix     | 115 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/stash.nix                         |  25 ++++
 5 files changed, 144 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/stash.nix
 create mode 100644 nixos/tests/stash.nix

diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
index f6a77036674e..44794663967e 100644
--- a/nixos/doc/manual/release-notes/rl-2405.section.md
+++ b/nixos/doc/manual/release-notes/rl-2405.section.md
@@ -81,6 +81,8 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
 
 - [systemd-lock-handler](https://git.sr.ht/~whynothugo/systemd-lock-handler/), a bridge between logind D-Bus events and systemd targets. Available as [services.systemd-lock-handler.enable](#opt-services.systemd-lock-handler.enable).
 
+- [stash](https://stashapp.cc/), an organizer for your porn, written in Go. Available as [services.stash.enable](#opt-services.stash.enable).
+
 ## Backward Incompatibilities {#sec-release-24.05-incompatibilities}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index ec022713e12e..2cccdc01dd47 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1356,6 +1356,7 @@
   ./services/web-apps/slskd.nix
   ./services/web-apps/snipe-it.nix
   ./services/web-apps/sogo.nix
+  ./services/web-apps/stash.nix
   ./services/web-apps/trilium.nix
   ./services/web-apps/tt-rss.nix
   ./services/web-apps/vikunja.nix
diff --git a/nixos/modules/services/web-apps/stash.nix b/nixos/modules/services/web-apps/stash.nix
new file mode 100644
index 000000000000..a9fbf7d64558
--- /dev/null
+++ b/nixos/modules/services/web-apps/stash.nix
@@ -0,0 +1,115 @@
+{ config, lib, pkgs, ... }:
+
+let
+  inherit (lib) mkEnableOption mkPackageOption mkOption types mkIf;
+  cfg = config.services.stash;
+in
+{
+  options = {
+    services.stash = {
+      enable = mkEnableOption "an organizer for your porn, written in Go";
+
+      package = mkPackageOption pkgs "stash" { };
+
+      user = mkOption {
+        type = types.str;
+        default = "stash";
+        description = "User account under which stash runs.";
+      };
+
+      group = mkOption {
+        type = types.str;
+        default = "stash";
+        description = "Group under which stash runs.";
+      };
+
+      ip = mkOption {
+        type = types.str;
+        default = "0.0.0.0";
+        example = "::1";
+        description = "The ip that the server should bind to.";
+      };
+
+      port = mkOption {
+        type = types.port;
+        default = 9999;
+        description = "The port that the server should listen on.";
+      };
+
+      openFirewall = mkOption {
+        type = types.bool;
+        default = false;
+        description = "Open ports in the firewall for the stash web interface.";
+      };
+
+      readWritePaths = mkOption {
+        type = types.listOf types.path;
+        default = [ ];
+        description = "List of read and write paths.";
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+    systemd.services.stash = {
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network.target" ];
+      environment = {
+        STASH_HOST = cfg.ip;
+        STASH_PORT = toString cfg.port;
+        STASH_GENERATED = "%S/stash/generated";
+        STASH_METADATA = "%S/stash/metadata";
+        STASH_CACHE = "%S/stash/cache";
+      };
+      preStart = ''mkdir -p -- "$STASH_GENERATED" "$STASH_METADATA" "$STASH_CACHE"'';
+      serviceConfig = {
+        DynamicUser = true;
+        User = cfg.user;
+        Group = cfg.group;
+        Restart = "on-failure";
+        StateDirectory = "stash";
+        WorkingDirectory = "%S/stash";
+        ExecStart = lib.getExe cfg.package;
+
+        ReadWritePaths = cfg.readWritePaths;
+
+        AmbientCapabilities = [ "" ];
+        CapabilityBoundingSet = [ "" ];
+        ProtectSystem = "full";
+        LockPersonality = true;
+        NoNewPrivileges = true;
+        DevicePolicy = "auto"; # needed for hardware acceleration
+        PrivateDevices = false; # needed for hardware acceleration
+        PrivateTmp = true;
+        PrivateUsers = true;
+        ProtectClock = true;
+        ProtectControlGroups = true;
+        ProtectHome = true;
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ProcSubset = "pid";
+        ProtectProc = "invisible";
+        RemoveIPC = true;
+        RestrictAddressFamilies = [ "AF_UNIX" "AF_INET" "AF_INET6" ];
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        MemoryDenyWriteExecute = true;
+        SystemCallArchitectures = "native";
+        SystemCallFilter = [
+          "~@cpu-emulation"
+          "~@debug"
+          "~@mount"
+          "~@obsolete"
+          "~@privileged"
+        ];
+      };
+    };
+
+    networking.firewall = mkIf cfg.openFirewall {
+      allowedTCPPorts = [ cfg.port ];
+    };
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 31af6ec64214..48a6359ba4b3 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -811,6 +811,7 @@ in {
   stalwart-mail = handleTest ./stalwart-mail.nix {};
   stargazer = runTest ./web-servers/stargazer.nix;
   starship = handleTest ./starship.nix {};
+  stash = handleTest ./stash.nix {};
   static-web-server = handleTest ./web-servers/static-web-server.nix {};
   step-ca = handleTestOn ["x86_64-linux"] ./step-ca.nix {};
   stratis = handleTest ./stratis {};
diff --git a/nixos/tests/stash.nix b/nixos/tests/stash.nix
new file mode 100644
index 000000000000..1036e46955e5
--- /dev/null
+++ b/nixos/tests/stash.nix
@@ -0,0 +1,25 @@
+import ./make-test-python.nix ({ lib, ... }:
+
+let
+  ip = "127.0.0.1";
+  port = 1234;
+in
+{
+  name = "stash";
+  meta.maintainers = with lib.maintainers; [ _3JlOy-PYCCKUi ];
+
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      services.stash = {
+        enable = true;
+        inherit ip port;
+      };
+    };
+
+  testScript = ''
+    machine.wait_for_unit("stash.service")
+    machine.wait_for_open_port(${toString port}, "${ip}")
+    machine.succeed("curl --fail http://${ip}:${toString port}/")
+  '';
+})
