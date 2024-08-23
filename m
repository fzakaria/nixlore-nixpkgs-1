From: "ghpzin" <ghpzin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/nixos-rebuild-install-bootloader: fix build on hydra
Date: Fri, 23 Aug 2024 17:17:59 +0000
Message-ID: <336819.patch.c6dd442b3652@nixpkgs.nixlore.dev>
In-Reply-To: <336819@nixpkgs.nixlore.dev>
References: <336819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336819/commits/c6dd442b3652f80766828406321df0a17ecd21c3
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- replace 'includeBuildDependencies' with explicit list of dependencies
from nixos/tests/installer.nix to reduce size of vm disk image
- add log for output from '--install-bootloader' command
---
 .../nixos-rebuild-install-bootloader.nix      | 37 ++++++++++++++++++-
 1 file changed, 36 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/nixos-rebuild-install-bootloader.nix b/nixos/tests/nixos-rebuild-install-bootloader.nix
index 94554a93bd63..411a0767f1c2 100644
--- a/nixos/tests/nixos-rebuild-install-bootloader.nix
+++ b/nixos/tests/nixos-rebuild-install-bootloader.nix
@@ -14,7 +14,41 @@ import ./make-test-python.nix ({ pkgs, ... }: {
         connect-timeout = 1;
       };
 
-      system.includeBuildDependencies = true;
+      # From nixos/tests/installer.nix
+      # The test cannot access the network, so any packages we
+      # need must be included in the VM.
+      system.extraDependencies = with pkgs; [
+        bintools
+        brotli
+        brotli.dev
+        brotli.lib
+        desktop-file-utils
+        docbook5
+        docbook_xsl_ns
+        kbd.dev
+        kmod.dev
+        libarchive.dev
+        libxml2.bin
+        libxslt.bin
+        nixos-artwork.wallpapers.simple-dark-gray-bottom
+        ntp
+        perlPackages.ListCompare
+        perlPackages.XMLLibXML
+        # make-options-doc/default.nix
+        (python3.withPackages (p: [ p.mistune ]))
+        shared-mime-info
+        sudo
+        texinfo
+        unionfs-fuse
+        xorg.lndir
+
+        # add curl so that rather than seeing the test attempt to download
+        # curl's tarball, we see what it's trying to download
+        curl
+
+        # for --install-bootloader
+        grub2
+      ];
 
       virtualisation = {
         cores = 2;
@@ -62,6 +96,7 @@ import ./make-test-python.nix ({ pkgs, ... }: {
       with subtest("Switch system again and install bootloader"):
           result = machine.succeed("nixos-rebuild switch --install-bootloader 2>&1")
           # install-grub2.pl messages
+          machine.log(result)
           assert "updating GRUB 2 menu..." in result
           assert "installing the GRUB 2 boot loader on /dev/vda..." in result
           # GRUB message
