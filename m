From: "Kosyrev Serge" <kosyrev.serge@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] luksroot: add integritysetup
Date: Thu, 18 Jan 2024 22:34:48 +0000
Message-ID: <281894.patch.2f90de13dc1e@nixpkgs.nixlore.dev>
In-Reply-To: <281894@nixpkgs.nixlore.dev>
References: <281894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281894/commits/2f90de13dc1efb19ae5b8fb8bcf42b6a9ec7d60f
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This enables raid1-over-integrity-over-luks, with a sister PR.
---
 nixos/modules/system/boot/luksroot.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/system/boot/luksroot.nix b/nixos/modules/system/boot/luksroot.nix
index 221e90b6f38f..5ba8801ea548 100644
--- a/nixos/modules/system/boot/luksroot.nix
+++ b/nixos/modules/system/boot/luksroot.nix
@@ -1013,6 +1013,7 @@ in
     in
     mkIf (!config.boot.initrd.systemd.enable) ''
       copy_bin_and_libs ${pkgs.cryptsetup}/bin/cryptsetup
+      copy_bin_and_libs ${pkgs.cryptsetup}/bin/integritysetup
       copy_bin_and_libs ${askPass}/bin/cryptsetup-askpass
       sed -i s,/bin/sh,$out/bin/sh, $out/bin/cryptsetup-askpass
 
