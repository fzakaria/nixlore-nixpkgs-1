From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] busybox-static: init
Date: Sat, 14 Sep 2024 09:26:11 +0000
Message-ID: <341780.patch.e1fe3dc1d39a@nixpkgs.nixlore.dev>
In-Reply-To: <341780@nixpkgs.nixlore.dev>
References: <341780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341780/commits/e1fe3dc1d39a56c77af85dd69544d9aba122883e
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main reason to use pkgsStatic inside pkgs seems to just be for
busybox.  Using pkgsStatic inside the package set is a layering
violation — the idea behind pkgsStatic was to give _users_ a way to
build _all_ packages statically — and bloats build closures with a
whole separate toolchain for no good reason.  Since there's a
legitimate need for a static busybox, let's just add a normal package
for it.

As part of this, I've changed busybox-sandbox-shell to just use the
normal Busybox package, since it already overrides the passed Busybox
to be static.
---
 pkgs/applications/networking/gns3/server.nix | 4 ++--
 pkgs/top-level/all-packages.nix              | 8 ++------
 2 files changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/networking/gns3/server.nix b/pkgs/applications/networking/gns3/server.nix
index c6ba5fe2b93e..9618fb6c3177 100644
--- a/pkgs/applications/networking/gns3/server.nix
+++ b/pkgs/applications/networking/gns3/server.nix
@@ -6,10 +6,10 @@
 { lib
 , python3Packages
 , fetchFromGitHub
-, pkgsStatic
 , stdenv
 , nixosTests
 , testers
+, busybox-static
 , util-linux
 , gns3-server
 }:
@@ -27,7 +27,7 @@ python3Packages.buildPythonApplication {
 
   # GNS3 2.3.26 requires a static BusyBox for the Docker integration
   prePatch = ''
-    cp ${pkgsStatic.busybox}/bin/busybox gns3server/compute/docker/resources/bin/busybox
+    cp ${busybox-static}/bin/busybox gns3server/compute/docker/resources/bin/busybox
   '';
 
   propagatedBuildInputs = with python3Packages; [
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 85fb98cb0f44..208b1c4d8a99 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26041,12 +26041,8 @@ with pkgs;
       overrideCC stdenv buildPackages.llvmPackages.clangNoLibcxx
     else stdenv;
   };
-  busybox-sandbox-shell = callPackage ../os-specific/linux/busybox/sandbox-shell.nix {
-    # musl roadmap has RISC-V support projected for 1.1.20
-    busybox = if !stdenv.hostPlatform.isRiscV && !stdenv.hostPlatform.isLoongArch64 && stdenv.hostPlatform.libc != "bionic"
-              then pkgsStatic.busybox
-              else busybox;
-  };
+  busybox-static = busybox.override { enableStatic = true; };
+  busybox-sandbox-shell = callPackage ../os-specific/linux/busybox/sandbox-shell.nix { };
 
   cachefilesd = callPackage ../os-specific/linux/cachefilesd { };
 
