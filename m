From: "Markus Theil" <theil.markus@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] kernel: add optional module signing config patch
Date: Thu, 24 Apr 2025 16:44:12 +0000
Message-ID: <401493.patch.486f9672168a@nixpkgs.nixlore.dev>
In-Reply-To: <401493@nixpkgs.nixlore.dev>
References: <401493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401493/commits/486f9672168a3f128ec1280baf9fbb03f0342792
X-GitHub-Login: thillux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Markus Theil <theil.markus@gmail.com>
---
 nixos/modules/system/boot/kernel.nix            | 13 +++++++++++++
 pkgs/os-specific/linux/kernel/common-config.nix |  4 ++--
 2 files changed, 15 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/system/boot/kernel.nix b/nixos/modules/system/boot/kernel.nix
index 02be95f355ee..3290e0b32f21 100644
--- a/nixos/modules/system/boot/kernel.nix
+++ b/nixos/modules/system/boot/kernel.nix
@@ -545,6 +545,19 @@ in
         ]
         ++ (optional (randstructSeed != "") (isYes "GCC_PLUGIN_RANDSTRUCT"));
 
+      boot.kernelPatches = lib.lists.optionals (config.boot.kernelModuleSigning.enable) [
+        {
+          name = "nixos_module_signing";
+          patch = null;
+          extraStructuredConfig = with lib.kernel; {
+            MODULE_SIG = yes;
+            MODULE_SIG_ALL = no;
+            MODULE_SIG_FORCE = yes;
+            SYSTEM_TRUSTED_KEYS = freeform "${config.boot.kernelModuleSigning.publicKeyPath}";
+          };
+        }
+      ];
+
       # nixpkgs kernels are assumed to have all required features
       assertions =
         if config.boot.kernelPackages.kernel ? features then
diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index 0408659f19c6..29858ff34814 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -795,10 +795,10 @@ let
         RANDOM_TRUST_CPU = whenOlder "6.2" yes; # allow RDRAND to seed the RNG
         RANDOM_TRUST_BOOTLOADER = whenOlder "6.2" yes; # allow the bootloader to seed the RNG
 
-        MODULE_SIG = no; # r13y, generates a random key during build and bakes it in
+        MODULE_SIG = lib.mkDefault no; # r13y, generates a random key during build and bakes it in
         # Depends on MODULE_SIG and only really helps when you sign your modules
         # and enforce signatures which we don't do by default.
-        SECURITY_LOCKDOWN_LSM = no;
+        SECURITY_LOCKDOWN_LSM = lib.mkDefault no;
 
         # provides a register of persistent per-UID keyrings, useful for encrypting storage pools in stratis
         PERSISTENT_KEYRINGS = yes;
