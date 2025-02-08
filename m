From: "RaySlash" <stevemathewjoy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tmff2: 0.82 -> 0.82-unstable-2025-02-03
Date: Sat, 08 Feb 2025 00:48:35 +0000
Message-ID: <380244.patch.778598698bd2@nixpkgs.nixlore.dev>
In-Reply-To: <380244@nixpkgs.nixlore.dev>
References: <380244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380244/commits/778598698bd2244898a09e40f16ce3ac7abae8ff
X-GitHub-Login: RaySlash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

343c01b → a9312ea
---
 pkgs/os-specific/linux/hid-tmff2/default.nix | 28 +++++++++++++-------
 1 file changed, 19 insertions(+), 9 deletions(-)

diff --git a/pkgs/os-specific/linux/hid-tmff2/default.nix b/pkgs/os-specific/linux/hid-tmff2/default.nix
index e74cde0a254b..53e5123bae08 100644
--- a/pkgs/os-specific/linux/hid-tmff2/default.nix
+++ b/pkgs/os-specific/linux/hid-tmff2/default.nix
@@ -1,36 +1,46 @@
-{ stdenv, lib, fetchFromGitHub, kernel, kernelModuleMakeFlags }:
-
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  kernel,
+  kernelModuleMakeFlags,
+  unstableGitUpdater,
+}:
 stdenv.mkDerivation {
   pname = "hid-tmff2";
   # https://github.com/Kimplul/hid-tmff2/blob/ca168637fbfb085ebc9ade0c47fa0653dac5d25b/dkms/dkms-install.sh#L12
-  version = "0.82";
+  version = "0.82-unstable-2025-02-03";
 
   src = fetchFromGitHub {
     owner = "Kimplul";
     repo = "hid-tmff2";
-    rev = "343c01bcddf5368ef5465c9848c37bbe6ffc950d";
-    hash = "sha256-ojul5Er6z+cd5dj6J/yAUaGtX6g2Z2eBNCsnOKmqHck=";
+    rev = "a9312ead5720922e1c06b541ea48b6db3f289d36";
+    hash = "sha256-38G0PrYmHg4OLpZvEes5Y2/sQSfUJBCIvqSQderjwAM=";
     # For hid-tminit. Source: https://github.com/scarburato/hid-tminit
     fetchSubmodules = true;
   };
 
   nativeBuildInputs = kernel.moduleBuildDependencies;
 
-  makeFlags = kernelModuleMakeFlags ++ [
-    "KDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
-  ];
+  makeFlags =
+    kernelModuleMakeFlags
+    ++ [
+      "KDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
+    ];
 
   installFlags = [
     "INSTALL_MOD_PATH=${placeholder "out"}"
   ];
 
+  passthru.updateScript = unstableGitUpdater {};
+
   postPatch = "sed -i '/depmod -A/d' Makefile";
 
   meta = with lib; {
     description = "Linux kernel module for Thrustmaster T300RS, T248 and TX(experimental)";
     homepage = "https://github.com/Kimplul/hid-tmff2";
     license = licenses.gpl2Plus;
-    maintainers = [ maintainers.rayslash ];
+    maintainers = [maintainers.rayslash];
     platforms = platforms.linux;
   };
 }
