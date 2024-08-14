From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] zfsUnstable: latest compatible kernel is 6.6
Date: Wed, 14 Aug 2024 14:32:37 +0000
Message-ID: <334640.patch.be0ec1a45fe1@nixpkgs.nixlore.dev>
In-Reply-To: <334640@nixpkgs.nixlore.dev>
References: <334640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334640/commits/be0ec1a45fe1a6f6534c451b935724ab48405f26
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Originally a cherry-pick from dc305dc655a051083fe68bcb7696dfd59f011545,
but we don't have the necessary patches for 6.10+ support on 24.05, so
downgrading latest compatible kernel to 6.6.
---
 pkgs/os-specific/linux/zfs/unstable.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/zfs/unstable.nix b/pkgs/os-specific/linux/zfs/unstable.nix
index 1d8ced4dd5d7..eb1591e04632 100644
--- a/pkgs/os-specific/linux/zfs/unstable.nix
+++ b/pkgs/os-specific/linux/zfs/unstable.nix
@@ -16,7 +16,7 @@ callPackage ./generic.nix args {
   # check the release notes for compatible kernels
   kernelCompatible = kernel.kernelOlder "6.9";
 
-  latestCompatibleLinuxPackages = linuxKernel.packages.linux_6_8;
+  latestCompatibleLinuxPackages = linuxKernel.packages.linux_6_6;
 
   # this package should point to a version / git revision compatible with the latest kernel release
   # IMPORTANT: Always use a tagged release candidate or commits from the
