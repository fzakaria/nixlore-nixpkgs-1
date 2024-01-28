From: "leo60228" <leo@60228.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux_rpi5: init at 6.1.63-stable_20231123
Date: Sun, 28 Jan 2024 02:55:51 +0000
Message-ID: <284391.patch.d590e2afd0ac@nixpkgs.nixlore.dev>
In-Reply-To: <284391@nixpkgs.nixlore.dev>
References: <284391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284391/commits/d590e2afd0ac61f4c6510fc2f969cbdda789dc56
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/linux-rpi.nix | 1 +
 pkgs/top-level/aliases.nix                  | 2 ++
 pkgs/top-level/linux-kernels.nix            | 9 +++++++++
 3 files changed, 12 insertions(+)

diff --git a/pkgs/os-specific/linux/kernel/linux-rpi.nix b/pkgs/os-specific/linux/kernel/linux-rpi.nix
index ee6516045470..8e2a5e85cb24 100644
--- a/pkgs/os-specific/linux/kernel/linux-rpi.nix
+++ b/pkgs/os-specific/linux/kernel/linux-rpi.nix
@@ -21,6 +21,7 @@ lib.overrideDerivation (buildLinux (args // {
     "2" = "bcm2709_defconfig";
     "3" = if stdenv.hostPlatform.isAarch64 then "bcmrpi3_defconfig" else "bcm2709_defconfig";
     "4" = "bcm2711_defconfig";
+    "5" = "bcm2712_defconfig";
   }.${toString rpiVersion};
 
   features = {
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 796bc920e574..d66b69becb3b 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -569,6 +569,7 @@ mapAliases ({
   linuxPackages_rpi2 = linuxKernel.packages.linux_rpi2;
   linuxPackages_rpi3 = linuxKernel.packages.linux_rpi3;
   linuxPackages_rpi4 = linuxKernel.packages.linux_rpi4;
+  linuxPackages_rpi5 = linuxKernel.packages.linux_rpi5;
   linuxPackages_rt_5_10 = linuxKernel.packages.linux_rt_5_10;
   linuxPackages_rt_5_15 = linuxKernel.packages.linux_rt_5_15;
   linuxPackages_rt_5_4 = linuxKernel.packages.linux_rt_5_4;
@@ -595,6 +596,7 @@ mapAliases ({
   linux_rpi2 = linuxKernel.kernels.linux_rpi2;
   linux_rpi3 = linuxKernel.kernels.linux_rpi3;
   linux_rpi4 = linuxKernel.kernels.linux_rpi4;
+  linux_rpi5 = linuxKernel.kernels.linux_rpi5;
 
   # Added 2021-04-04
   linuxPackages_xen_dom0 = linuxPackages;
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index 9017edd70126..6c0dc070b449 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -96,6 +96,14 @@ in {
       rpiVersion = 4;
     };
 
+    linux_rpi5 = callPackage ../os-specific/linux/kernel/linux-rpi.nix {
+      kernelPatches = with kernelPatches; [
+        bridge_stp_helper
+        request_key_helper
+      ];
+      rpiVersion = 5;
+    };
+
     linux_4_19 = callPackage ../os-specific/linux/kernel/mainline.nix {
       branch = "4.19";
       kernelPatches =
@@ -615,6 +623,7 @@ in {
     linux_rpi2 = packagesFor kernels.linux_rpi2;
     linux_rpi3 = packagesFor kernels.linux_rpi3;
     linux_rpi4 = packagesFor kernels.linux_rpi4;
+    linux_rpi5 = packagesFor kernels.linux_rpi5;
      __attrsFailEvaluation = true;
   };
 
