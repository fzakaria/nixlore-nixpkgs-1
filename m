From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildLinux: add defconfigFile argument
Date: Sat, 08 Feb 2025 06:38:27 +0000
Message-ID: <380281.patch.45202b084ee8@nixpkgs.nixlore.dev>
In-Reply-To: <380281@nixpkgs.nixlore.dev>
References: <380281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380281/commits/45202b084ee88c466387888f60f24157702a0f05
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/generic.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
index fe6b1b8f0f98..057801bb415f 100644
--- a/pkgs/os-specific/linux/kernel/generic.nix
+++ b/pkgs/os-specific/linux/kernel/generic.nix
@@ -28,6 +28,9 @@ lib.makeOverridable ({ # The kernel source tarball.
 , # Allows overriding the default defconfig
   defconfig ? null
 
+, # Allows overriding the default defconfig file
+  defconfigFile ? null
+
 , # Legacy overrides to the intermediate kernel config, as string
   extraConfig ? ""
 
@@ -164,6 +167,9 @@ let
       # Patch kconfig to print "###" after every question so that
       # generate-config.pl from the generic builder can answer them.
       sed -e '/fflush(stdout);/i\printf("###");' -i scripts/kconfig/conf.c
+    '' + lib.optionalString (defconfigFile != null) ''
+      # replace the default defconfig file
+      cp ${defconfigFile} arch/$kernelArch/configs/$kernelBaseConfig
     '';
 
     preUnpack = kernel.preUnpack or "";
