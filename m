From: "Guillaume Girol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixosTests.os-prober: fix
Date: Sat, 19 Oct 2024 20:09:49 +0000
Message-ID: <349856.patch.739f62465206@nixpkgs.nixlore.dev>
In-Reply-To: <349856@nixpkgs.nixlore.dev>
References: <349856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349856/commits/739f62465206a75be4128c7cf54e7ffa62fe63af
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/os-prober.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/nixos/tests/os-prober.nix b/nixos/tests/os-prober.nix
index 034de0620d88..18b646c80890 100644
--- a/nixos/tests/os-prober.nix
+++ b/nixos/tests/os-prober.nix
@@ -84,6 +84,10 @@ in {
           docbook5
           docbook_xsl_ns
           grub2
+          nixos-artwork.wallpapers.simple-dark-gray-bootloader
+          perlPackages.FileCopyRecursive
+          perlPackages.XMLSAX
+          perlPackages.XMLSAXBase
           kbd
           kbd.dev
           kmod.dev
@@ -92,16 +96,20 @@ in {
           libxml2.bin
           libxslt.bin
           nixos-artwork.wallpapers.simple-dark-gray-bottom
-          ntp
+          perlPackages.ConfigIniFiles
+          perlPackages.FileSlurp
+          perlPackages.JSON
           perlPackages.ListCompare
           perlPackages.XMLLibXML
-          python3
+          # make-options-doc/default.nix
+          (python3.withPackages (p: [ p.mistune ]))
           shared-mime-info
-          stdenv
           sudo
+          switch-to-configuration-ng
           texinfo
           unionfs-fuse
           xorg.lndir
+          os-prober
 
           # add curl so that rather than seeing the test attempt to download
           # curl's tarball, we see what it's trying to download
