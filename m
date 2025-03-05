From: "Naxdy" <naxdy@naxdy.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] decklink: fix build for kernel 6.13
Date: Wed, 05 Mar 2025 18:30:14 +0000
Message-ID: <387352.patch.a1e05f1db233@nixpkgs.nixlore.dev>
In-Reply-To: <387352@nixpkgs.nixlore.dev>
References: <387352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387352/commits/a1e05f1db233c43a4b6c157537d9e55673224bbb
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/decklink/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/os-specific/linux/decklink/default.nix b/pkgs/os-specific/linux/decklink/default.nix
index c5d1b570ab51..3c2320b43a26 100644
--- a/pkgs/os-specific/linux/decklink/default.nix
+++ b/pkgs/os-specific/linux/decklink/default.nix
@@ -3,6 +3,7 @@
   lib,
   blackmagic-desktop-video,
   kernel,
+  fetchpatch,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "decklink";
@@ -12,6 +13,15 @@ stdenv.mkDerivation (finalAttrs: {
   # See pkgs/by-name/bl/blackmagic-desktop-video/package.nix for more.
   inherit (blackmagic-desktop-video) src version;
 
+  patches = lib.optionals (lib.versionAtLeast kernel.modDirVersion "6.13") [
+    # needed for version 14.4.x to build for kernel 6.13
+    (fetchpatch {
+      name = "01-update-makefiles";
+      url = "https://aur.archlinux.org/cgit/aur.git/plain/01-update-makefiles.patch?h=decklink";
+      hash = "sha256-l3iu0fG/QJMdGI/WSlNn+qjF4nK25JxoiwhPrMGTqE4=";
+    })
+  ];
+
   KERNELDIR = "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build";
   INSTALL_MOD_PATH = placeholder "out";
 
