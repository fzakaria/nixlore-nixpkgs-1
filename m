From: "Markus Theil" <theil.markus@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] WIP: treefmt
Date: Thu, 24 Apr 2025 16:44:14 +0000
Message-ID: <401493.patch.ae477bc8920f@nixpkgs.nixlore.dev>
In-Reply-To: <401493@nixpkgs.nixlore.dev>
References: <401493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401493/commits/ae477bc8920f8055aae4b27aba67f19835b79278
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Markus Theil <theil.markus@gmail.com>
---
 nixos/modules/system/boot/kernel.nix   | 12 +++++++-----
 pkgs/os-specific/linux/kmod/signer.nix | 10 ++++++++--
 pkgs/top-level/all-packages.nix        | 10 +++++++---
 3 files changed, 22 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/system/boot/kernel.nix b/nixos/modules/system/boot/kernel.nix
index 3290e0b32f21..c7e5762f9e8d 100644
--- a/nixos/modules/system/boot/kernel.nix
+++ b/nixos/modules/system/boot/kernel.nix
@@ -332,18 +332,20 @@ in
       apply =
         let
           kernel-name = config.boot.kernelPackages.kernel.name or "kernel";
-          modulesUnsigned = modules: (pkgs.aggregateModules modules).override { name = kernel-name + "-modules"; };
+          modulesUnsigned =
+            modules: (pkgs.aggregateModules modules).override { name = kernel-name + "-modules"; };
         in
         if config.boot.kernelModuleSigning.enable then
-          modules: (pkgs.signModules {
+          modules:
+          (pkgs.signModules {
             modules = modulesUnsigned modules;
             pubKeyPath = config.boot.kernelModuleSigning.publicKeyPath;
             privKeyPathOrUri = config.boot.kernelModuleSigning.privateKeyPathOrUri;
             hashAlgorithm = config.boot.kernelModuleSigning.hashAlgorithm;
-          }).override { name = kernel-name + "-modules-signed"; }
+          }).override
+            { name = kernel-name + "-modules-signed"; }
         else
-          modulesUnsigned
-      ;
+          modulesUnsigned;
     };
 
     system.requiredKernelConfig = mkOption {
diff --git a/pkgs/os-specific/linux/kmod/signer.nix b/pkgs/os-specific/linux/kmod/signer.nix
index f0420399c186..074f694935f2 100644
--- a/pkgs/os-specific/linux/kmod/signer.nix
+++ b/pkgs/os-specific/linux/kmod/signer.nix
@@ -19,7 +19,13 @@ stdenv.mkDerivation rec {
 
   dontUnpack = true;
 
-  nativeBuildInputs = [ python3 gzip xz zstd module-signing ];
+  nativeBuildInputs = [
+    python3
+    gzip
+    xz
+    zstd
+    module-signing
+  ];
 
   # this is based on aggregator, but has to make changes and therefore copies
   # instead of symlinks
@@ -66,4 +72,4 @@ stdenv.mkDerivation rec {
     cp -Lr * $out/
     popd > /dev/null
   '';
-}
\ No newline at end of file
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ddba8c7ce426..f145ca2beeb1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11171,9 +11171,13 @@ with pkgs;
     callPackage ../os-specific/linux/kmod/signer.nix {
       inherit (buildPackages) kmod;
       inherit (buildPackages.linuxPackages) module-signing;
-      inherit (args) modules pubKeyPath privKeyPathOrUri hashAlgorithm;
-    }
-  ;
+      inherit (args)
+        modules
+        pubKeyPath
+        privKeyPathOrUri
+        hashAlgorithm
+        ;
+    };
 
   nushell = callPackage ../shells/nushell { };
 
