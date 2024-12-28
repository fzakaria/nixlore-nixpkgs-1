From: "apt-install-coffee" <jordan.mccallum@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ubootArmsomSige7: add attribute
Date: Sat, 28 Dec 2024 06:09:17 +0000
Message-ID: <368731.patch.8de982c2c446@nixpkgs.nixlore.dev>
In-Reply-To: <368731@nixpkgs.nixlore.dev>
References: <368731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368731/commits/8de982c2c446ed2d42576efd5f0a153806a44cc8
X-GitHub-Login: apt-install-coffee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/uboot/default.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
index 7de987053784..6c4b4454fcbe 100644
--- a/pkgs/misc/uboot/default.nix
+++ b/pkgs/misc/uboot/default.nix
@@ -207,6 +207,18 @@ in {
     filesToInstall = ["u-boot-sunxi-with-spl.bin"];
   };
 
+  ubootArmsomSige7 = buildUBoot {
+    defconfig = "sige7-rk3588_defconfig";
+    BL31 = "${armTrustedFirmwareRK3588}/bl31.elf";
+    ROCKCHIP_TPL = rkbin.TPL_RK3588;
+    extraMeta.platforms = [ "aarch64-linux" ];
+    filesToInstall = [
+      "u-boot.itb"
+      "idbloader.img"
+      "u-boot-rockchip.bin"
+    ];
+  };
+
   # http://git.denx.de/?p=u-boot.git;a=blob;f=board/solidrun/clearfog/README;hb=refs/heads/master
   ubootClearfog = buildUBoot {
     defconfig = "clearfog_defconfig";
