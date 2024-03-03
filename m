From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Initial RK3588 support in nixpkgs
Date: Sun, 03 Mar 2024 13:51:11 +0000
Message-ID: <292667.c1975171171@nixpkgs.nixlore.dev>
In-Reply-To: <292667@nixpkgs.nixlore.dev>
References: <292667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292667#issuecomment-1975171171
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@adminy can you try building `rkbin` with the following patch and let me know if it works out for you or not?

```diff
diff --git a/pkgs/by-name/rk/rkbin/package.nix b/pkgs/by-name/rk/rkbin/package.nix
index fb45fa9f53ef..f0105e2423f8 100644
--- a/pkgs/by-name/rk/rkbin/package.nix
+++ b/pkgs/by-name/rk/rkbin/package.nix
@@ -24,6 +24,9 @@ stdenv.mkDerivation rec {

   ROCKCHIP_TPL_RK3588 = "bin/rk35/rk3588_ddr_lp4_2112MHz_lp5_2736MHz_v1.12.bin";

+  BL31_RK3568 = "bin/rk35/rk3568_bl31_v1.43.elf";
+  ROCKCHIP_TPL_RK3568 = "bin/rk35/rk3566_ddr_1056MHz_v1.18.bin";
+
   meta = with lib; {
     description = "Rockchip proprietary bootloader blobs";
     homepage = "https://github.com/rockchip-linux/rkbin";
```

> Quick question: Is Orange Pi 5 Plus something that could be easily added with this PR or Pi 5 and Pi 5 Plus are very different?

I can add _all_ RK3588 boards, it's quite easy! But I didn't because I only have the two boards I mentioned. I can only add support for a board after I have tested the U-Boot package on it or someone else does it for me.

Since you are interested, I can add support for the Orange Pi 5 Plus, **given that you test normal functionality** (testing NVMe boot would be quite nice!). Please apply following patch to my tree (mind the dependency on #277997), build, test and let me know if it works out for you or not! Thank you :)

```diff
diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
index 580277f327c9..3e37d7b228f0 100644
--- a/pkgs/misc/uboot/default.nix
+++ b/pkgs/misc/uboot/default.nix
@@ -417,6 +417,14 @@ in {
     filesToInstall = [ "u-boot.itb" "idbloader.img" "u-boot-rockchip.bin" ];
   };

+  ubootOrangePi5Plus = buildUBoot {
+    defconfig = "orangepi-5-plus-rk3588_defconfig";
+    extraMeta.platforms = ["aarch64-linux"];
+    BL31 = "${armTrustedFirmwareRK3588}/bl31.elf";
+    ROCKCHIP_TPL = "${rkbin}/${rkbin.ROCKCHIP_TPL_RK3588}";
+    filesToInstall = [ "u-boot.itb" "idbloader.img" "u-boot-rockchip.bin" ];
+  };
+
   ubootPcduino3Nano = buildUBoot {
     defconfig = "Linksprite_pcDuino3_Nano_defconfig";
     extraMeta.platforms = ["armv7l-linux"];
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 74ea8f383f8d..21e84b95edb3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -28554,6 +28554,7 @@ with pkgs;
     ubootOlimexA64Teres1
     ubootOrangePi3
     ubootOrangePi5
+    ubootOrangePi5Plus
     ubootOrangePiPc
     ubootOrangePiZeroPlus2H5
     ubootOrangePiZero
```
