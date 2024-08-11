From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] glibc: build crt files with ibt ("BTI") on aarch64
Date: Sun, 11 Aug 2024 11:30:55 +0000
Message-ID: <333895.patch.d365350ce18c@nixpkgs.nixlore.dev>
In-Reply-To: <333895@nixpkgs.nixlore.dev>
References: <333895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333895/commits/d365350ce18c37ca2cf2a470fa697b5c8c2b68ec
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/glibc/common.nix    |  9 +++++++++
 pkgs/development/libraries/glibc/default.nix   |  6 ++++++
 .../glibc/dont-force-bti-aarch64.patch         | 18 ++++++++++++++++++
 3 files changed, 33 insertions(+)
 create mode 100644 pkgs/development/libraries/glibc/dont-force-bti-aarch64.patch

diff --git a/pkgs/development/libraries/glibc/common.nix b/pkgs/development/libraries/glibc/common.nix
index 382a1eea076d..f137956fc82f 100644
--- a/pkgs/development/libraries/glibc/common.nix
+++ b/pkgs/development/libraries/glibc/common.nix
@@ -102,6 +102,15 @@ stdenv.mkDerivation ({
          & https://github.com/NixOS/nixpkgs/pull/188492#issuecomment-1233802991
       */
       ./reenable_DT_HASH.patch
+
+      /* Attempting to force all linker output to be marked BTI
+         causes failures, and for now we're mostly concerned with
+         getting crt1.o et al built with BTI, which isn't something
+         that needs forcing
+
+         Related thread for debian: https://lists.debian.org/debian-glibc/2023/12/msg00022.html
+      */
+      ./dont-force-bti-aarch64.patch
     ]
     /* NVCC does not support ARM intrinsics. Since <math.h> is pulled in by almost
        every HPC piece of software, without this patch CUDA compilation on ARM
diff --git a/pkgs/development/libraries/glibc/default.nix b/pkgs/development/libraries/glibc/default.nix
index 532dfd58900f..83761cd727c1 100644
--- a/pkgs/development/libraries/glibc/default.nix
+++ b/pkgs/development/libraries/glibc/default.nix
@@ -49,6 +49,12 @@ in
     # invocation does not work.
     hardeningDisable = [ "fortify" "pie" "stackprotector" ];
 
+    # Without at least the crt files built with ibt ("BTI" on aarch64), no
+    # executables built against glibc will be granted the BTI ELF note.
+    # glibc has built-in provisions to do the equivalent for intel's CET/IBT
+    # on x86_64.
+    hardeningEnable = lib.optional stdenv.hostPlatform.isAarch64 "ibt";
+
     env = (previousAttrs.env or { }) // {
       NIX_CFLAGS_COMPILE = (previousAttrs.env.NIX_CFLAGS_COMPILE or "") + lib.concatStringsSep " "
         (builtins.concatLists [
diff --git a/pkgs/development/libraries/glibc/dont-force-bti-aarch64.patch b/pkgs/development/libraries/glibc/dont-force-bti-aarch64.patch
new file mode 100644
index 000000000000..55935a47938e
--- /dev/null
+++ b/pkgs/development/libraries/glibc/dont-force-bti-aarch64.patch
@@ -0,0 +1,18 @@
+diff --git a/sysdeps/aarch64/Makefile b/sysdeps/aarch64/Makefile
+index 141d7d9cc2..37e70d1c89 100644
+--- a/sysdeps/aarch64/Makefile
++++ b/sysdeps/aarch64/Makefile
+@@ -1,13 +1,5 @@
+ long-double-fcts = yes
+ 
+-ifeq (yes,$(aarch64-bti))
+-# Mark linker output BTI compatible, it warns on non-BTI inputs.
+-sysdep-LDFLAGS += -Wl,-z,force-bti
+-# Make warnings fatal outside the test system.
+-LDFLAGS-lib.so += -Wl,--fatal-warnings
+-LDFLAGS-rtld += -Wl,-z,force-bti,--fatal-warnings
+-endif
+-
+ ifeq ($(subdir),elf)
+ sysdep-dl-routines += dl-bti
+ 
