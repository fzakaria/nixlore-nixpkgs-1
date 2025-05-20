From: "Derrik Milligan" <derrik.milligan.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/rdt-client: init module
Date: Tue, 20 May 2025 18:02:42 +0000
Message-ID: <409140.patch.c511669f332d@nixpkgs.nixlore.dev>
In-Reply-To: <409140@nixpkgs.nixlore.dev>
References: <409140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409140/commits/c511669f332d7c2d46302385a5b2e665ba9e6cae
X-GitHub-Login: DerrikMilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2511.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/torrent/rdt-client.nix | 134 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/rdt-client.nix                    |  20 +++
 pkgs/by-name/rd/rdt-client/package.nix        |   6 +-
 6 files changed, 163 insertions(+), 1 deletion(-)
 create mode 100644 nixos/modules/services/torrent/rdt-client.nix
 create mode 100644 nixos/tests/rdt-client.nix

diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
index 65bac7327ed9..61e87895df3d 100644
--- a/nixos/doc/manual/release-notes/rl-2511.section.md
+++ b/nixos/doc/manual/release-notes/rl-2511.section.md
@@ -12,6 +12,8 @@
 
 - [gtklock](https://github.com/jovanlanik/gtklock), a GTK-based lockscreen for Wayland. Available as [programs.gtklock](#opt-programs.gtklock.enable).
 
+- [rdt-client](https://github.com/rdt-client/rdt-client), a Real-Debrid Client Proxy for torrents. Available as [services.rdt-client](#opt-services.rdt-client.enable).
+
 ## Backward Incompatibilities {#sec-release-25.11-incompatibilities}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index ff65ce2125f1..ae889a874f96 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1479,6 +1479,7 @@
   ./services/torrent/magnetico.nix
   ./services/torrent/opentracker.nix
   ./services/torrent/peerflix.nix
+  ./services/torrent/rdt-client.nix
   ./services/torrent/rtorrent.nix
   ./services/torrent/torrentstream.nix
   ./services/torrent/transmission.nix
diff --git a/nixos/modules/services/torrent/rdt-client.nix b/nixos/modules/services/torrent/rdt-client.nix
new file mode 100644
index 000000000000..408ea1ec1784
--- /dev/null
+++ b/nixos/modules/services/torrent/rdt-client.nix
@@ -0,0 +1,134 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  inherit (lib)
+    mkIf
+    getExe
+    maintainers
+    mkEnableOption
+    mkOption
+    mkPackageOption
+    ;
+  inherit (lib.types) str path bool;
+  cfg = config.services.rdt-client;
+in
+{
+  options = {
+    services.rdt-client = {
+      enable = mkEnableOption "Rdt-Client";
+
+      package = mkPackageOption pkgs "rdt-client" { };
+
+      user = mkOption {
+        type = str;
+        default = "rdt-client";
+        description = "User account under which rdt-client runs.";
+      };
+
+      group = mkOption {
+        type = str;
+        default = "rdt-client";
+        description = "Group under which rdt-client runs.";
+      };
+
+      dataDir = mkOption {
+        type = path;
+        default = "/var/lib/rdt-client";
+        description = "Base data directory.";
+      };
+
+      databaseDir = mkOption {
+        type = path;
+        default = "${cfg.dataDir}/db";
+        defaultText = "\${cfg.dataDir}/db";
+        description = "Directory containing the database.";
+      };
+
+      logDir = mkOption {
+        type = path;
+        default = "${cfg.dataDir}/log";
+        defaultText = "\${cfg.dataDir}/log";
+        description = "Directory where the logs will be stored.";
+      };
+
+      port = lib.mkOption {
+        type = lib.types.port;
+        default = 6500;
+        description = "Rdt-Client web UI port.";
+      };
+
+      openFirewall = mkOption {
+        type = bool;
+        default = false;
+        description = "Open the port in the firewall for the rdt-client.";
+      };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    systemd = {
+      tmpfiles.settings.rdtClientDirs = {
+        "${cfg.dataDir}"."d" = {
+          mode = "700";
+          inherit (cfg) user group;
+        };
+        "${cfg.databaseDir}"."d" = {
+          mode = "700";
+          inherit (cfg) user group;
+        };
+        "${cfg.logDir}"."d" = {
+          mode = "700";
+          inherit (cfg) user group;
+        };
+      };
+
+      services.rdt-client = {
+        description = "Rdt-Client";
+        after = [ "network-online.target" ];
+        wants = [ "network-online.target" ];
+        wantedBy = [ "multi-user.target" ];
+
+        serviceConfig = {
+          User = cfg.user;
+          Group = cfg.group;
+          StateDirectoryMode = "0750";
+          WorkingDirectory = cfg.dataDir;
+          StateDirectory = baseNameOf cfg.dataDir;
+          ExecStart = "${getExe cfg.package}";
+          Restart = "on-failure";
+          TimeoutSec = 15;
+        };
+
+        environment = {
+          Port = "${toString cfg.port}";
+          Database__Path = "${cfg.databaseDir}/rdtclient.db";
+          Logging__File__Path = "${cfg.logDir}/rdtclient.db";
+        };
+      };
+    };
+
+    users.users = mkIf (cfg.user == "rdt-client") {
+      rdt-client = {
+        inherit (cfg) group;
+        isSystemUser = true;
+      };
+    };
+
+    users.groups = mkIf (cfg.group == "rdt-client") {
+      rdt-client = { };
+    };
+
+    networking.firewall = mkIf cfg.openFirewall {
+      allowedTCPPorts = [ cfg.port ];
+    };
+  };
+
+  meta.maintainers = with maintainers; [
+    dmilligan
+  ];
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 5501ffb8b92b..9370b2d664f4 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1151,6 +1151,7 @@ in
   ragnarwm = runTestOn [ "x86_64-linux" "aarch64-linux" ] ./ragnarwm.nix;
   rasdaemon = handleTest ./rasdaemon.nix { };
   rathole = runTest ./rathole.nix;
+  rdt-client = runTest ./rdt-client.nix;
   readarr = handleTest ./readarr.nix { };
   realm = handleTest ./realm.nix { };
   readeck = runTest ./readeck.nix;
diff --git a/nixos/tests/rdt-client.nix b/nixos/tests/rdt-client.nix
new file mode 100644
index 000000000000..0ebf01c03e2a
--- /dev/null
+++ b/nixos/tests/rdt-client.nix
@@ -0,0 +1,20 @@
+{ lib, ... }:
+
+{
+  name = "rdt-client";
+  meta.maintainers = with lib.maintainers; [ dmilligan ];
+
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      services.rdt-client = {
+        enable = true;
+      };
+    };
+
+  testScript = ''
+    machine.wait_for_unit("rdt-client.service")
+    machine.wait_for_open_port(6500)
+    machine.succeed("curl --fail http://localhost:6500/")
+  '';
+}
diff --git a/pkgs/by-name/rd/rdt-client/package.nix b/pkgs/by-name/rd/rdt-client/package.nix
index 766a34654b10..8f1cff4d8fa9 100644
--- a/pkgs/by-name/rd/rdt-client/package.nix
+++ b/pkgs/by-name/rd/rdt-client/package.nix
@@ -43,7 +43,11 @@ buildDotnetModule {
 
   dotnet-sdk = dotnet-sdk;
   dotnet-runtime = dotnet-runtime;
-  dotnetBuildFlags = [ "--no-self-contained" "-p:Version=${version}" "-p:AssemblyVersion=${version}" ];
+  dotnetBuildFlags = [
+    "--no-self-contained"
+    "-p:Version=${version}"
+    "-p:AssemblyVersion=${version}"
+  ];
 
   executables = [ "RdtClient.Web" ];
 
