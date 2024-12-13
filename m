From: "AcmeLabRat" <AcmeLabRat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Set kvm.enable_virt_at_load to false by default
Date: Fri, 13 Dec 2024 10:19:03 +0000
Message-ID: <364860.patch.682e42d0fe97@nixpkgs.nixlore.dev>
In-Reply-To: <364860@nixpkgs.nixlore.dev>
References: <364860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364860/commits/682e42d0fe97f866459b27506001befa91697cd0
X-GitHub-Login: acmelabrat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes all virtualization solutions that are impacted by the new parameter+default
Can still be enabled manually
---
 .../linux/kernel/dont_start_kvm_at_boot.patch       | 13 +++++++++++++
 pkgs/os-specific/linux/kernel/patches.nix           |  5 +++++
 pkgs/top-level/linux-kernels.nix                    |  1 +
 3 files changed, 19 insertions(+)
 create mode 100644 pkgs/os-specific/linux/kernel/dont_start_kvm_at_boot.patch

diff --git a/pkgs/os-specific/linux/kernel/dont_start_kvm_at_boot.patch b/pkgs/os-specific/linux/kernel/dont_start_kvm_at_boot.patch
new file mode 100644
index 000000000000..ca3571bb4ece
--- /dev/null
+++ b/pkgs/os-specific/linux/kernel/dont_start_kvm_at_boot.patch
@@ -0,0 +1,13 @@
+diff --git a/virt/kvm/kvm_main.c b/virt/kvm/kvm_main.c
+index de2c11dae231..00ea4b86ad24 100644
+--- a/virt/kvm/kvm_main.c
++++ b/virt/kvm/kvm_main.c
+@@ -5428,7 +5428,7 @@ static struct miscdevice kvm_dev = {
+ };
+ 
+ #ifdef CONFIG_KVM_GENERIC_HARDWARE_ENABLING
+-static bool enable_virt_at_load = true;
++static bool enable_virt_at_load = false;
+ module_param(enable_virt_at_load, bool, 0444);
+ 
+ __visible bool kvm_rebooting;
diff --git a/pkgs/os-specific/linux/kernel/patches.nix b/pkgs/os-specific/linux/kernel/patches.nix
index ddda525e70b0..dde8b5ea8cf9 100644
--- a/pkgs/os-specific/linux/kernel/patches.nix
+++ b/pkgs/os-specific/linux/kernel/patches.nix
@@ -23,6 +23,11 @@
     patch = ./bridge-stp-helper.patch;
   };
 
+  dont_start_kvm_at_boot = {
+    name = "dont_start_kvm_at_boot";
+    patch = ./dont_start_kvm_at_boot.patch;
+  };
+
   # Reverts the buggy commit causing https://bugzilla.kernel.org/show_bug.cgi?id=217802
   dell_xps_regression = {
     name = "dell_xps_regression";
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index dede77df2bef..96dd6320b9e5 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -194,6 +194,7 @@ in {
       kernelPatches = [
         kernelPatches.bridge_stp_helper
         kernelPatches.request_key_helper
+        kernelPatches.dont_start_kvm_at_boot
       ];
     };
 
