From: =?utf-8?q?St=C3=A9phan_Kochen?= <git@stephank.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] virtualization/hcloud: init
Date: Tue, 21 Jan 2025 14:42:38 +0000
Message-ID: <375551.patch.2c5cf237ffc3@nixpkgs.nixlore.dev>
In-Reply-To: <375551@nixpkgs.nixlore.dev>
References: <375551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375551/commits/2c5cf237ffc39f65dd37ee76943ad4d799ae358c
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../scripts/hcloud/create-image.sh            |  37 ++++++
 .../modules/virtualisation/hcloud-config.nix  | 125 ++++++++++++++++++
 nixos/modules/virtualisation/hcloud-image.nix |  32 +++++
 3 files changed, 194 insertions(+)
 create mode 100755 nixos/maintainers/scripts/hcloud/create-image.sh
 create mode 100644 nixos/modules/virtualisation/hcloud-config.nix
 create mode 100644 nixos/modules/virtualisation/hcloud-image.nix

diff --git a/nixos/maintainers/scripts/hcloud/create-image.sh b/nixos/maintainers/scripts/hcloud/create-image.sh
new file mode 100755
index 000000000000..8ce769699963
--- /dev/null
+++ b/nixos/maintainers/scripts/hcloud/create-image.sh
@@ -0,0 +1,37 @@
+#!/usr/bin/env nix-shell
+#! nix-shell -i bash -p hcloud-upload-image
+
+set -euo pipefail
+
+if [[ $# -ne 1 ]]; then
+    echo >&2 "Usage: $0 <x86|arm>"
+    exit 64
+fi
+
+hetzner_arch="$1"
+case "$hetzner_arch" in
+    x86)
+        nix_arch="x86_64"
+        ;;
+    arm)
+        nix_arch="aarch64"
+        ;;
+    *)
+        echo >&2 "Unknown Hetzner architecture: ${hetzner_arch}"
+        exit 64
+        ;;
+esac
+
+cd "$(dirname "${BASH_SOURCE[0]}")"
+
+nix-build '../../../lib/eval-config.nix' \
+   -A config.system.build.image \
+   --arg modules "[ ../../../modules/virtualisation/hcloud-image.nix ]" \
+   --argstr system "${nix_arch}-linux" \
+   -o hcloud
+
+image="$(echo hcloud/nixos-image-hcloud-*.img)"
+hcloud-upload-image upload \
+    --architecture "${hetzner_arch}" \
+    --description "$(basename "${image}")" \
+    --image-path "${image}"
diff --git a/nixos/modules/virtualisation/hcloud-config.nix b/nixos/modules/virtualisation/hcloud-config.nix
new file mode 100644
index 000000000000..dcad1576bdc1
--- /dev/null
+++ b/nixos/modules/virtualisation/hcloud-config.nix
@@ -0,0 +1,125 @@
+# Configuration for Hetzner Cloud virtual servers.
+
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.hcloud;
+  dynamicHostname = config.networking.hostName == "";
+in
+
+{
+  imports = [
+    ../profiles/qemu-guest.nix
+  ];
+
+  options = {
+    hcloud = {
+      efi = lib.mkOption {
+        default = pkgs.stdenv.hostPlatform.isAarch64;
+        defaultText = lib.literalExpression "pkgs.stdenv.hostPlatform.isAarch64";
+        internal = true;
+        description = ''
+          Whether the server is using EFI to boot.
+        '';
+      };
+
+      networkGeneratorPackage = lib.mkPackageOption pkgs "systemd-network-generator-hcloud" { };
+
+      fetchMetadata = lib.mkOption {
+        default = false;
+        description = ''
+          Whether to make server metadata available as
+          {file}`/run/hcloud-metadata` and {file}`/run/hcloud-userdata`.
+        '';
+      };
+    };
+  };
+
+  config = {
+
+    boot.growPartition = true;
+
+    fileSystems."/" = {
+      device = "/dev/disk/by-label/nixos";
+      fsType = "ext4";
+      autoResize = true;
+    };
+
+    fileSystems."/boot" = lib.mkIf cfg.efi {
+      device = "/dev/disk/by-label/ESP";
+      fsType = "vfat";
+      options = [ "umask=0077" ];
+    };
+
+    boot.loader = {
+      grub.enable = !cfg.efi;
+      grub.device = "/dev/sda";
+      systemd-boot.enable = cfg.efi;
+      efi.canTouchEfiVariables = true;
+    };
+
+    # Set the hostname from server metadata by default.
+    networking.hostName = lib.mkDefault "";
+
+    # Allow root logins only using the SSH key that the user specified
+    # at server creation time.
+    services.openssh = {
+      enable = true;
+      settings.PermitRootLogin = "prohibit-password";
+    };
+
+    # Per: https://community.hetzner.com/tutorials/install-and-configure-ntp
+    networking.timeServers = [
+      "ntp1.hetzner.de"
+      "ntp2.hetzner.com"
+      "ntp3.hetzner.net"
+    ];
+
+    # Generate network configuration for systemd-networkd.
+    #
+    # This is primarily useful to configure IPv6 on the primary interfaces.
+    # Private networks do not appear to be listed in metadata, nor do they
+    # support IPv6, but the regular `useDHCP = true` fallback works fine.
+    networking.useNetworkd = lib.mkDefault true;
+    systemd.packages = [ cfg.networkGeneratorPackage ];
+    systemd.targets.sysinit.wants = [ "systemd-network-generator-hcloud.service" ];
+    systemd.services.systemd-network-generator-hcloud = {
+      # Replace the command to set additional arguments.
+      serviceConfig.ExecStart = [
+        ""
+        (
+          "${cfg.networkGeneratorPackage}/bin/systemd-network-generator-hcloud"
+          # For the below postStart script.
+          + lib.optionalString dynamicHostname " --write-hostname /run/hcloud-hostname"
+          + " --write-public-keys /run/hcloud-public-keys"
+          # For general use.
+          + lib.optionalString cfg.fetchMetadata " --write-metadata /run/hcloud-metadata --write-userdata /run/hcloud-userdata"
+        )
+      ];
+      # Amend the service with a script that applies other metadata properties.
+      postStart =
+        lib.optionalString dynamicHostname ''
+          if [[ -s /run/hcloud-hostname ]]; then
+            echo "setting hostname..."
+            ${pkgs.nettools}/bin/hostname $(</run/hcloud-hostname)
+            rm /run/hcloud-hostname
+          fi
+        ''
+        + ''
+          if [[ -e /run/hcloud-public-keys ]]; then
+            echo "configuring root ssh authorized keys..."
+            install -o root -g root -m 0700 -d /root/.ssh/
+            mv /run/hcloud-public-keys /root/.ssh/authorized_keys
+          fi
+        '';
+    };
+
+  };
+
+  meta.maintainers = with lib.maintainers; [ stephank ];
+}
diff --git a/nixos/modules/virtualisation/hcloud-image.nix b/nixos/modules/virtualisation/hcloud-image.nix
new file mode 100644
index 000000000000..e3139b67e0ec
--- /dev/null
+++ b/nixos/modules/virtualisation/hcloud-image.nix
@@ -0,0 +1,32 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.hcloud;
+in
+
+{
+  imports = [
+    ./hcloud-config.nix
+    ../image/file-options.nix
+  ];
+
+  config.system.nixos.tags = [ "hcloud" ];
+  config.image.extension = "raw";
+  config.system.build.image = import ../../lib/make-disk-image.nix {
+    inherit lib config pkgs;
+    inherit (config.image) baseName;
+    partitionTableType = if cfg.efi then "efi" else "legacy";
+    configFile = pkgs.writeText "configuration.nix" ''
+      { modulesPath, ... }: {
+        imports = [ "''${modulesPath}/virtualisation/hcloud-config.nix" ];
+      }
+    '';
+  };
+
+  meta.maintainers = with lib.maintainers; [ stephank ];
+}
