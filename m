From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages_ham: init
Date: Wed, 12 Mar 2025 17:35:55 +0000
Message-ID: <389291.patch.b987b0ba896b@nixpkgs.nixlore.dev>
In-Reply-To: <389291@nixpkgs.nixlore.dev>
References: <389291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389291/commits/b987b0ba896bf16c288365432e7549d8954d435a
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix  |  4 ++++
 pkgs/top-level/linux-kernels.nix | 18 ++++++++++++++++++
 2 files changed, 22 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 45b7ef669d9d..dda4d5d598b8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12036,6 +12036,10 @@ with pkgs;
   linux-rt = linuxPackages-rt.kernel;
   linux-rt_latest = linuxPackages-rt_latest.kernel;
 
+  # Amateur Radio kernel
+  linuxPackages_ham = linuxKernel.packages.linux_ham;
+  linux_ham = linuxPackages_ham.kernel;
+
   # hardened kernels
   linuxPackages_hardened = linuxKernel.packages.linux_hardened;
   linux_hardened = linuxPackages_hardened.kernel;
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index db1c98f732eb..f1bcc9d8cb5d 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -157,6 +157,22 @@ in {
       ];
     };
 
+    linux_ham = callPackage ../os-specific/linux/kernel/mainline.nix {
+      branch = "6.13";
+      kernelPatches = [
+        kernelPatches.bridge_stp_helper
+        kernelPatches.request_key_helper
+        {
+          name = "ax25-ham";
+          patch = null;
+          extraStructuredConfig = {
+            HAMRADIO = lib.kernel.yes;
+            AX25 = lib.kernel.module;
+          };
+        }
+      ];
+    };
+
     linux_rt_6_1 = callPackage ../os-specific/linux/kernel/linux-rt-6.1.nix {
       kernelPatches = [
         kernelPatches.bridge_stp_helper
@@ -716,6 +732,8 @@ in {
 
     linux_libre = recurseIntoAttrs (packagesFor kernels.linux_libre);
 
+    linux_ham = recurseIntoAttrs (packagesFor kernels.linux_ham);
+
     linux_latest_libre = recurseIntoAttrs (packagesFor kernels.linux_latest_libre);
     __recurseIntoDerivationForReleaseJobs = true;
   } // lib.optionalAttrs config.allowAliases {
