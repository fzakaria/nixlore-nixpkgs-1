From: "Michael Bishop" <cleverca22@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/20] more fixes
Date: Tue, 07 May 2024 17:20:10 +0000
Message-ID: <309896.patch.78e31e61f6d9@nixpkgs.nixlore.dev>
In-Reply-To: <309896@nixpkgs.nixlore.dev>
References: <309896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309896/commits/78e31e61f6d9be807f6b7c3d416c2c856bdcaef9
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uc/uclibc-ng/package.nix      | 14 ++++++++++-
 pkgs/by-name/uc/uclibc-ng/riscv32.patch    | 27 ++++++++++++++++++++++
 pkgs/os-specific/linux/busybox/default.nix |  3 ++-
 3 files changed, 42 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/uc/uclibc-ng/riscv32.patch

diff --git a/pkgs/by-name/uc/uclibc-ng/package.nix b/pkgs/by-name/uc/uclibc-ng/package.nix
index 8d418c98ddce..b7573f511cdf 100644
--- a/pkgs/by-name/uc/uclibc-ng/package.nix
+++ b/pkgs/by-name/uc/uclibc-ng/package.nix
@@ -76,6 +76,12 @@ let
     HAS_NO_THREADS n
     UCLIBC_HAS_THREADS y
     UCLIBC_HAS_UTMPX y
+    HAVE_SHARED y
+    ARCH_HAS_NO_SHARED n
+    HAVE_LDSO y
+    STATIC_PIE y
+    DOPIC y
+    UCLIBC_FORMAT_ELF y
   '';
   # UCLIBC_HAS_UTMPX is needed by busybox
 in
@@ -91,6 +97,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches = [
     ./RV32_TIME64_3.patch
+    ./riscv32.patch
   ];
 
   # 'ftw' needed to build acl, a coreutils dependency
@@ -105,7 +112,7 @@ stdenv.mkDerivation (finalAttrs: {
     ${stdenv.hostPlatform.uclibc.extraConfig or ""}
     EOF
     ( set +o pipefail; yes "" | make oldconfig )
-    grep --color THREAD .config
+    grep --color SHARED .config
   '';
 
   hardeningDisable = [ "stackprotector" ];
@@ -136,6 +143,11 @@ stdenv.mkDerivation (finalAttrs: {
     # libpthread.so may not exist, so I do || true
     sed -i s@/lib/@$out/lib/@g $out/lib/libc.so $out/lib/libpthread.so || true
 
+    cp .config $out/
+    ls -ltrh lib/
+    cp -va lib/ld-uClibc* $out/lib/
+    ln -sv crt1.o $out/lib/Scrt1.o
+
     runHook postInstall
   '';
 
diff --git a/pkgs/by-name/uc/uclibc-ng/riscv32.patch b/pkgs/by-name/uc/uclibc-ng/riscv32.patch
new file mode 100644
index 000000000000..e3cac6f1e435
--- /dev/null
+++ b/pkgs/by-name/uc/uclibc-ng/riscv32.patch
@@ -0,0 +1,27 @@
+diff --git a/extra/Configs/Config.in b/extra/Configs/Config.in
+index 122a7eb71..b814449b4 100644
+--- a/extra/Configs/Config.in
++++ b/extra/Configs/Config.in
+@@ -336,7 +336,8 @@ config STATIC_PIE
+ 	depends on DOPIC && !UCLIBC_FORMAT_FDPIC_ELF && \
+ 		(TARGET_aarch64 || TARGET_arm || TARGET_i386 || \
+ 		 TARGET_m68k || TARGET_mips || TARGET_powerpc || \
+-		 TARGET_riscv64 || TARGET_x86_64 || TARGET_xtensa)
++		 TARGET_riscv32 || TARGET_riscv64 || TARGET_x86_64 \
++		|| TARGET_xtensa)
+ 
+ config ARCH_HAS_NO_SHARED
+ 	bool
+diff --git a/extra/Configs/Config.in.arch b/extra/Configs/Config.in.arch
+index 4bcf3ff3f..895663d1d 100644
+--- a/extra/Configs/Config.in.arch
++++ b/extra/Configs/Config.in.arch
+@@ -13,7 +13,7 @@ choice
+ config UCLIBC_FORMAT_ELF
+ 	bool "ELF (using ELF_FDPIC loader)"
+ 	depends on !ARCH_USE_MMU && (TARGET_arm || TARGET_m68k || \
+-				     TARGET_riscv64)
++				     TARGET_riscv32 || TARGET_riscv64)
+ 	select DOPIC
+ 	select STATIC_PIE
+ 	select ARCH_HAS_NO_SHARED
diff --git a/pkgs/os-specific/linux/busybox/default.nix b/pkgs/os-specific/linux/busybox/default.nix
index 1cee8b3d921a..72422189b01e 100644
--- a/pkgs/os-specific/linux/busybox/default.nix
+++ b/pkgs/os-specific/linux/busybox/default.nix
@@ -36,6 +36,7 @@ let
     CONFIG_ASH n
     CONFIG_NOMMU y
     CONFIG_HUSH y
+    CONFIG_PIE y
   '';
 
   # The debian version lags behind the upstream version and also contains
@@ -65,7 +66,7 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-uMwkyVdNgJ5yecO+NJeVxdXOtv3xnKcJ+AzeUOR94xQ=";
   };
 
-  hardeningDisable = [ "format" "pie" ]
+  hardeningDisable = [ "format" "pie" "stackprotector" ]
     ++ lib.optionals enableStatic [ "fortify" ];
 
   patches = [
