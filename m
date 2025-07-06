From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tpm2: check kernel config if TCG_CRB is available
Date: Sun, 06 Jul 2025 22:06:37 +0000
Message-ID: <423032.patch.b80f3cd50a32@nixpkgs.nixlore.dev>
In-Reply-To: <423032@nixpkgs.nixlore.dev>
References: <423032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423032/commits/b80f3cd50a329c2780316b19f3a1d14b3df57a59
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the Raspberry Pi 4 kernel I got the following error:

linux-rpi> root module: tpm-tis
linux-rpi>   copying dependency: /nix/store/difr7fjwgg5dnl5zj3fv6g9hby2c4kyb-linux-rpi-6.6.51-stable_20241008-modules/lib/modules/6.6.51/kernel/drivers/char/tpm/tpm.ko.xz
linux-rpi>   copying dependency: /nix/store/difr7fjwgg5dnl5zj3fv6g9hby2c4kyb-linux-rpi-6.6.51-stable_20241008-modules/lib/modules/6.6.51/kernel/drivers/char/tpm/tpm_tis_core.ko.xz
linux-rpi>   copying dependency: /nix/store/difr7fjwgg5dnl5zj3fv6g9hby2c4kyb-linux-rpi-6.6.51-stable_20241008-modules/lib/modules/6.6.51/kernel/drivers/char/tpm/tpm_tis.ko.xz
linux-rpi> root module: tpm-crb
linux-rpi> modprobe: FATAL: Module tpm-crb not found in directory /nix/store/difr7fjwgg5dnl5zj3fv6g9hby2c4kyb-linux-rpi-6.6.51-stable_20241008-modules/lib/modules/6.6.51
---
 nixos/modules/system/boot/systemd/tpm2.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/nixos/modules/system/boot/systemd/tpm2.nix b/nixos/modules/system/boot/systemd/tpm2.nix
index dcdd08b24783..94dad6b48fc6 100644
--- a/nixos/modules/system/boot/systemd/tpm2.nix
+++ b/nixos/modules/system/boot/systemd/tpm2.nix
@@ -67,9 +67,7 @@
         boot.initrd.availableKernelModules = [
           "tpm-tis"
         ]
-        ++ lib.optional (
-          !(pkgs.stdenv.hostPlatform.isRiscV64 || pkgs.stdenv.hostPlatform.isArmv7)
-        ) "tpm-crb";
+        ++ lib.optional (config.boot.kernelPackages.kernel.config.isEnabled "TCG_CRB") "tpm-crb";
         boot.initrd.systemd.storePaths = [
           pkgs.tpm2-tss
           "${cfg.package}/lib/systemd/systemd-tpm2-setup"
