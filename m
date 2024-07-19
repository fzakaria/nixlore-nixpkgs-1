From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ubootPinecube: init
Date: Fri, 19 Jul 2024 16:47:56 +0000
Message-ID: <328478.patch.010a5bddab60@nixpkgs.nixlore.dev>
In-Reply-To: <328478@nixpkgs.nixlore.dev>
References: <328478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328478/commits/010a5bddab60ebbeabe102ad68081cad31d7a592
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

context: https://cl.forkos.org/c/nixpkgs/+/81
---
 pkgs/misc/uboot/default.nix     | 6 ++++++
 pkgs/top-level/all-packages.nix | 1 +
 2 files changed, 7 insertions(+)

diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
index ddac420f9be0..1f4262819210 100644
--- a/pkgs/misc/uboot/default.nix
+++ b/pkgs/misc/uboot/default.nix
@@ -461,6 +461,12 @@ in {
     filesToInstall = [ "u-boot.itb" "idbloader.img"];
   };
 
+  ubootPinecube = buildUBoot {
+    defconfig = "pinecube_defconfig";
+    extraMeta.platforms = ["armv7l-linux"];
+    filesToInstall = [ "u-boot-sunxi-with-spl.bin" ];
+  };
+
   ubootQemuAarch64 = buildUBoot {
     defconfig = "qemu_arm64_defconfig";
     extraMeta.platforms = ["aarch64-linux"];
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b2018bdc1ec2..7b0633101347 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -27709,6 +27709,7 @@ with pkgs;
     ubootPine64LTS
     ubootPinebook
     ubootPinebookPro
+    ubootPinecube
     ubootQemuAarch64
     ubootQemuArm
     ubootQemuRiscv64Smode
