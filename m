From: "Redhawk18" <redhawk76767676@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/qbittorrent-nox: init
Date: Sat, 24 Aug 2024 22:46:42 +0000
Message-ID: <337109.patch.57805cab6449@nixpkgs.nixlore.dev>
In-Reply-To: <337109@nixpkgs.nixlore.dev>
References: <337109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337109/commits/57805cab6449efdcdb3c9490e6f0330c6c0628b2
X-GitHub-Login: Redhawk18
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

use tmpfiles instead of prescript

suggestions

fmt

remove mddoc

refmt doc strings

add ability to declearive declear config

add description for settings option

fmt

fmt

add doc and remove settings

rename file

attempt to rebuild docs correctly

fmt

suggestions 3

doc suggestions

doc suggestion 2

doc suggestion 3

typo

doc suggestion 4

suggestions 4

fmt

suggestions 5

wants

suggestion 6

fmt

rename port and add hardening

fmt
---
 .../manual/release-notes/rl-2411.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 .../services/torrent/qbittorrent-nox.md       |  14 ++
 .../services/torrent/qbittorrent-nox.nix      | 137 ++++++++++++++++++
 4 files changed, 154 insertions(+)
 create mode 100644 nixos/modules/services/torrent/qbittorrent-nox.md
 create mode 100644 nixos/modules/services/torrent/qbittorrent-nox.nix

diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
index 4a56c7d995f3..00addadf3545 100644
--- a/nixos/doc/manual/release-notes/rl-2411.section.md
+++ b/nixos/doc/manual/release-notes/rl-2411.section.md
@@ -91,6 +91,8 @@
 
 - [Proton Mail bridge](https://proton.me/mail/bridge), a desktop application that runs in the background, encrypting and decrypting messages as they enter and leave your computer. It lets you add your Proton Mail account to your favorite email client via IMAP/SMTP by creating a local email server on your computer.
 
+- [qBittorrent-nox](https://github.com/qbittorrent/qBittorrent/wiki/Running-qBittorrent-without-X-server-(WebUI-only,-systemd-service-set-up,-Ubuntu-15.04-or-newer)), a headless web ui for qBittorrent. That allows a torrent client to run as a daemon on your computer. Available as [services.qbittorrent-nox](#opt-services.qbittorrent-nox.enable).
+
 - [chromadb](https://www.trychroma.com/), an open-source AI application
   database. Batteries included. Available as [services.chromadb](options.html#opt-services.chromadb.enable).
 
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index cf79c8b4792b..26d7f3618e93 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1353,6 +1353,7 @@
   ./services/torrent/magnetico.nix
   ./services/torrent/opentracker.nix
   ./services/torrent/peerflix.nix
+  ./services/torrent/qbittorrent-nox.nix
   ./services/torrent/rtorrent.nix
   ./services/torrent/transmission.nix
   ./services/torrent/torrentstream.nix
diff --git a/nixos/modules/services/torrent/qbittorrent-nox.md b/nixos/modules/services/torrent/qbittorrent-nox.md
new file mode 100644
index 000000000000..73ae4dd32ec8
--- /dev/null
+++ b/nixos/modules/services/torrent/qbittorrent-nox.md
@@ -0,0 +1,14 @@
+# qBittorrent-nox {#module-services-torrent-qbittorrent-nox}
+
+qBittorrent-nox is available as a standalone package as `qbittorrent-nox`, it can be installed to test the program before setting up the service.
+
+Options can be decleared like the following. On first start up check the logs with `journelctl -u qbittorrent-nox`, You'll need the temporary password to login to the webui as the admin account, Then you can go to the gear icon -> `Web UI` -> `Authentication` and change the password. [You can connect to the webui at port 8080 as shown in the example below.](http://localhost:8080/)
+```nix
+services.qbittorrent-nox = {
+  enable = true;
+
+  port = 8080;
+  openFirewall = true;
+};
+```
+[More options are listed here.](https://search.nixos.org/options?query=services.qbittorrent) Lastly, watch out for permissions problems with other programs that either read/write from the downloads folder.
diff --git a/nixos/modules/services/torrent/qbittorrent-nox.nix b/nixos/modules/services/torrent/qbittorrent-nox.nix
new file mode 100644
index 000000000000..d8f5bb1fb0f0
--- /dev/null
+++ b/nixos/modules/services/torrent/qbittorrent-nox.nix
@@ -0,0 +1,137 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.qbittorrent-nox;
+in
+{
+  meta = {
+    doc = ./qbittorrent-nox.md;
+    maintainers = with lib.maintainers; [ redhawk ];
+  };
+
+  options.services.qbittorrent-nox = {
+    enable = lib.mkEnableOption "qBittorrent-nox headless";
+
+    dataDir = lib.mkOption {
+      type = lib.types.path;
+      default = "/var/lib/qbittorrent-nox";
+      description = "The directory where qBittorrent-nox stores its data files.";
+    };
+
+    openFirewall = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = "Open services.qbittorrent-nox.port to the outside network.";
+    };
+
+    user = lib.mkOption {
+      type = lib.types.str;
+      default = "qbittorrent-nox";
+      description = "User account under which qBittorrent-nox runs.";
+    };
+
+    group = lib.mkOption {
+      type = lib.types.str;
+      default = "qbittorrent-nox";
+      description = "Group under which qBittorrent-nox runs.";
+    };
+
+    webui-port = lib.mkOption {
+      type = lib.types.port;
+      default = 8080;
+      description = "qBittorrent-nox web UI port.";
+    };
+
+    package = lib.mkPackageOption pkgs "qbittorrent-nox" { };
+  };
+
+  config = lib.mkIf cfg.enable {
+    networking.firewall = lib.mkIf cfg.openFirewall { allowedTCPPorts = [ cfg.webui-port ]; };
+
+    systemd = {
+      services.qbittorrent-nox = {
+        description = "qBittorrent-nox service";
+        documentation = [ "man:qbittorrent-nox(1)" ];
+        after = [
+          "network-online.target"
+          "nss-lookup.target"
+        ];
+        wants = [ "network-online.target" ];
+        wantedBy = [ "multi-user.target" ];
+
+        serviceConfig = {
+          User = cfg.user;
+          Group = cfg.group;
+
+          ExecStart = "${lib.getExe cfg.package} --webui-port=${toString cfg.webui-port}";
+
+          IOSchedulingClass = "idle";
+          IOSchedulingPriority = "7";
+
+          Restart = "always";
+          UMask = "0022";
+
+          PrivateTmp = false;
+          PrivateNetwork = false;
+          RemoveIPC = true;
+          NoNewPrivileges = true;
+          PrivateDevices = true;
+          PrivateUsers = true;
+          ProtectHome = "yes";
+          ProtectProc = "invisible";
+          ProcSubset = "pid";
+          ProtectSystem = "full";
+          ProtectClock = true;
+          ProtectHostname = true;
+          ProtectKernelLogs = true;
+          ProtectKernelModules = true;
+          ProtectKernelTunables = true;
+          ProtectControlGroups = true;
+          RestrictAddressFamilies = [
+            "AF_INET"
+            "AF_INET6"
+            "AF_NETLINK"
+          ];
+          RestrictNamespaces = true;
+          RestrictRealtime = true;
+          RestrictSUIDSGID = true;
+          LockPersonality = true;
+          MemoryDenyWriteExecute = true;
+          SystemCallArchitectures = "native";
+          CapabilityBoundingSet = "";
+          SystemCallFilter = [ "@system-service" ];
+
+        };
+        environment.QBT_PROFILE = cfg.dataDir; # required
+      };
+
+      tmpfiles.settings."qbittorrent-nox" = {
+        "${cfg.dataDir}" = {
+          d = {
+            user = cfg.user;
+            group = cfg.group;
+            mode = "0755";
+          };
+        };
+      };
+    };
+
+    users = {
+      users = lib.mkIf (cfg.user == "qbittorrent-nox") {
+        qbittorrent-nox = {
+          group = cfg.group;
+          isSystemUser = true;
+        };
+      };
+
+      groups = lib.mkIf (cfg.group == "qbittorrent-nox") {
+        qbittorrent-nox = { };
+
+      };
+    };
+  };
+}
