From: "Izel Nakri" <contact@izelnakri.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/bitbox-bridge: init
Date: Mon, 24 Mar 2025 18:50:38 +0000
Message-ID: <392817.patch.eb6c20ddb42f@nixpkgs.nixlore.dev>
In-Reply-To: <392817@nixpkgs.nixlore.dev>
References: <392817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392817/commits/eb6c20ddb42fcd961f4145f948680c2a824a4904
X-GitHub-Login: izelnakri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: John Titor <50095635+JohnRTitor@users.noreply.github.com>
---
 .../manual/release-notes/rl-2505.section.md   |  1 +
 nixos/modules/module-list.nix                 |  1 +
 .../services/hardware/bitbox-bridge.nix       | 71 +++++++++++++++++++
 3 files changed, 73 insertions(+)
 create mode 100644 nixos/modules/services/hardware/bitbox-bridge.nix

diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
index 80ab576b438c..a340bd897ac6 100644
--- a/nixos/doc/manual/release-notes/rl-2505.section.md
+++ b/nixos/doc/manual/release-notes/rl-2505.section.md
@@ -212,6 +212,7 @@
 
 - [ipfs-cluster](https://ipfscluster.io/), Pinset orchestration for IPFS. Available as [services.ipfs-cluster](#opt-services.ipfs-cluster.enable)
 
+- [bitbox-bridge](https://github.com/BitBoxSwiss/bitbox-bridge), a bridge software that connects BitBox hardware wallets to computers & web wallets like [Rabby](https://rabby.io/). Allows one to interact & transact with smart contracts, Web3 websites & financial services without storing private keys anywhere other than the hardware wallet. Available as [services.bitbox-bridge](#opt-services.bitbox-bridge.enable).
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
 ## Backward Incompatibilities {#sec-release-25.05-incompatibilities}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 902503335169..8b85e3ede4c9 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -613,6 +613,7 @@
   ./services/hardware/asusd.nix
   ./services/hardware/auto-cpufreq.nix
   ./services/hardware/auto-epp.nix
+  ./services/hardware/bitbox-bridge.nix
   ./services/hardware/bluetooth.nix
   ./services/hardware/bolt.nix
   ./services/hardware/brltty.nix
diff --git a/nixos/modules/services/hardware/bitbox-bridge.nix b/nixos/modules/services/hardware/bitbox-bridge.nix
new file mode 100644
index 000000000000..785434aea3f7
--- /dev/null
+++ b/nixos/modules/services/hardware/bitbox-bridge.nix
@@ -0,0 +1,71 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.bitbox-bridge;
+in
+{
+  options = {
+    services.bitbox-bridge = {
+      enable = lib.mkEnableOption "Bitbox bridge daemon, for use with Bitbox hardware wallets.";
+
+      package = lib.mkPackageOption pkgs "bitbox-bridge" { };
+
+      port = lib.mkOption {
+        type = lib.types.port;
+        default = 8178;
+        description = ''
+          Listening port for the bitbox-bridge.
+        '';
+      };
+
+      runOnMount = lib.mkEnableOption null // {
+        default = true;
+        description = ''
+          Run bitbox-bridge.service only when hardware wallet is plugged, also registers the systemd device unit.
+          This option is enabled by default to save power, when false, bitbox-bridge service runs all the time instead.
+        '';
+      };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+    services.udev.packages =
+      [ cfg.package ]
+      ++ lib.optionals (cfg.runOnMount) [
+        (pkgs.writeTextFile {
+          name = "bitbox-bridge-run-on-mount-udev-rules";
+          destination = "/etc/udev/rules.d/99-bitbox-bridge-run-on-mount.rules";
+          text = ''
+            SUBSYSTEM=="usb", ATTRS{idVendor}=="03eb", ATTRS{idProduct}=="2403", MODE="0660", GROUP="bitbox", TAG+="systemd", SYMLINK+="bitbox02", ENV{SYSTEMD_WANTS}="bitbox-bridge.service"
+          '';
+        })
+      ];
+
+    systemd.services.bitbox-bridge = {
+      description = "BitBox Bridge";
+      wantedBy = [ "multi-user.target" ];
+
+      bindsTo = lib.optionals (cfg.runOnMount) [ "dev-bitbox02.device" ];
+      after = [ "network.target" ];
+
+      serviceConfig = {
+        Type = "simple";
+        ExecStart = "${cfg.package}/bin/bitbox-bridge -p ${builtins.toString cfg.port}";
+        User = "bitbox";
+      };
+    };
+
+    users.groups.bitbox = { };
+    users.users.bitbox = {
+      group = "bitbox";
+      description = "bitbox-bridge daemon user";
+      isSystemUser = true;
+      extraGroups = [ "bitbox" ];
+    };
+  };
+}
