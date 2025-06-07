From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fwupd-efi: 1.6 -> 1.7
Date: Sat, 07 Jun 2025 23:06:22 +0000
Message-ID: <414593.c2953193890@nixpkgs.nixlore.dev>
In-Reply-To: <414593@nixpkgs.nixlore.dev>
References: <414593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414593#issuecomment-2953193890
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should also squash these commits. I am not sure how familiar you are with Git, but `git rebase -i master` allows you to edit and re‐order commits, or meld them into a previous one using the `fixup` command.

I think it should be fine to make this a single commit, but if you want to keep things extra clean, you could split the introduction of the `finalAttrs` pattern into a separate one like this:
```
commit 5c5d46c1ca04d5841f10150b8469a9d9c0139cbd
Author: J Biel <961717+jbiel@users.noreply.github.com>
Date:   Sat Jun 7 15:48:21 2025 -0600

    fwupd-efi: use finalAttrs pattern

diff --git a/pkgs/by-name/fw/fwupd-efi/package.nix b/pkgs/by-name/fw/fwupd-efi/package.nix
index 6d0432c64437..2a144290a2a1 100644
--- a/pkgs/by-name/fw/fwupd-efi/package.nix
+++ b/pkgs/by-name/fw/fwupd-efi/package.nix
@@ -10,12 +10,12 @@
   python3Packages,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "fwupd-efi";
   version = "1.7";
 
   src = fetchurl {
-    url = "https://github.com/fwupd/fwupd-efi/archive/refs/tags/${version}.tar.gz";
+    url = "https://github.com/fwupd/fwupd-efi/archive/refs/tags/${finalAttrs.version}.tar.gz";
     hash = "sha256-ltT8RUZxWbJmTOhu59UDDiZf201KTXdAgGVNL1sVYf8=";
   };
 
@@ -43,8 +43,8 @@ stdenv.mkDerivation rec {
     "-Defi-ldsdir=${gnu-efi}/lib"
     "-Defi_sbat_distro_id=nixos"
     "-Defi_sbat_distro_summary=NixOS"
-    "-Defi_sbat_distro_pkgname=${pname}"
-    "-Defi_sbat_distro_version=${version}"
+    "-Defi_sbat_distro_pkgname=${finalAttrs.pname}"
+    "-Defi_sbat_distro_version=${finalAttrs.version}"
     "-Defi_sbat_distro_url=https://search.nixos.org/packages?channel=unstable&show=fwupd-efi&from=0&size=50&sort=relevance&query=fwupd-efi"
     "-Dgenpeimg=disabled"
   ];

commit d9bb45b15cce7d0d2058a0a4588e9279b9630eef
Author: Jared Biel <961717+jbiel@users.noreply.github.com>
Date:   Fri Jun 6 13:58:38 2025 -0500

    fwupd-efi: 1.6 -> 1.7

diff --git a/pkgs/by-name/fw/fwupd-efi/package.nix b/pkgs/by-name/fw/fwupd-efi/package.nix
index 51c99880c287..6d0432c64437 100644
--- a/pkgs/by-name/fw/fwupd-efi/package.nix
+++ b/pkgs/by-name/fw/fwupd-efi/package.nix
@@ -12,11 +12,11 @@
 
 stdenv.mkDerivation rec {
   pname = "fwupd-efi";
-  version = "1.6";
+  version = "1.7";
 
   src = fetchurl {
-    url = "https://github.com/fwupd/fwupd-efi/releases/download/${version}/fwupd-efi-${version}.tar.xz";
-    hash = "sha256-r9CAWirQgafK/y71vABM46AUe1OAFejsqWY0FxaxJg4=";
+    url = "https://github.com/fwupd/fwupd-efi/archive/refs/tags/${version}.tar.gz";
+    hash = "sha256-ltT8RUZxWbJmTOhu59UDDiZf201KTXdAgGVNL1sVYf8=";
   };
 
   nativeBuildInputs = [
@@ -46,6 +46,7 @@ stdenv.mkDerivation rec {
     "-Defi_sbat_distro_pkgname=${pname}"
     "-Defi_sbat_distro_version=${version}"
     "-Defi_sbat_distro_url=https://search.nixos.org/packages?channel=unstable&show=fwupd-efi&from=0&size=50&sort=relevance&query=fwupd-efi"
+    "-Dgenpeimg=disabled"
   ];
 
   meta = with lib; {
```
