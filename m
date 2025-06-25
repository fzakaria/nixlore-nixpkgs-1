From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] gcc: backport `_TIME_BITS` fix
Date: Wed, 25 Jun 2025 22:46:45 +0000
Message-ID: <420063.patch.e7e641604fdb@nixpkgs.nixlore.dev>
In-Reply-To: <420063@nixpkgs.nixlore.dev>
References: <420063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420063/commits/e7e641604fdb36971635f5570bd797892fb4ef17
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../backport-sanitizer-time-bits-fix.patch        | 15 +++++++++++++++
 .../development/compilers/gcc/patches/default.nix |  3 +++
 2 files changed, 18 insertions(+)
 create mode 100644 pkgs/development/compilers/gcc/patches/backport-sanitizer-time-bits-fix.patch

diff --git a/pkgs/development/compilers/gcc/patches/backport-sanitizer-time-bits-fix.patch b/pkgs/development/compilers/gcc/patches/backport-sanitizer-time-bits-fix.patch
new file mode 100644
index 000000000000..3568ff722c4e
--- /dev/null
+++ b/pkgs/development/compilers/gcc/patches/backport-sanitizer-time-bits-fix.patch
@@ -0,0 +1,15 @@
+diff --git a/libsanitizer/sanitizer_common/sanitizer_procmaps_solaris.cpp b/libsanitizer/sanitizer_common/sanitizer_procmaps_solaris.cpp
+index eeb49e2afe34d..80b8158f43db9 100644
+--- a/libsanitizer/sanitizer_common/sanitizer_procmaps_solaris.cpp
++++ b/libsanitizer/sanitizer_common/sanitizer_procmaps_solaris.cpp
+@@ -11,6 +11,10 @@
+ 
+ // Before Solaris 11.4, <procfs.h> doesn't work in a largefile environment.
+ #undef _FILE_OFFSET_BITS
++
++// Avoid conflict between `_TIME_BITS` defined vs. `_FILE_OFFSET_BITS`
++// undefined in some Linux configurations.
++#undef _TIME_BITS
+ #include "sanitizer_platform.h"
+ #if SANITIZER_SOLARIS
+ #  include <fcntl.h>
diff --git a/pkgs/development/compilers/gcc/patches/default.nix b/pkgs/development/compilers/gcc/patches/default.nix
index 0d6a9c66808d..712d1eb5ffd6 100644
--- a/pkgs/development/compilers/gcc/patches/default.nix
+++ b/pkgs/development/compilers/gcc/patches/default.nix
@@ -100,6 +100,9 @@ in
 ++ optional langD ./libphobos.patch
 ++ optional (!atLeast14) ./cfi_startproc-reorder-label-09-1.diff
 ++ optional (atLeast14 && !canApplyIainsDarwinPatches) ./cfi_startproc-reorder-label-14-1.diff
+# Excerpted from <https://gcc.gnu.org/git/?p=gcc.git;a=commitdiff;h=fa321004f3f6288d3ee2eefa6b02177131882dca>.
+# TODO: Remove the 32‐bit conditional.
+++ optional (!atLeast15 && stdenv.hostPlatform.is32bit) ./backport-sanitizer-time-bits-fix.patch
 
 ## 2. Patches relevant to gcc>=12 on specific platforms ####################################
 
