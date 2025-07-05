From: "Minionflo" <git@minionflo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/soapy-remote: init
Date: Sat, 05 Jul 2025 15:00:47 +0000
Message-ID: <422724.patch.29be77b951ad@nixpkgs.nixlore.dev>
In-Reply-To: <422724@nixpkgs.nixlore.dev>
References: <422724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422724/commits/29be77b951ad18a99ff2ff08e9fd3c52ce3815d2
X-GitHub-Login: minionflo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2511.section.md   |  2 +
 nixos/modules/services/misc/soapy-remote.nix  | 52 +++++++++++++++++++
 2 files changed, 54 insertions(+)
 create mode 100644 nixos/modules/services/misc/soapy-remote.nix

diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
index a030c95c8f8e..abd6de94ad0c 100644
--- a/nixos/doc/manual/release-notes/rl-2511.section.md
+++ b/nixos/doc/manual/release-notes/rl-2511.section.md
@@ -48,6 +48,8 @@
 - [LACT](https://github.com/ilya-zlobintsev/LACT), a GPU monitoring and configuration tool, can now be enabled through [services.lact.enable](#opt-services.lact.enable).
   Note that for LACT to work properly on AMD GPU systems, you need to enable [hardware.amdgpu.overdrive.enable](#opt-hardware.amdgpu.overdrive.enable).
 
+- [SoapyRemote](https://github.com/pothosware/SoapyRemote), a server for streaming SDR data over the network
+
 - Auto-scrub support for Bcachefs filesystems can now be enabled through [services.bcachefs.autoScrub.enable](#opt-services.bcachefs.autoScrub.enable) to periodically check for data corruption. If there's a correct copy available, it will automatically repair corrupted blocks.
 
 - [LibreTranslate](https://libretranslate.com), a free and open source machine translation API. Available as [services.libretranslate](#opt-services.libretranslate.enable).
diff --git a/nixos/modules/services/misc/soapy-remote.nix b/nixos/modules/services/misc/soapy-remote.nix
new file mode 100644
index 000000000000..21050fa4c9fc
--- /dev/null
+++ b/nixos/modules/services/misc/soapy-remote.nix
@@ -0,0 +1,52 @@
+{
+  config,
+  pkgs,
+  lib,
+  ...
+}:
+let
+  cfg = config.services.soapy-remote;
+in
+{
+  options.services.soapy-remote = {
+    enable = lib.mkEnableOption "SoapyRemote server for streaming SDR data over the network";
+    package = lib.mkPackageOption pkgs "soapyremote" { };
+    host = lib.mkOption {
+      type = lib.types.str;
+      default = "0.0.0.0";
+      description = "IP of the server";
+    };
+    port = lib.mkOption {
+      type = lib.types.port;
+      default = 55132;
+      description = "Port of the server";
+    };
+    openFirewall = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = "Open the defined port in the firewall";
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    systemd.services.soapy-remote = {
+      description = "SoapyRemote server for streaming SDR data over the network";
+
+      wants = [ "network-online.target" ];
+      after = [ "network-online.target" ];
+      serviceConfig = {
+        ExecStart = "${lib.getExe cfg.package} --bind=${cfg.host}:${toString cfg.port}";
+        KillMode = "process";
+        Restart = "on-failure";
+        LimitRTPRIO = 99;
+      };
+      wantedBy = [ "multi-user.target" ];
+    };
+
+    networking.firewall = lib.mkIf cfg.openFirewall {
+      allowedTCPPorts = [ cfg.port ];
+      allowedUDPPorts = [ cfg.port ];
+    };
+  };
+  meta.maintainers = with lib.maintainers; [ minionflo ];
+}
