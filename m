From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.digimend: fix build with kernel >= 6.12
Date: Sun, 02 Feb 2025 14:10:26 +0000
Message-ID: <378830.patch.8974760c6687@nixpkgs.nixlore.dev>
In-Reply-To: <378830@nixpkgs.nixlore.dev>
References: <378830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378830/commits/8974760c6687760c88a4b7e5ae6dd844cde4179b
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/digimend/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/os-specific/linux/digimend/default.nix b/pkgs/os-specific/linux/digimend/default.nix
index e94ae1646dfa..ea8ed4ccf07d 100644
--- a/pkgs/os-specific/linux/digimend/default.nix
+++ b/pkgs/os-specific/linux/digimend/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   kernel,
   kernelModuleMakeFlags,
 }:
@@ -17,6 +18,14 @@ stdenv.mkDerivation rec {
     hash = "sha256-YYCxTyoZGMnqC2nKkRi5Z1uofldGvJDGY2/sO9iMNIo=";
   };
 
+  patches = [
+    (fetchpatch {
+      name = "digimend-linux-6.12.patch";
+      url = "https://github.com/DIGImend/digimend-kernel-drivers/commit/f3c7c7f1179fc786a8e5aad027d4db904c31b42c.patch";
+      sha256 = "17ar96n5qaxsvmx2s0fcz3iiv59i7bwc6jdj05vjz29gqy95l91j";
+    })
+  ];
+
   postPatch = ''
     sed 's/udevadm /true /' -i Makefile
     sed 's/depmod /true /' -i Makefile
