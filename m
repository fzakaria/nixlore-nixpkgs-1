From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/14] nixos/tests/installer: add newly missing switch-to-configuration dependencies
Date: Sun, 08 Sep 2024 05:30:14 +0000
Message-ID: <340445.patch.8a41d0f9923e@nixpkgs.nixlore.dev>
In-Reply-To: <340445@nixpkgs.nixlore.dev>
References: <340445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340445/commits/8a41d0f9923e95c095c7f96592d47bb435fab1b2
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/installer.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
index 8467220942ac..d4caf3ceaf1f 100644
--- a/nixos/tests/installer.nix
+++ b/nixos/tests/installer.nix
@@ -635,6 +635,7 @@ let
             (python3.withPackages (p: [ p.mistune ]))
             shared-mime-info
             sudo
+            switch-to-configuration-ng
             texinfo
             unionfs-fuse
             xorg.lndir
@@ -648,6 +649,10 @@ let
           in [
             (pkgs.grub2.override { inherit zfsSupport; })
             (pkgs.grub2_efi.override { inherit zfsSupport; })
+            pkgs.nixos-artwork.wallpapers.simple-dark-gray-bootloader
+            pkgs.perlPackages.FileCopyRecursive
+            pkgs.perlPackages.XMLSAX
+            pkgs.perlPackages.XMLSAXBase
           ])
           ++ optionals (bootLoader == "systemd-boot") [
             pkgs.zstd.bin
