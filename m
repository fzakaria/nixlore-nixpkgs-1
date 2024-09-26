From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixosTests.zfs: remove latestCompatibleLinuxPackages usage
Date: Thu, 26 Sep 2024 13:08:45 +0000
Message-ID: <344649.patch.9c0a988e11f9@nixpkgs.nixlore.dev>
In-Reply-To: <344649@nixpkgs.nixlore.dev>
References: <344649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344649/commits/9c0a988e11f9ca69a4b54f1b6f74bad89167966d
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/zfs.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/zfs.nix b/nixos/tests/zfs.nix
index 877749a8048b..13db2c8e06be 100644
--- a/nixos/tests/zfs.nix
+++ b/nixos/tests/zfs.nix
@@ -204,12 +204,12 @@ in {
 
   unstable = makeZfsTest rec {
     zfsPackage = pkgs.zfs_unstable;
-    kernelPackages = zfsPackage.latestCompatibleLinuxPackages;
+    kernelPackages = pkgs.linuxPackages;
   };
 
   unstableWithSystemdStage1 = makeZfsTest rec {
     zfsPackage = pkgs.zfs_unstable;
-    kernelPackages = zfsPackage.latestCompatibleLinuxPackages;
+    kernelPackages = pkgs.linuxPackages;
     enableSystemdStage1 = true;
   };
 
