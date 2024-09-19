From: "scrufulufugus" <smonson@irbash.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] system76-power: Move out of kernel category
Date: Thu, 19 Sep 2024 01:37:55 +0000
Message-ID: <342921.patch.6edeaa789e8b@nixpkgs.nixlore.dev>
In-Reply-To: <342921@nixpkgs.nixlore.dev>
References: <342921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342921/commits/6edeaa789e8bead1f53909fbcffa340889b08335
X-GitHub-Login: sjmonson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

system76-power: add alias at old location
---
 nixos/modules/hardware/system-76.nix | 2 +-
 pkgs/top-level/all-packages.nix      | 2 ++
 pkgs/top-level/linux-kernels.nix     | 3 +--
 3 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/hardware/system-76.nix b/nixos/modules/hardware/system-76.nix
index ca40ee0ebb37..d81c59fbc924 100644
--- a/nixos/modules/hardware/system-76.nix
+++ b/nixos/modules/hardware/system-76.nix
@@ -36,7 +36,7 @@ let
     };
   };
 
-  power-pkg = config.boot.kernelPackages.system76-power;
+  power-pkg = pkgs.system76-power;
   powerConfig = mkIf cfg.power-daemon.enable {
     # Make system76-power usable by root from the command line.
     environment.systemPackages = [ power-pkg ];
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1254d45dda59..977517937697 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26392,6 +26392,8 @@ with pkgs;
 
   system76-keyboard-configurator = callPackage ../applications/misc/system76-keyboard-configurator { };
 
+  system76-power = callPackage ../os-specific/linux/system76-power { };
+
   ocf-resource-agents = callPackage ../os-specific/linux/ocf-resource-agents { };
 
   open-vm-tools-headless = open-vm-tools.override { withX = false; };
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index cbcee495efd8..268811b3f0a0 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -532,8 +532,6 @@ in {
 
     system76-acpi = callPackage ../os-specific/linux/system76-acpi { };
 
-    system76-power = callPackage ../os-specific/linux/system76-power { };
-
     system76-io = callPackage ../os-specific/linux/system76-io { };
 
     system76-scheduler = callPackage ../os-specific/linux/system76-scheduler { };
@@ -624,6 +622,7 @@ in {
     xmm7360-pci = throw "Support for the XMM7360 WWAN card was added to the iosm kmod in mainline kernel version 5.18";
     amdgpu-pro = throw "amdgpu-pro was removed due to lack of maintenance"; # Added 2024-06-16
     kvdo = throw "kvdo was removed, because it was added to mainline in kernel version 6.9"; # Added 2024-07-08
+    system76-power = lib.warn "kernelPackages.system76-power is now pkgs.system76-power" pkgs.system76-power; # Added 2024-10-16
   });
 
   hardenedPackagesFor = kernel: overrides: packagesFor (hardenedKernelFor kernel overrides);
