From: "Jakob Leifhelm" <jakob.leifhelm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ubootVisionfive2: init at 2024.07
Date: Sat, 10 Aug 2024 11:11:45 +0000
Message-ID: <333652.patch.9054dcd97d82@nixpkgs.nixlore.dev>
In-Reply-To: <333652@nixpkgs.nixlore.dev>
References: <333652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333652/commits/9054dcd97d822447d5f7173dd63a75bad118048f
X-GitHub-Login: leifhelm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/uboot/default.nix     | 16 ++++++++++++++++
 pkgs/top-level/all-packages.nix |  1 +
 2 files changed, 17 insertions(+)

diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
index 8c2fcb2eba53..da7a6aa28299 100644
--- a/pkgs/misc/uboot/default.nix
+++ b/pkgs/misc/uboot/default.nix
@@ -24,6 +24,7 @@
 , armTrustedFirmwareRK3399
 , armTrustedFirmwareRK3588
 , armTrustedFirmwareS905
+, opensbi
 , buildPackages
 }:
 
@@ -637,6 +638,21 @@ in {
     # sf probe; sf update $loadaddr 0 80000
   };
 
+  ubootVisionfive2 = let
+    opensbi_vf2 = opensbi.overrideAttrs (attrs: {
+      makeFlags = attrs.makeFlags ++ [
+        # Matches u-boot documentation: https://docs.u-boot.org/en/latest/board/starfive/visionfive2.html
+        "FW_TEXT_START=0x40000000"
+        "FW_OPTIONS=0"
+      ];
+    });
+  in buildUBoot {
+    defconfig = "starfive_visionfive2_defconfig";
+    extraMeta.platforms = ["riscv64-linux"];
+    OPENSBI = "${opensbi_vf2}/share/opensbi/lp64/generic/firmware/fw_dynamic.bin";
+    filesToInstall = [ "spl/u-boot-spl.bin.normal.out" "u-boot.itb" ];
+  };
+
   ubootWandboard = buildUBoot {
     defconfig = "wandboard_defconfig";
     extraMeta.platforms = ["armv7l-linux"];
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 438a7e074836..b7a11083eda7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -27430,6 +27430,7 @@ with pkgs;
     ubootSopine
     ubootTuringRK1
     ubootUtilite
+    ubootVisionfive2
     ubootWandboard
     ;
 
