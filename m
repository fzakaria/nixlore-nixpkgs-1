From: "nu-nu-ko" <153512689+nu-nu-ko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] draft
Date: Tue, 02 Jan 2024 09:35:30 +0000
Message-ID: <278239.patch.26044dea5c62@nixpkgs.nixlore.dev>
In-Reply-To: <278239@nixpkgs.nixlore.dev>
References: <278239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278239/commits/26044dea5c62551fe342074711a0fb98cae84eb0
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |   1 +
 .../modules/services/torrent/qbittorrent.nix  | 105 ++++++++++++++++++
 2 files changed, 106 insertions(+)
 create mode 100644 nixos/modules/services/torrent/qbittorrent.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 4d57a29af33a..2faa652fa38d 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1234,6 +1234,7 @@
   ./services/torrent/rtorrent.nix
   ./services/torrent/transmission.nix
   ./services/torrent/torrentstream.nix
+  ./services/torrent/qbittorrent.nix
   ./services/tracing/tempo.nix
   ./services/ttys/getty.nix
   ./services/ttys/gpm.nix
diff --git a/nixos/modules/services/torrent/qbittorrent.nix b/nixos/modules/services/torrent/qbittorrent.nix
new file mode 100644
index 000000000000..7ae5cdb164c5
--- /dev/null
+++ b/nixos/modules/services/torrent/qbittorrent.nix
@@ -0,0 +1,105 @@
+{ config, pkgs, lib, ... }:
+let
+  cfg = config.services.qbittorrent;
+  inherit (lib.types) str unspecified;
+  inherit (lib.meta) getExe maintainers;
+  inherit (lib.options) mkEnableOption mkOption mkPackageOption mdDoc;
+  inherit (lib.modules) mkIf;
+
+  inherit (builtins) concatStringsSep isAttrs;
+  inherit (lib.attrsets) mapAttrsToList;
+  inherit (lib.strings) escape;
+  inherit (lib.generators) toINI mkKeyValueDefault mkValueStringDefault;
+  gendeepINI = toINI {
+    mkKeyValue = let
+      sep = "=";
+    in
+      k: v:
+        if isAttrs v
+        then
+          concatStringsSep "\n"
+          (mapAttrsToList (k2: v2:
+            "${escape [sep] "${k}\\${k2}"}${sep}${mkValueStringDefault {} v2}"
+            )
+          v)
+        else mkKeyValueDefault {} sep k v;
+  };
+in
+{
+  options.services.qbittorrent = {
+    enable = mkEnableOption (mdDoc "qbittorrent, BitTorrent client.");
+
+    user = mkOption {
+      type = str;
+      default = "qbittorrent";
+      description = mdDoc "User account under which qbittorrent runs.";
+    };
+
+    group = mkOption {
+      type = str;
+      default = "qbittorrent";
+      description = mdDoc "Group under which qbittorrent runs.";
+    };
+
+    package = mkPackageOption pkgs "qbittorrent-nox" { };
+
+    profileDir = mkOption {
+      type = str;
+      default = "/var/lib/qBittorrent/";
+      description = mdDoc "the path passed to qbittorrent via --profile";
+    };
+
+    serverConfig = mkOption {
+      type = unspecified;
+    };
+  };
+  config = lib.mkIf cfg.enable {
+    systemd = {
+      tmpfiles.settings = {
+        profileDir = {
+          "${cfg.profileDir}/qBittorrent/"."d" = {
+            mode = "700";
+            inherit (cfg) user group;
+          };
+        };
+        configFile = {
+          "${cfg.profileDir}/qBittorrent/config/qBittorrent.conf"."L+" = {
+            mode = "400";
+            inherit (cfg) user group;
+            argument = "${pkgs.writeText "qBittorrent.conf" (gendeepINI cfg.serverConfig)}";
+          };
+        };
+      };
+      # based on https://github.com/qbittorrent/qBittorrent/blob/master/dist/unix/systemd/qbittorrent-nox%40.service.in
+      services.qbittorrent = {
+        description = "qbittorrent BitTorrent client";
+        wants = [ "network-online.target" ];
+        after = [ "local-fs.target" "network-online.target" "nss-lookup.target" ];
+        wantedBy = [ "multi-user.target" ];
+
+        serviceConfig = {
+          Type = "simple";
+          User = cfg.user;
+          Group = cfg.group;
+          UMask = "0077";
+          PrivateTmp = false;
+          ExecStart = "${getExe cfg.package} --profile=${cfg.profileDir}";
+          TimeoutStopSec = 1800;
+        };
+      };
+    };
+
+    users = {
+      users = mkIf (cfg.user == "qbittorrent") {
+        qbittorrent = {
+          inherit (cfg) group;
+          isSystemUser = true;
+        };
+      };
+      groups = mkIf (cfg.group == "qbittorrent") {
+        qbittorrent = {};
+      };
+    };
+  };
+  meta.maintainers = with maintainers; [ nu-nu-ko ];
+}
