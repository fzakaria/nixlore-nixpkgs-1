From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linuxKernel.packages.kvmfr: fix for looking glass B7
Date: Thu, 06 Mar 2025 04:21:55 +0000
Message-ID: <387491.patch.2dc4a43904bd@nixpkgs.nixlore.dev>
In-Reply-To: <387491@nixpkgs.nixlore.dev>
References: <387491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387491/commits/2dc4a43904bdbb5e19ad1d11381f8502fb5e323e
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kvmfr/default.nix | 18 ------------------
 1 file changed, 18 deletions(-)

diff --git a/pkgs/os-specific/linux/kvmfr/default.nix b/pkgs/os-specific/linux/kvmfr/default.nix
index 82b12a07beec..513e5d001e34 100644
--- a/pkgs/os-specific/linux/kvmfr/default.nix
+++ b/pkgs/os-specific/linux/kvmfr/default.nix
@@ -1,7 +1,6 @@
 {
   lib,
   stdenv,
-  fetchpatch,
   kernel,
   looking-glass-client,
 }:
@@ -18,23 +17,6 @@ stdenv.mkDerivation {
   ];
   nativeBuildInputs = kernel.moduleBuildDependencies;
 
-  patches = [
-    # fix build for linux-6_10
-    (fetchpatch {
-      url = "https://github.com/gnif/LookingGlass/commit/7305ce36af211220419eeab302ff28793d515df2.patch";
-      hash = "sha256-97nZsIH+jKCvSIPf1XPf3i8Wbr24almFZzMOhjhLOYk=";
-      stripLen = 1;
-    })
-
-    # security patch for potential buffer overflow
-    # https://github.com/gnif/LookingGlass/issues/1133
-    (fetchpatch {
-      url = "https://github.com/gnif/LookingGlass/commit/3ea37b86e38a87ee35eefb5d8fcc38b8dc8e2903.patch";
-      hash = "sha256-Kk1gN1uB86ZJA374zmzM9dwwfMZExJcix3hee7ifpp0=";
-      stripLen = 1;
-    })
-  ];
-
   makeFlags = [
     "KVER=${kernel.modDirVersion}"
     "KDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
