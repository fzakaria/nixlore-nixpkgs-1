From: "Sam Connelly" <myclevorname@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux: add x32 subarchitecture for x86_64-linux
Date: Sat, 20 Jul 2024 23:15:42 +0000
Message-ID: <328767.patch.b62a08e3c1ce@nixpkgs.nixlore.dev>
In-Reply-To: <328767@nixpkgs.nixlore.dev>
References: <328767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328767/commits/b62a08e3c1ce8515258be5deba26ad8bfb7cde59
X-GitHub-Login: myclevorname
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The x32 subarchitecture is basically x86_64, but with ILP32. This option
doesn't force all programs to use the x32 ABI, but instead on a
per-program basis when the ELF header is set to use both x86_64 AND 32
bits. Debian's kernel already has built-in support for the x32 ABI, but
has to be manually enabled via editing the GRUB configuration, last time
I tried.

To be honest, I want this to be enabled because I made a set of
hand-golfed x86_64 programs, with a port to the x32 ABI to save more
bytes. I *do* have it set in my config, but it is annoying to recompile
the kernel every time a new kernel version releases, which takes an
hour or so.

This commit also adds the configuration parameter
`config.security.enableX32Abi`, set to false by default.

Fixes #1579, the third oldest issue currently open as of now.
---
 nixos/modules/security/misc.nix                 | 15 +++++++++++++++
 pkgs/os-specific/linux/kernel/common-config.nix |  3 +++
 2 files changed, 18 insertions(+)

diff --git a/nixos/modules/security/misc.nix b/nixos/modules/security/misc.nix
index 5e13b4caddd8..0fd017b6c0e8 100644
--- a/nixos/modules/security/misc.nix
+++ b/nixos/modules/security/misc.nix
@@ -98,6 +98,17 @@ with lib;
           enters the guest.  May incur significant performance cost.
       '';
     };
+
+    security.enableX32Abi = mkOption {
+      type = types.bool;
+      default = false;
+      description = ''
+        Whether to enable the x32 subarchitecture on x86_64 kernels.
+        Enabling the x32 subarchitecture means that programs built for
+        the x32 ABI will run, but at the cost of security as x32 may
+        introduce security risks if enabled.
+      '';
+    };
   };
 
   config = mkMerge [
@@ -136,5 +147,9 @@ with lib;
     (mkIf (config.security.virtualisation.flushL1DataCache != null) {
       boot.kernelParams = [ "kvm-intel.vmentry_l1d_flush=${config.security.virtualisation.flushL1DataCache}" ];
     })
+
+    (mkIf (!config.security.enableX32Abi) {
+      boot.kernelParams = [ "syscall.x32=n" ];
+    })
   ];
 }
diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index bbfb317d67ac..cbd70ffc1ae2 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -1304,6 +1304,9 @@ let
 
       # Enable Intel Turbo Boost Max 3.0
       INTEL_TURBO_MAX_3 = yes;
+
+      # Enable the x32 subarchitecture for compatible programs
+      X86_X32_ABI = yes;
     };
 
     accel = {
