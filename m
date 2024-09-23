From: "oluceps" <i@oluceps.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shufflecake: 0.4.4 -> 0.5.1
Date: Mon, 23 Sep 2024 07:42:20 +0000
Message-ID: <343906.patch.bf94a919945f@nixpkgs.nixlore.dev>
In-Reply-To: <343906@nixpkgs.nixlore.dev>
References: <343906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343906/commits/bf94a919945f0ecb489135ca47a7203416cbfb0a
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../os-specific/linux/shufflecake/default.nix | 26 ++++++++++++++-----
 1 file changed, 19 insertions(+), 7 deletions(-)

diff --git a/pkgs/os-specific/linux/shufflecake/default.nix b/pkgs/os-specific/linux/shufflecake/default.nix
index 01c634cc4bfd..372c237e651b 100644
--- a/pkgs/os-specific/linux/shufflecake/default.nix
+++ b/pkgs/os-specific/linux/shufflecake/default.nix
@@ -1,22 +1,35 @@
-{ lib, kernel, stdenv, fetchFromGitea, libgcrypt, lvm2 }:
+{
+  lib,
+  kernel,
+  stdenv,
+  fetchFromGitea,
+  libgcrypt,
+  lvm2,
+}:
 stdenv.mkDerivation (finalAttrs: {
   name = "shufflecake";
-  version = "0.4.4";
+  version = "0.5.1";
   src = fetchFromGitea {
     domain = "codeberg.org";
     owner = "shufflecake";
     repo = "shufflecake-c";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-zvGHM5kajJlROI8vg1yZQ5NvJvuGLV2iKvumdW8aglA=";
+    hash = "sha256-ULRx+WEz7uQ1C0JDaXORo6lmiwBAwD20j/XP92YE/K0=";
   };
 
   nativeBuildInputs = kernel.moduleBuildDependencies;
-  buildInputs = [ libgcrypt lvm2 ];
+  buildInputs = [
+    libgcrypt
+    lvm2
+  ];
   makeFlags = kernel.makeFlags ++ [
     "KERNEL_DIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
   ];
 
-  outputs = [ "out" "bin" ];
+  outputs = [
+    "out"
+    "bin"
+  ];
 
   installPhase = ''
     install -Dm444 dm-sflc.ko $out/lib/modules/${kernel.modDirVersion}/drivers/md/dm-sflc.ko
@@ -30,7 +43,6 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with maintainers; [ oluceps ];
     outputsToInstall = [ "bin" ];
     platforms = platforms.linux;
-    broken = kernel.kernelOlder "6.1";
+    broken = kernel.kernelOlder "6.1" || kernel.meta.name == "linux-lqx-6.12.1";
   };
 })
-
