From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/hardware/stlink: add ST-Link udev rules
Date: Mon, 06 Jan 2025 19:46:56 +0000
Message-ID: <371538.patch.3ea83e79c77e@nixpkgs.nixlore.dev>
In-Reply-To: <371538@nixpkgs.nixlore.dev>
References: <371538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371538/commits/3ea83e79c77ed6537d3f5cabfe9672a9850a8c81
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |  2 +
 nixos/modules/hardware/stlink.nix             | 69 +++++++++++++++++++
 nixos/modules/module-list.nix                 |  1 +
 3 files changed, 72 insertions(+)
 create mode 100644 nixos/modules/hardware/stlink.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 32f2bab23a62..15328c167697 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -16,6 +16,8 @@
 
 - [Nezha](https://github.com/nezhahq/nezha), a self-hosted, lightweight server and website monitoring and O&M tool. Available as [services.nezha](#opt-services.nezha.enable).
 
+- [ST-Link](https://www.st.com/en/development-tools/st-link-v2.html) udev rules. Available as [hardware.stlink](#opt-hardware.stlink.enable).
+
 - [mail-tlsa-check-exporter](https://github.com/ietf-tools/mail-tlsa-check-exporter), validates SMTP / IMAP server certificates against a TLSA record as a Prometheus exporter. Available as [services.prometheus.exporters.mail-tlsa-check](#opt-services.prometheus.exporters.mail-tlsa-check.enable).
 
 - [CastSponsorSkip](https://github.com/gabe565/CastSponsorSkip/), skips YouTube sponsorships (and sometimes ads) on all local Google Cast devices.
diff --git a/nixos/modules/hardware/stlink.nix b/nixos/modules/hardware/stlink.nix
new file mode 100644
index 000000000000..7c1866ebcddd
--- /dev/null
+++ b/nixos/modules/hardware/stlink.nix
@@ -0,0 +1,69 @@
+{
+  lib,
+  config,
+  options,
+  ...
+}:
+let
+  cfg = config.hardware.stlink;
+  opt = options.hardware.stlink;
+in
+{
+  options.hardware.stlink = {
+    enable = lib.mkEnableOption "udev rules for ST-Link programmer devices";
+    owner = lib.mkOption {
+      type = lib.types.str;
+      default = "root";
+      description = "Owner of ST-Link devices";
+    };
+    group = lib.mkOption {
+      type = lib.types.str;
+      default = "plugdev";
+      description = "Group of ST-Link devices";
+    };
+    mode = lib.mkOption {
+      type = lib.types.str;
+      default = "0660";
+      example = "0640";
+      description = "Mode of ST-Link devices";
+    };
+  };
+
+  config = lib.mkMerge [
+    (lib.mkIf cfg.enable {
+      assertions = [
+        {
+          assertion = builtins.hasAttr cfg.owner config.users.users;
+          message = "Owner '${cfg.owner}' set in `${opt.owner}` is not configured via `${options.users.users}.\"${cfg.owner}\"`.";
+        }
+        {
+          assertion = (cfg.group == opt.group.default) || (builtins.hasAttr cfg.group config.users.groups);
+          message = "Group '${cfg.group}' set in `${opt.group}` is not configured via `${options.users.groups}.\"${cfg.group}\"`.";
+        }
+      ];
+      # Source: https://www.linux-usb.org/usb.ids
+      services.udev.extraRules = ''
+        # ST-Link V1
+        SUBSYSTEM=="usb", ATTR{idVendor}=="0483", ATTR{idProduct}=="3744", OWNER="${cfg.owner}", GROUP="${cfg.group}", MODE="${cfg.mode}"
+
+        # ST-Link V2
+        SUBSYSTEM=="usb", ATTR{idVendor}=="0483", ATTR{idProduct}=="3748", OWNER="${cfg.owner}", GROUP="${cfg.group}", MODE="${cfg.mode}"
+        SUBSYSTEM=="usb", ATTR{idVendor}=="0483", ATTR{idProduct}=="3752", OWNER="${cfg.owner}", GROUP="${cfg.group}", MODE="${cfg.mode}"
+
+        # ST-Link V2.1
+        SUBSYSTEM=="usb", ATTR{idVendor}=="0483", ATTR{idProduct}=="374b", OWNER="${cfg.owner}", GROUP="${cfg.group}", MODE="${cfg.mode}"
+        SUBSYSTEM=="usb", ATTR{idVendor}=="0483", ATTR{idProduct}=="3752", OWNER="${cfg.owner}", GROUP="${cfg.group}", MODE="${cfg.mode}"
+
+        # ST-Link V3
+        SUBSYSTEM=="usb", ATTR{idVendor}=="0483", ATTR{idProduct}=="374e", OWNER="${cfg.owner}", GROUP="${cfg.group}", MODE="${cfg.mode}"
+        SUBSYSTEM=="usb", ATTR{idVendor}=="0483", ATTR{idProduct}=="374f", OWNER="${cfg.owner}", GROUP="${cfg.group}", MODE="${cfg.mode}"
+        SUBSYSTEM=="usb", ATTR{idVendor}=="0483", ATTR{idProduct}=="3753", OWNER="${cfg.owner}", GROUP="${cfg.group}", MODE="${cfg.mode}"
+        # ST-Link V3 Loader (what is this?)
+        SUBSYSTEM=="usb", ATTR{idVendor}=="0483", ATTR{idProduct}=="374d", OWNER="${cfg.owner}", GROUP="${cfg.group}", MODE="${cfg.mode}"
+      '';
+      users.groups.plugdev = lib.mkIf (config.group == "plugdev") { };
+    })
+  ];
+
+  meta.maintainers = with lib.maintainers; [ pandapip1 ];
+}
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 5d23788ca4a0..9758dd7d8044 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -111,6 +111,7 @@
   ./hardware/sensor/iio.nix
   ./hardware/sheep-net.nix
   ./hardware/steam-hardware.nix
+  ./hardware/stlink.nix
   ./hardware/system-76.nix
   ./hardware/tenstorrent.nix
   ./hardware/tuxedo-drivers.nix
