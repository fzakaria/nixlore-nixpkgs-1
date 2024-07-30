From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linux-scx: init at 6.10
Date: Tue, 30 Jul 2024 05:10:35 +0000
Message-ID: <331014.patch.9bdd67bc2d91@nixpkgs.nixlore.dev>
In-Reply-To: <331014@nixpkgs.nixlore.dev>
References: <331014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331014/commits/9bdd67bc2d9150b1c8e06c969943042d6f9bb361
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/linux-scx.nix | 54 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  3 ++
 pkgs/top-level/linux-kernels.nix            |  7 +++
 3 files changed, 64 insertions(+)
 create mode 100644 pkgs/os-specific/linux/kernel/linux-scx.nix

diff --git a/pkgs/os-specific/linux/kernel/linux-scx.nix b/pkgs/os-specific/linux/kernel/linux-scx.nix
new file mode 100644
index 000000000000..3c9e55122055
--- /dev/null
+++ b/pkgs/os-specific/linux/kernel/linux-scx.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  fetchpatch,
+  kernel,
+  kernelPatches,
+  patchCommit ? "04fb9178158a7714aeb908c7a5310c4e0d6ea4b6",
+  patchHash ? "sha256-LFn33xrX00M1WA5+z3ftNZVDEOE7qHNvCHym6QoSrkk=",
+  argsOverride ? { },
+  ...
+}@args:
+# NOTE: scx package should be updated simultaneously to preserve compatibility
+(kernel.override (
+  args
+  // {
+
+    argsOverride = {
+      version = "${kernel.version}-scx";
+      modDirVersion = kernel.modDirVersion;
+
+      extraMeta = {
+        homepage = "https://github.com/sched-ext/scx";
+        description = "Linux kernel with sched ext patches";
+        maintainers = with lib.maintainers; [ johnrtitor ];
+      };
+    } // argsOverride;
+
+    structuredExtraConfig = with lib.kernel; {
+      BPF = option yes;
+      BPF_EVENTS = option yes;
+      BPF_JIT = option yes;
+      BPF_SYSCALL = option yes;
+      BPF_JIT_DEFAULT_ON = option yes;
+      BPF_JIT_ALWAYS_ON = lib.mkForce (option yes);
+      PAHOLE_HAS_SPLIT_BTF = option yes;
+      PAHOLE_HAS_BTF_TAG = option yes;
+      DEBUG_INFO_BTF = option yes;
+      FTRACE = option yes;
+      SCHED_CLASS_EXT = option yes;
+
+    };
+    kernelPatches = [
+      {
+        # This patch is a fork of the original scx patch, which is now maintained by CachyOS team
+        # original scx patches are often outdated and not maintained according to release schedule
+        # of Nixpkgs, can be found in https://github.com/sched-ext/scx-kernel-releases
+        name = "scx-${kernel.version}.patch";
+        patch = fetchpatch {
+          url = "https://raw.githubusercontent.com/CachyOS/kernel-patches/${patchCommit}/${lib.versions.majorMinor kernel.version}/sched/0001-sched-ext.patch";
+          hash = patchHash;
+        };
+      }
+    ] ++ kernelPatches;
+  }
+))
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b3bb6922779c..f3d0bb2f23ca 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26892,6 +26892,9 @@ with pkgs;
   linuxPackages_testing = linuxKernel.packages.linux_testing;
   linux_testing = linuxKernel.kernels.linux_testing;
 
+  linuxPackages_scx = linuxKernel.packages.linux_scx;
+  linux_scx = linuxKernel.kernels.linux_scx;
+
   # Realtime kernel
   linuxPackages-rt = linuxKernel.packageAliases.linux_rt_default;
   linuxPackages-rt_latest = linuxKernel.packageAliases.linux_rt_latest;
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index 2854d32ef167..8be5c1cf0927 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -216,6 +216,11 @@ in {
       ];
     };
 
+    linux_scx = callPackage ../os-specific/linux/kernel/linux-scx.nix {
+        kernel = linux_6_10;
+        kernelPatches = linux_6_10.kernelPatches;
+    };
+
     linux_testing = let
       testing = callPackage ../os-specific/linux/kernel/mainline.nix {
         # A special branch that tracks the kernel under the release process
@@ -664,6 +669,8 @@ in {
     # Intentionally lacks recurseIntoAttrs, as -rc kernels will quite likely break out-of-tree modules and cause failed Hydra builds.
     linux_testing = packagesFor kernels.linux_testing;
 
+    linux_scx = recurseIntoAttrs (packagesFor kernels.linux_scx);
+
     linux_hardened = recurseIntoAttrs (packagesFor kernels.linux_hardened);
 
     linux_4_19_hardened = recurseIntoAttrs (packagesFor kernels.linux_4_19_hardened);
