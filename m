From: "Michael Bishop" <cleverca22@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/20] enable usleep in uclibc
Date: Tue, 07 May 2024 17:20:22 +0000
Message-ID: <309896.patch.4162697418f1@nixpkgs.nixlore.dev>
In-Reply-To: <309896@nixpkgs.nixlore.dev>
References: <309896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309896/commits/4162697418f1456f7034c1616cdd0a6054422130
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uc/uclibc-ng/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/uc/uclibc-ng/package.nix b/pkgs/by-name/uc/uclibc-ng/package.nix
index 94effa9513a0..0d0c09593670 100644
--- a/pkgs/by-name/uc/uclibc-ng/package.nix
+++ b/pkgs/by-name/uc/uclibc-ng/package.nix
@@ -69,16 +69,17 @@ let
     ARCH_LITTLE_ENDIAN y
     UCLIBC_HAS_FPU n
   '' + lib.optionalString (stdenv.targetPlatform.config == "riscv32-unknown-linux-uclibc") ''
+    ARCH_HAS_NO_SHARED n
     ARCH_USE_MMU n
+    DOPIC y
+    HAS_NO_THREADS n
+    HAVE_LDSO y
     TARGET_riscv32 y
-    UCLIBC_USE_TIME64 y
     UCLIBC_HAS_LINUXTHREADS y
-    HAS_NO_THREADS n
     UCLIBC_HAS_THREADS y
     UCLIBC_HAS_UTMPX y
-    ARCH_HAS_NO_SHARED n
-    HAVE_LDSO y
-    DOPIC y
+    UCLIBC_SUSV3_LEGACY y
+    UCLIBC_USE_TIME64 y
   '';
   # UCLIBC_HAS_UTMPX is needed by busybox
 in
