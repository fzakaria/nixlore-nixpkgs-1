From: "Adam Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] zfs: move maintainer adamcstephens to 2.2 only
Date: Fri, 06 Sep 2024 12:32:36 +0000
Message-ID: <340074.patch.6161f0ce0707@nixpkgs.nixlore.dev>
In-Reply-To: <340074@nixpkgs.nixlore.dev>
References: <340074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340074/commits/6161f0ce070789785dd46dd56de4acee72cb8c8f
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a65001e9994e9c54ecd4c3e54f01b39c27834e2c)
---
 pkgs/os-specific/linux/zfs/2_2.nix     | 3 +++
 pkgs/os-specific/linux/zfs/generic.nix | 2 +-
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/zfs/2_2.nix b/pkgs/os-specific/linux/zfs/2_2.nix
index 6504294a597f..5873a73bf9db 100644
--- a/pkgs/os-specific/linux/zfs/2_2.nix
+++ b/pkgs/os-specific/linux/zfs/2_2.nix
@@ -1,6 +1,7 @@
 { callPackage
 , kernel ? null
 , stdenv
+, lib
 , linuxKernel
 , nixosTests
 , ...
@@ -26,5 +27,7 @@ callPackage ./generic.nix args {
     nixosTests.zfs.series_2_2
   ];
 
+  maintainers = with lib.maintainers; [ adamcstephens amarshall ];
+
   hash = "sha256-SSp/1Tu1iGx5UDcG4j0k2fnYxK05cdE8gzfSn8DU5Z4=";
 }
diff --git a/pkgs/os-specific/linux/zfs/generic.nix b/pkgs/os-specific/linux/zfs/generic.nix
index c0ff834cb34a..a7264a3ded59 100644
--- a/pkgs/os-specific/linux/zfs/generic.nix
+++ b/pkgs/os-specific/linux/zfs/generic.nix
@@ -30,7 +30,7 @@ let
   , isUnstable ? false
   , latestCompatibleLinuxPackages
   , kernelCompatible ? null
-  , maintainers ? (with lib.maintainers; [ amarshall adamcstephens ])
+  , maintainers ? (with lib.maintainers; [ amarshall ])
   , tests
   }@innerArgs:
 
