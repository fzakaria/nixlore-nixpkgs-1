From: "Matei Dibu" <contact@mateidibu.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/profiles: add xen-guest profile
Date: Mon, 18 Dec 2023 18:45:47 +0000
Message-ID: <275239.patch.fd04692ce6b8@nixpkgs.nixlore.dev>
In-Reply-To: <275239@nixpkgs.nixlore.dev>
References: <275239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275239/commits/fd04692ce6b85709cf462ac8e74f5d28935a514e
X-GitHub-Login: matdibu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/profiles/xen-guest.nix | 30 ++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 nixos/modules/profiles/xen-guest.nix

diff --git a/nixos/modules/profiles/xen-guest.nix b/nixos/modules/profiles/xen-guest.nix
new file mode 100644
index 000000000000..f81aba699687
--- /dev/null
+++ b/nixos/modules/profiles/xen-guest.nix
@@ -0,0 +1,30 @@
+# Common configuration for virtual machines running under Xen
+{lib, ...}: {
+  # Kernel modules used during the boot process
+  boot.initrd.availableKernelModules = [
+    "xen_blkfront"  # disks
+    "xen_netfront"  # network
+    "xen_pcifront"  # PCI for PV guests
+    "xen_scsifront" # SCSI passthrough
+    "xen_hcd" # usb passthrough
+    # "hvc_xen"          # console                                  # builtin enabled by HVC_XEN_FRONTEND
+    # "xen_pvh"          # Support for running as a PVH guest       # builtin enabled by XEN_PVH
+    # "xen_platform_pci" # Support running as a Xen PVHVM guest     # builtin enabled by XEN_PVHVM_GUEST
+    # "sys-hypervisor"   # Create xen entries under /sys/hypervisor # builtin enabled by XEN_SYS_HYEPRVISOR
+  ];
+  # Kernel modules used in the running system
+  boot.kernelModules = [
+    "xen_wdt"       # watchdog, Xen >= 4.0
+    "xen_balloon"   # memory balloon
+    "xen_fbfront"   # framebuffer
+    "drm_xen_front" # Direct Rendering Manager frontend
+    "xen_kbdfront"  # keyboard/mouse/pointer/multi-touch
+    "xen_tpmfront"  # TPM
+    "snd_xen_front" # sound
+    "xenfs"         # Xen filesystem
+    "9pnet_xen"     # 9P Xen Transport
+  ];
+
+  # Don't run ntpd, since we should get the correct time from Dom0.
+  services.timesyncd.enable = lib.mkDefault false;
+}
