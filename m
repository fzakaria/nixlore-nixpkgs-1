From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/vpp: init
Date: Thu, 22 Feb 2024 01:38:56 +0000
Message-ID: <290529.patch.669cf962c9c7@nixpkgs.nixlore.dev>
In-Reply-To: <290529@nixpkgs.nixlore.dev>
References: <290529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290529/commits/669cf962c9c7f7d36c3c0b7db0b0febd003d406d
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a fairly primitive NixOS module, it does not offer RFC42 because
it can be hard to get right on the first try.

Your deployment on your baremetal system may vary and may require personal overrides.
It offers simple defaults for the hugepages setup and kernel modules stuff.

If you want a better NixOS module, please chime in with usecases.

Signed-off-by: Raito Bezarius <masterancpp@gmail.com>
---
 nixos/modules/module-list.nix             |  1 +
 nixos/modules/services/networking/vpp.nix | 52 +++++++++++++++++++++++
 2 files changed, 53 insertions(+)
 create mode 100644 nixos/modules/services/networking/vpp.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index ba5bfe0a4b11..111508a2d77f 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1173,6 +1173,7 @@
   ./services/networking/zeronet.nix
   ./services/networking/zerotierone.nix
   ./services/networking/znc/default.nix
+  ./services/networking/vpp.nix
   ./services/printing/cupsd.nix
   ./services/printing/ipp-usb.nix
   ./services/printing/cups-pdf.nix
diff --git a/nixos/modules/services/networking/vpp.nix b/nixos/modules/services/networking/vpp.nix
new file mode 100644
index 000000000000..58a779fec368
--- /dev/null
+++ b/nixos/modules/services/networking/vpp.nix
@@ -0,0 +1,52 @@
+{ pkgs, config, lib, ... }:
+let
+  inherit (lib) mkEnableOption mkPackageOption mkIf types mkOption;
+  cfg = config.services.vpp;
+in
+{
+  options.services.vpp = {
+    enable = mkEnableOption ''
+      vector packet processing framework.
+
+      VPP replaces the Linux network stack by a userspace-based network stack,
+      driven by `vppctl`. You can enable the Linux Control Plane to continue
+      to interop with Linux APIs.
+    '';
+
+    package = mkPackageOption pkgs "vpp" { };
+
+    configFile = mkOption {
+      type = types.path;
+      description = "VPP configuration file for startup";
+    };
+  };
+
+  config = mkIf cfg.enable {
+    users.groups.vpp = {};
+    environment.systemPackages = [ cfg.package ];
+    boot.kernel.sysctl = {
+     "vm.nr_hugepages" = lib.mkDefault 1024;
+     "max_map_count" = lib.mkDefault 3096;
+     "hugetlb_shm_group" = lib.mkDefault 0;
+      # Assert that shm max ≥ total size of hugepages.
+      "shmmax" = lib.mkDefault 2147483648;
+    };
+    systemd.services.vpp = {
+      description = "Vector Packet Processing process";
+      after = [ "syslog.target" "network.target" "auditd.service" ];
+      serviceConfig = {
+        ExecStartPre = [
+          "-${pkgs.coreutils}/bin/rm -f /dev/shm/db /dev/shm/global_vm /dev/shm/vpe-api"
+          "-/run/current-system/sw/bin/modprobe uio_pci_generic"
+        ];
+
+        ExecStart = "${cfg.package}/bin/vpp -c ${cfg.configFile}";
+        Type = "simple";
+        Restart = "on-failure";
+        RestartSec = "5s";
+        RuntimeDirectory = "vpp";
+      };
+      wantedBy = [ "multi-user.target" ];
+    };
+  };
+}
