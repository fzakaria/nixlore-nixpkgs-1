From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zfs_2_1: cleanup unused `stdenv'`
Date: Sat, 20 Apr 2024 17:23:26 +0000
Message-ID: <305588.patch.2323d0d2c390@nixpkgs.nixlore.dev>
In-Reply-To: <305588@nixpkgs.nixlore.dev>
References: <305588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305588/commits/2323d0d2c390e397778a5f169b5ca93b992b33b1
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Raito Bezarius <masterancpp@gmail.com>
---
 pkgs/os-specific/linux/zfs/2_1.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/os-specific/linux/zfs/2_1.nix b/pkgs/os-specific/linux/zfs/2_1.nix
index 97173a5154a5..a0adf1fc854c 100644
--- a/pkgs/os-specific/linux/zfs/2_1.nix
+++ b/pkgs/os-specific/linux/zfs/2_1.nix
@@ -1,15 +1,11 @@
 { callPackage
 , kernel ? null
-, stdenv
 , linuxKernel
 , lib
 , nixosTests
 , ...
 } @ args:
 
-let
-  stdenv' = if kernel == null then stdenv else kernel.stdenv;
-in
 callPackage ./generic.nix args {
   # You have to ensure that in `pkgs/top-level/linux-kernels.nix`
   # this attribute is the correct one for this package.
