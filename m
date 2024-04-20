From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zfs_2_1: mark compatibility with Linux 6.8
Date: Sat, 20 Apr 2024 17:23:27 +0000
Message-ID: <305588.patch.2baff2dc6205@nixpkgs.nixlore.dev>
In-Reply-To: <305588@nixpkgs.nixlore.dev>
References: <305588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305588/commits/2baff2dc6205a52a8c6be5d9522f947696665a0e
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checklist:

[x] I ran ZTS.
[x] I ran it in production.

Signed-off-by: Raito Bezarius <masterancpp@gmail.com>
---
 pkgs/os-specific/linux/zfs/2_1.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/zfs/2_1.nix b/pkgs/os-specific/linux/zfs/2_1.nix
index a0adf1fc854c..907f90793d1a 100644
--- a/pkgs/os-specific/linux/zfs/2_1.nix
+++ b/pkgs/os-specific/linux/zfs/2_1.nix
@@ -11,9 +11,9 @@ callPackage ./generic.nix args {
   # this attribute is the correct one for this package.
   kernelModuleAttribute = "zfs_2_1";
   # check the release notes for compatible kernels
-  kernelCompatible = kernel.kernelOlder "6.8";
+  kernelCompatible = kernel.kernelOlder "6.9";
 
-  latestCompatibleLinuxPackages = linuxKernel.packages.linux_6_6;
+  latestCompatibleLinuxPackages = linuxKernel.packages.linux_6_8;
 
   # This is a fixed version to the 2.1.x series, move only
   # if the 2.1.x series moves.
