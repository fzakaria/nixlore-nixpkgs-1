From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] elfutils: fix cross build for FreeBSD
Date: Sun, 08 Jun 2025 18:44:27 +0000
Message-ID: <415087.patch.a4df88c60588@nixpkgs.nixlore.dev>
In-Reply-To: <415087@nixpkgs.nixlore.dev>
References: <415087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415087/commits/a4df88c60588701a4d8a145be0458feb9022e5ed
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/el/elfutils/nonlinux-perf.patch | 53 ++++++++++++++++
 pkgs/by-name/el/elfutils/package.nix         | 65 ++++++++++++++++++--
 2 files changed, 114 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/by-name/el/elfutils/nonlinux-perf.patch

diff --git a/pkgs/by-name/el/elfutils/nonlinux-perf.patch b/pkgs/by-name/el/elfutils/nonlinux-perf.patch
new file mode 100644
index 000000000000..146197843cd1
--- /dev/null
+++ b/pkgs/by-name/el/elfutils/nonlinux-perf.patch
@@ -0,0 +1,53 @@
+diff --git a/libdwfl_stacktrace/dwflst_perf_frame.c b/libdwfl_stacktrace/dwflst_perf_frame.c
+index dc274e8e..9776bee8 100644
+--- a/libdwfl_stacktrace/dwflst_perf_frame.c
++++ b/libdwfl_stacktrace/dwflst_perf_frame.c
+@@ -120,6 +120,7 @@ sample_getthread (Dwfl *dwfl __attribute__ ((unused)), pid_t tid,
+   else \
+     memcpy ((result), (d), sizeof (uint32_t));
+ 
++#if defined(__linux__)
+ #define copy_word(result, d, abi) \
+   if ((abi) == PERF_SAMPLE_REGS_ABI_64)	\
+     { copy_word_64((result), (d)); } \
+@@ -127,6 +128,12 @@ sample_getthread (Dwfl *dwfl __attribute__ ((unused)), pid_t tid,
+     { copy_word_32((result), (d)); } \
+   else \
+     *(result) = 0;
++#else
++#define copy_word(result, d, abi) \
++  (void)d; \
++  (void)abi; \
++  *(result) = 0;
++#endif
+ 
+ static bool
+ elf_memory_read (Dwfl *dwfl, Dwarf_Addr addr, Dwarf_Word *result, void *arg)
+@@ -167,6 +174,7 @@ sample_memory_read (Dwfl *dwfl, Dwarf_Addr addr, Dwarf_Word *result, void *arg)
+   return true;
+ }
+ 
++#if defined(__linux__)
+ static bool
+ sample_set_initial_registers (Dwfl_Thread *thread, void *arg)
+ {
+@@ -180,6 +188,7 @@ sample_set_initial_registers (Dwfl_Thread *thread, void *arg)
+      sample_arg->perf_regs_mask, sample_arg->abi,
+      __libdwfl_set_initial_registers_thread, thread);
+ }
++#endif
+ 
+ static void
+ sample_detach (Dwfl *dwfl __attribute__ ((unused)), void *dwfl_arg)
+@@ -194,7 +203,11 @@ static const Dwfl_Thread_Callbacks sample_thread_callbacks =
+     sample_next_thread,
+     sample_getthread,
+     sample_memory_read,
++#if defined(__linux__)
+     sample_set_initial_registers,
++#else
++    NULL,
++#endif
+     sample_detach,
+     NULL, /* sample_thread_detach */
+   };
diff --git a/pkgs/by-name/el/elfutils/package.nix b/pkgs/by-name/el/elfutils/package.nix
index 84c713cf7cfa..dfd9ed7fbcc6 100644
--- a/pkgs/by-name/el/elfutils/package.nix
+++ b/pkgs/by-name/el/elfutils/package.nix
@@ -13,10 +13,12 @@
   bison,
   flex,
   gettext,
+  libintl,
   xz,
   setupDebugInfoDirs,
   argp-standalone,
-  enableDebuginfod ? lib.meta.availableOn stdenv.hostPlatform libarchive,
+  enableDebuginfod ?
+    lib.meta.availableOn stdenv.hostPlatform libarchive && !stdenv.hostPlatform.isFreeBSD,
   sqlite,
   curl,
   json_c,
@@ -38,6 +40,7 @@ stdenv.mkDerivation rec {
 
   patches =
     [
+      ./nonlinux-perf.patch
       ./debug-info-from-env.patch
       (fetchpatch {
         name = "fix-aarch64_fregs.patch";
@@ -63,7 +66,34 @@ stdenv.mkDerivation rec {
     ++ lib.optionals stdenv.hostPlatform.isMusl [ ./musl-error_h.patch ]
     # Prevent headers and binaries from colliding which results in an error.
     # https://sourceware.org/pipermail/elfutils-devel/2024q3/007281.html
-    ++ lib.optional (stdenv.targetPlatform.useLLVM or false) ./cxx-header-collision.patch;
+    ++ lib.optional (stdenv.targetPlatform.useLLVM or false) ./cxx-header-collision.patch
+    ++ lib.optionals stdenv.hostPlatform.isFreeBSD [
+      (fetchpatch {
+        url = "https://raw.githubusercontent.com/freebsd/freebsd-ports/ed3a65c936adead5ef586d5121aebed85585a75e/devel/elfutils/files/patch-configure.ac";
+        hash = "sha256-tUdqqcB5m/oIphHBc9ubia7rOoN78eQmwGrbM+3L8GA=";
+        extraPrefix = "";
+      })
+      (fetchpatch {
+        url = "https://raw.githubusercontent.com/freebsd/freebsd-ports/412c9ba424c45d482bb7ca2740933cebcca5bacf/devel/elfutils/files/patch-lib_eu-config.h";
+        hash = "sha256-yF37OBz/oBiH8okPts2GMGJaJbJ5X58AI7MsvO3SKuM=";
+        extraPrefix = "";
+      })
+      (fetchpatch {
+        url = "https://raw.githubusercontent.com/freebsd/freebsd-ports/adf6019c3c9053e617353dfb9f0843e4880ab4ae/devel/elfutils/files/patch-lib_stdio__ext.h";
+        hash = "sha256-I11AX6mRkiOsqSHHb1ObP6Ft0E925nyyUWlolas9q5I=";
+        extraPrefix = "";
+      })
+      (fetchpatch {
+        url = "https://raw.githubusercontent.com/freebsd/freebsd-ports/2c1e4c5f2dda0912ede3a03515b54a99eea90997/devel/elfutils/files/patch-libelf_elf.h";
+        hash = "sha256-UVj8dzMrS01YTyjl2xPOih/f6Kvs+QO4Fq+cwwln760=";
+        extraPrefix = "";
+      })
+      (fetchpatch {
+        url = "https://raw.githubusercontent.com/freebsd/freebsd-ports/2c1e4c5f2dda0912ede3a03515b54a99eea90997/devel/elfutils/files/patch-libelf_gelf.h";
+        hash = "sha256-dNbX9um1dHCc8v7R3dl0xD4NIkLlhPPk49RG4uC7OZg=";
+        extraPrefix = "";
+      })
+    ];
 
   postPatch =
     ''
@@ -74,6 +104,23 @@ stdenv.mkDerivation rec {
       #
       # > dwfl_thread_getframes: No DWARF information found
       sed -i s/run-backtrace-dwarf.sh//g tests/Makefile.in
+    ''
+    + lib.optionalString stdenv.hostPlatform.isFreeBSD (
+      # alloca is part of stdlib.h here
+      ''
+        sed -E -i -e "/alloca.h/d" lib/libeu.h
+      ''
+      # one of the ports patches targets an older version which interacts poorly with a #pragma poision directive
+      + ''
+        sed -E -i -e '/^#define.*basename.*eu_basename$/d' lib/eu-config.h
+      ''
+      # C compilers are strict
+      + ''
+        substituteInPlace lib/eu-config.h --replace-fail 'return (memchr(s, c, SSIZE_MAX))' 'return ((void*)memchr(s, c, SSIZE_MAX))'
+      ''
+    )
+    + lib.optionalString (!enableDebuginfod) ''
+      sed -E -i -e '/size_t BUFFER_SIZE/d' src/srcfiles.cxx
     '';
 
   outputs = [
@@ -93,7 +140,7 @@ stdenv.mkDerivation rec {
       gettext
       bzip2
     ]
-    ++ lib.optional enableDebuginfod pkg-config
+    ++ lib.optional (enableDebuginfod || stdenv.targetPlatform.useLLVM or false) pkg-config
     ++ lib.optional (stdenv.targetPlatform.useLLVM or false) autoreconfHook;
   buildInputs =
     [
@@ -113,10 +160,20 @@ stdenv.mkDerivation rec {
       json_c
       libmicrohttpd
       libarchive
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isFreeBSD [
+      argp-standalone
+      libintl
+      musl-obstack
     ];
 
   propagatedNativeBuildInputs = [ setupDebugInfoDirs ];
 
+  env = lib.optionalAttrs stdenv.hostPlatform.isFreeBSD {
+    NIX_CFLAGS_COMPILE = "-Wno-error=format-nonliteral -DFREEBSD_HAS_MEMPCPY -D_GL_CONFIG_H_INCLUDED";
+    NIX_LDFLAGS = "-lobstack";
+  };
+
   hardeningDisable = [ "strictflexarrays3" ];
 
   configureFlags =
@@ -164,7 +221,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     homepage = "https://sourceware.org/elfutils/";
     description = "Set of utilities to handle ELF objects";
-    platforms = platforms.linux;
+    platforms = platforms.linux ++ platforms.freebsd;
     # https://lists.fedorahosted.org/pipermail/elfutils-devel/2014-November/004223.html
     badPlatforms = [ lib.systems.inspect.platformPatterns.isStatic ];
     # licenses are GPL2 or LGPL3+ for libraries, GPL3+ for bins,
