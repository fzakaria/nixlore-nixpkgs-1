From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] valgrind: Mark ppc64 w/ ELFv2 as unsupported
Date: Thu, 14 Mar 2024 14:58:55 +0000
Message-ID: <295906.patch.9c397c6f7b8a@nixpkgs.nixlore.dev>
In-Reply-To: <295906@nixpkgs.nixlore.dev>
References: <295906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295906/commits/9c397c6f7b8afcfd59cff06571fefcc02da3a7b0
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Tests are still failing due to ELFv1 hardcoding
- We can build for ppc64 ELFv2, but running the resulting valgrind binary on anything Nixpkgs produces results in
  - a SIGSEGV with glibc
    - many reports of uninitialised value usage inside glibc
    - the process terminating on a SIGSEGV with "Bad permissions for mapped region" inside glibc
    - valgrind itself crashing with a SIGSEGV in do_syscall_WRK
  - a slightly more graceful crash of valgrind with musl
    - similar reports of uninitialised value usage inside musl
    - valgrind exits upon encountering "the impossible":

MC_(get_otrack_shadow_offset)(ppc64)(off=44,sz=4)

Memcheck: mc_machine.c:403 (get_otrack_shadow_offset_wrk): the 'impossible' happened.

host stacktrace:
==4118==    at 0x58053514: show_sched_status_wrk (m_libcassert.c:406)
==4118==    by 0x580536E7: report_and_quit (m_libcassert.c:477)
==4118==    by 0x58053887: vgPlain_assert_fail (m_libcassert.c:543)
==4118==    by 0x5804285F: get_otrack_shadow_offset_wrk (mc_machine.c:403)
==4118==    by 0x5804285F: vgMemCheck_get_otrack_shadow_offset (mc_machine.c:97)
==4118==    by 0x58008BBB: mb_get_origin_for_guest_offset (mc_main.c:4618)
==4118==    by 0x58008BBB: mc_pre_reg_read (mc_main.c:4685)
==4118==    by 0x580E2BAB: vgSysWrap_generic_sys_read_before (syswrap-generic.c:4261)
==4118==    by 0x580D0E7B: vgPlain_client_syscall (syswrap-main.c:2240)
==4118==    by 0x580CAE37: handle_syscall (scheduler.c:1206)
==4118==    by 0x580CDFDB: vgPlain_scheduler (scheduler.c:1552)
==4118==    by 0x5812011B: thread_wrapper (syswrap-linux.c:102)
==4118==    by 0x5812011B: run_a_thread_NORETURN (syswrap-linux.c:155)

sched status:
  running_tid=1

Thread 1: status = VgTs_Runnable syscall 3 (lwpid 4118)
==4118==    at 0x407B2C0: ??? (in /nix/store/5837cqfasvlj1xzdwd4f47fgi3c6cszg-musl-powerpc64-unknown-linux-musl-1.2.3/lib/libc.so)
==4118==    by 0x4069FC7: __syscall_cp (in /nix/store/5837cqfasvlj1xzdwd4f47fgi3c6cszg-musl-powerpc64-unknown-linux-musl-1.2.3/lib/libc.so)
==4118==    by 0x407590F: read (in /nix/store/5837cqfasvlj1xzdwd4f47fgi3c6cszg-musl-powerpc64-unknown-linux-musl-1.2.3/lib/libc.so)
==4118==    by 0x40780CB: map_library (in /nix/store/5837cqfasvlj1xzdwd4f47fgi3c6cszg-musl-powerpc64-unknown-linux-musl-1.2.3/lib/libc.so)
==4118==    by 0x4078CFF: load_library (in /nix/store/5837cqfasvlj1xzdwd4f47fgi3c6cszg-musl-powerpc64-unknown-linux-musl-1.2.3/lib/libc.so)
==4118==    by 0x4079F93: __dls3 (in /nix/store/5837cqfasvlj1xzdwd4f47fgi3c6cszg-musl-powerpc64-unknown-linux-musl-1.2.3/lib/libc.so)
==4118==    by 0x407969B: __dls2b (in /nix/store/5837cqfasvlj1xzdwd4f47fgi3c6cszg-musl-powerpc64-unknown-linux-musl-1.2.3/lib/libc.so)
==4118==    by 0x40795A7: __dls2 (in /nix/store/5837cqfasvlj1xzdwd4f47fgi3c6cszg-musl-powerpc64-unknown-linux-musl-1.2.3/lib/libc.so)
==4118==    by 0x4076AF3: _dlstart_c (in /nix/store/5837cqfasvlj1xzdwd4f47fgi3c6cszg-musl-powerpc64-unknown-linux-musl-1.2.3/lib/libc.so)
==4118==    by 0x407B313: ??? (in /nix/store/5837cqfasvlj1xzdwd4f47fgi3c6cszg-musl-powerpc64-unknown-linux-musl-1.2.3/lib/libc.so)
---
 .../tools/analysis/valgrind/default.nix         | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/analysis/valgrind/default.nix b/pkgs/development/tools/analysis/valgrind/default.nix
index c8046b68cd96..82f064a2d451 100644
--- a/pkgs/development/tools/analysis/valgrind/default.nix
+++ b/pkgs/development/tools/analysis/valgrind/default.nix
@@ -17,8 +17,8 @@ stdenv.mkDerivation rec {
     # Fix build on ELFv2 powerpc64
     # https://bugs.kde.org/show_bug.cgi?id=398883
     (fetchurl {
-      url = "https://github.com/void-linux/void-packages/raw/3e16b4606235885463fc9ab45b4c120f1a51aa28/srcpkgs/valgrind/patches/elfv2-ppc64-be.patch";
-      sha256 = "NV/F+5aqFZz7+OF5oN5MUTpThv4H5PEY9sBgnnWohQY=";
+      url = "https://git.adelielinux.org/adelie/packages/-/raw/f9558def812134e8c40d4d71d5c1cb7f998a4c48/user/valgrind/0001-Ensure-ELFv2-is-supported-on-PPC64.patch";
+      hash = "sha256-ESjJWnjLXcu75y1TYpDK022CFc8lcdt4ISvxu8wXlxM=";
     })
     # Fix checks on Musl.
     # https://bugs.kde.org/show_bug.cgi?id=453929
@@ -87,7 +87,8 @@ stdenv.mkDerivation rec {
     lib.optional stdenv.hostPlatform.isx86_64 "--enable-only64bit"
     ++ lib.optional stdenv.hostPlatform.isDarwin "--with-xcodedir=${xnu}/include";
 
-  doCheck = true;
+  # PPC64 ELFv2 patch does not fix tests
+  doCheck = !(with stdenv.hostPlatform; isPower64 && isAbiElfv2);
 
   postInstall = ''
     for i in $out/libexec/valgrind/*.supp; do
@@ -131,7 +132,15 @@ stdenv.mkDerivation rec {
     platforms = with lib.platforms; lib.intersectLists
       (x86 ++ power ++ s390x ++ armv7 ++ aarch64 ++ mips)
       (darwin ++ freebsd ++ illumos ++ linux);
-    badPlatforms = [ lib.systems.inspect.platformPatterns.isStatic ];
+    badPlatforms = with lib.systems.inspect; [
+      platformPatterns.isStatic
+    ]
+    # We can build for PPC64 ELFv2, but analysing any PPC64 ELFv2 binary produced by Nixpkgs causes many issues: https://github.com/NixOS/nixpkgs/pull/295906
+    # Effectively unusable with Nixpkgs binaries
+    ++ (map
+      (variant: lib.recursiveUpdate (lib.recursiveUpdate patterns.isPower64 patterns.isBigEndian) variant)
+      patterns.isAbiElfv2
+    );
     broken = stdenv.isDarwin; # https://hydra.nixos.org/build/128521440/nixlog/2
   };
 }
