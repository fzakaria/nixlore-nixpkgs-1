From: "Shea Levy" <slevy@anduril.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ipu6: Don't build out-of-tree driver for kernels that have it
Date: Sun, 04 Aug 2024 13:12:22 +0000
Message-ID: <332240.patch.486943af0026@nixpkgs.nixlore.dev>
In-Reply-To: <332240@nixpkgs.nixlore.dev>
References: <332240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332240/commits/486943af002650cfea2022270173759691816abf
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3bfeae1428eac1e60a304268bf7dc218f152b145)
---
 nixos/modules/hardware/video/webcam/ipu6.nix | 6 +++---
 pkgs/top-level/linux-kernels.nix             | 5 ++++-
 2 files changed, 7 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/hardware/video/webcam/ipu6.nix b/nixos/modules/hardware/video/webcam/ipu6.nix
index de47fe3f6b5a..ae54e24ee2da 100644
--- a/nixos/modules/hardware/video/webcam/ipu6.nix
+++ b/nixos/modules/hardware/video/webcam/ipu6.nix
@@ -26,9 +26,9 @@ in
 
   config = mkIf cfg.enable {
 
-    boot.extraModulePackages = with config.boot.kernelPackages; [
-      ipu6-drivers
-    ];
+    # Module is upstream as of 6.10
+    boot.extraModulePackages = with config.boot.kernelPackages;
+      optional (kernelOlder "6.10") ipu6-drivers;
 
     hardware.firmware = with pkgs; [
       ipu6-camera-bins
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index a057d451fa5e..89b06a9fc23a 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -374,7 +374,10 @@ in {
 
     intel-speed-select = if lib.versionAtLeast kernel.version "5.3" then callPackage ../os-specific/linux/intel-speed-select { } else null;
 
-    ipu6-drivers = callPackage ../os-specific/linux/ipu6-drivers {};
+    ipu6-drivers =
+      if kernelOlder "6.10"
+      then callPackage ../os-specific/linux/ipu6-drivers {}
+      else null;
 
     ivsc-driver = callPackage ../os-specific/linux/ivsc-driver {};
 
