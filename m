From: "scrufulufugus" <smonson@irbash.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] system76-scheduler: Move out of kernel category
Date: Thu, 19 Sep 2024 01:37:56 +0000
Message-ID: <342921.patch.c419b71b10f9@nixpkgs.nixlore.dev>
In-Reply-To: <342921@nixpkgs.nixlore.dev>
References: <342921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342921/commits/c419b71b10f979f907934f4299bfe6db84b5db75
X-GitHub-Login: sjmonson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

system76-scheduler: add alias at old location
---
 nixos/modules/services/desktops/system76-scheduler.nix | 4 ++--
 pkgs/top-level/all-packages.nix                        | 2 ++
 pkgs/top-level/linux-kernels.nix                       | 3 +--
 3 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/desktops/system76-scheduler.nix b/nixos/modules/services/desktops/system76-scheduler.nix
index b021ae6bfbfa..436fc5b14bd2 100644
--- a/nixos/modules/services/desktops/system76-scheduler.nix
+++ b/nixos/modules/services/desktops/system76-scheduler.nix
@@ -95,8 +95,8 @@ in {
 
       package = mkOption {
         type = types.package;
-        default = config.boot.kernelPackages.system76-scheduler;
-        defaultText = literalExpression "config.boot.kernelPackages.system76-scheduler";
+        default = pkgs.system76-scheduler;
+        defaultText = literalExpression "pkgs.system76-scheduler";
         description = "Which System76-Scheduler package to use.";
       };
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 977517937697..49abf31d946d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26394,6 +26394,8 @@ with pkgs;
 
   system76-power = callPackage ../os-specific/linux/system76-power { };
 
+  system76-scheduler = callPackage ../os-specific/linux/system76-scheduler { };
+
   ocf-resource-agents = callPackage ../os-specific/linux/ocf-resource-agents { };
 
   open-vm-tools-headless = open-vm-tools.override { withX = false; };
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index 268811b3f0a0..3cdd8f9f53e2 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -534,8 +534,6 @@ in {
 
     system76-io = callPackage ../os-specific/linux/system76-io { };
 
-    system76-scheduler = callPackage ../os-specific/linux/system76-scheduler { };
-
     tmon = callPackage ../os-specific/linux/tmon { };
 
     tp_smapi = callPackage ../os-specific/linux/tp_smapi { };
@@ -623,6 +621,7 @@ in {
     amdgpu-pro = throw "amdgpu-pro was removed due to lack of maintenance"; # Added 2024-06-16
     kvdo = throw "kvdo was removed, because it was added to mainline in kernel version 6.9"; # Added 2024-07-08
     system76-power = lib.warn "kernelPackages.system76-power is now pkgs.system76-power" pkgs.system76-power; # Added 2024-10-16
+    system76-scheduler = lib.warn "kernelPackages.system76-scheduler is now pkgs.system76-scheduler" pkgs.system76-scheduler; # Added 2024-10-16
   });
 
   hardenedPackagesFor = kernel: overrides: packagesFor (hardenedKernelFor kernel overrides);
