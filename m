From: "Michael Bishop" <cleverca22@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/20] test out dmitry's patch
Date: Tue, 07 May 2024 17:20:16 +0000
Message-ID: <309896.patch.5b37e122bfdc@nixpkgs.nixlore.dev>
In-Reply-To: <309896@nixpkgs.nixlore.dev>
References: <309896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309896/commits/5b37e122bfdca3ee7c53d85d204cf4b5e5b762a1
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...USE_TIME_BITS64-when-it-is-necessary.patch | 30 +++++++++++++++++++
 pkgs/by-name/uc/uclibc-ng/package.nix         |  4 +--
 2 files changed, 32 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/uc/uclibc-ng/0001-Define-__USE_TIME_BITS64-when-it-is-necessary.patch

diff --git a/pkgs/by-name/uc/uclibc-ng/0001-Define-__USE_TIME_BITS64-when-it-is-necessary.patch b/pkgs/by-name/uc/uclibc-ng/0001-Define-__USE_TIME_BITS64-when-it-is-necessary.patch
new file mode 100644
index 000000000000..4e04149b7740
--- /dev/null
+++ b/pkgs/by-name/uc/uclibc-ng/0001-Define-__USE_TIME_BITS64-when-it-is-necessary.patch
@@ -0,0 +1,30 @@
+From fba2f3c9786264eb24d3dd72c3dafffdf3450404 Mon Sep 17 00:00:00 2001
+From: Dmitry Chestnykh <dm.chestnykh@gmail.com>
+Date: Tue, 30 Apr 2024 10:46:36 +0300
+Subject: [PATCH] Define __USE_TIME_BITS64 when it is necessary.
+
+Glibc and musl both defines this macro.
+Glibc defines it for 64-bit time_t on 32-bit arch
+and for 64-bit architectures.
+
+Signed-off-by: Dmitry Chestnykh <dm.chestnykh@gmail.com>
+---
+ include/features.h | 4 ++++
+ 1 file changed, 4 insertions(+)
+
+diff --git a/include/features.h b/include/features.h
+index 11b34205f..4322df7c1 100644
+--- a/include/features.h
++++ b/include/features.h
+@@ -437,4 +437,8 @@
+ # include <libc-internal.h>
+ #endif
+ 
++#if defined(__UCLIBC_USE_TIME64__) || __TARGET_ARCH_BITS__ == 64
++#define __USE_TIME_BITS64 1
++#endif
++
+ #endif	/* features.h  */
+-- 
+2.44.0
+
diff --git a/pkgs/by-name/uc/uclibc-ng/package.nix b/pkgs/by-name/uc/uclibc-ng/package.nix
index e897cf768fb5..b6e61e9dfd73 100644
--- a/pkgs/by-name/uc/uclibc-ng/package.nix
+++ b/pkgs/by-name/uc/uclibc-ng/package.nix
@@ -100,6 +100,7 @@ stdenv.mkDerivation (finalAttrs: {
   patches = [
     ./RV32_TIME64_3.patch
     ./riscv32.patch
+    ./0001-Define-__USE_TIME_BITS64-when-it-is-necessary.patch
   ];
 
   # 'ftw' needed to build acl, a coreutils dependency
@@ -115,7 +116,6 @@ stdenv.mkDerivation (finalAttrs: {
     ${stdenv.hostPlatform.uclibc.extraConfig or ""}
     EOF
     ( set +o pipefail; yes "" | make oldconfig )
-    grep --color SHARED .config
   '';
 
   hardeningDisable = [ "stackprotector" ];
@@ -148,8 +148,8 @@ stdenv.mkDerivation (finalAttrs: {
 
     mkdir -p $dev/lib/
     cp .config $dev/
-    ls -ltrh lib/
     cp -va lib/ld-uClibc* $out/lib/
+    ls -ltrh lib/
 
     #mv $out/lib/*.{o,a} $dev/lib/
 
