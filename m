From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zfs_2_2: fix latestCompatibleLinuxPackages
Date: Wed, 14 Aug 2024 15:10:07 +0000
Message-ID: <334642.patch.f8a1ba0e7db0@nixpkgs.nixlore.dev>
In-Reply-To: <334642@nixpkgs.nixlore.dev>
References: <334642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334642/commits/f8a1ba0e7db0dee3eec1258f31b25d004e461204
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Broken in ba0d495264c67cdb306a3aa7200e8ed7ebb548ae, which removed Linux
6.8 and 6.9, so now 6.6 is the latest compatible.
---
 pkgs/os-specific/linux/zfs/2_2.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/zfs/2_2.nix b/pkgs/os-specific/linux/zfs/2_2.nix
index b6d99bbcc006..9e3fde0780f0 100644
--- a/pkgs/os-specific/linux/zfs/2_2.nix
+++ b/pkgs/os-specific/linux/zfs/2_2.nix
@@ -17,7 +17,7 @@ callPackage ./generic.nix args {
   # check the release notes for compatible kernels
   kernelCompatible = kernel.kernelOlder "6.10";
 
-  latestCompatibleLinuxPackages = linuxKernel.packages.linux_6_9;
+  latestCompatibleLinuxPackages = linuxKernel.packages.linux_6_6;
 
   # this package should point to the latest release.
   version = "2.2.5";
