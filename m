From: "Shelvacu" <git@shelvacu.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zfs: Make latestCompatibleLinuxPackages always point at a vanilla kernel
Date: Mon, 16 Sep 2024 00:59:14 +0000
Message-ID: <342176.patch.af2e61e0a172@nixpkgs.nixlore.dev>
In-Reply-To: <342176@nixpkgs.nixlore.dev>
References: <342176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342176/commits/af2e61e0a1726c2f5f1f3c4d2ff1c03ddbba8f9d
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As it was before, this would filter all available kernel packages and pick the one with the highest version that was supported by zfs. This included variants like linux_libre and linux_rt. When multiple kernels of the same version were available, the choice of which one was selected was ill-defined (determined by ordering of attrs I think).

The result was that while zfs support was lagging behind the latest LTS, this almost always pointed at a vanilla kernel, but since 636134b8ed2112412c1da441b4cc4d47a24e3bd3 it pointed at a linux_libre. This is effectively a breaking change, so should be avoided.
---
 nixos/doc/manual/configuration/linux-kernel.chapter.md | 2 +-
 pkgs/os-specific/linux/zfs/generic.nix                 | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/doc/manual/configuration/linux-kernel.chapter.md b/nixos/doc/manual/configuration/linux-kernel.chapter.md
index 3bc97446f452..98502ac55639 100644
--- a/nixos/doc/manual/configuration/linux-kernel.chapter.md
+++ b/nixos/doc/manual/configuration/linux-kernel.chapter.md
@@ -134,7 +134,7 @@ It's a common issue that the latest stable version of ZFS doesn't support the la
 available Linux kernel. It is recommended to use the latest available LTS that's compatible
 with ZFS. Usually this is the default kernel provided by nixpkgs (i.e. `pkgs.linuxPackages`).
 
-Alternatively, it's possible to pin the system to the latest available kernel
+Alternatively, it's possible to pin the system to the latest available vanilla kernel
 version _that is supported by ZFS_ like this:
 
 ```nix
diff --git a/pkgs/os-specific/linux/zfs/generic.nix b/pkgs/os-specific/linux/zfs/generic.nix
index 263fcc448097..dc87f7c28ef4 100644
--- a/pkgs/os-specific/linux/zfs/generic.nix
+++ b/pkgs/os-specific/linux/zfs/generic.nix
@@ -201,7 +201,7 @@ let
 
     passthru = {
       inherit enableMail kernelModuleAttribute;
-      latestCompatibleLinuxPackages = lib.pipe linuxKernel.packages [
+      latestCompatibleLinuxPackages = lib.pipe linuxKernel.vanillaPackages [
         builtins.attrValues
         (builtins.filter (kPkgs: (builtins.tryEval kPkgs).success && kPkgs ? kernel && kPkgs.kernel.pname == "linux" && kernelCompatible kPkgs.kernel))
         (builtins.sort (a: b: (lib.versionOlder a.kernel.version b.kernel.version)))
