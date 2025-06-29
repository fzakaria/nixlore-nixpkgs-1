From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fuse: fix build
Date: Sun, 29 Jun 2025 16:16:35 +0000
Message-ID: <421040.patch.243fac58b46c@nixpkgs.nixlore.dev>
In-Reply-To: <421040@nixpkgs.nixlore.dev>
References: <421040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421040/commits/243fac58b46cc83816bac89e707254c06d9e9c63
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

configure.ac uses the AM_ICONV macro, which is part of gettext.  The
patch makes autoreconf recognise the project as using gettext, which
has the added benefit of meaning we no longer need to run makeconf.sh,
and can rely on just the autoreconf from autoreconfHook.

Previously, we were actually doing autoreconf twice; once from the
hook and once from the script, which I doubt was intentional…
---
 pkgs/os-specific/linux/fuse/common.nix              |  6 +-----
 .../os-specific/linux/fuse/fuse2-gettext-0.25.patch | 13 +++++++++++++
 2 files changed, 14 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/os-specific/linux/fuse/fuse2-gettext-0.25.patch

diff --git a/pkgs/os-specific/linux/fuse/common.nix b/pkgs/os-specific/linux/fuse/common.nix
index 77ddb5f49ff7..33d3d72b93d6 100644
--- a/pkgs/os-specific/linux/fuse/common.nix
+++ b/pkgs/os-specific/linux/fuse/common.nix
@@ -31,8 +31,6 @@ stdenv.mkDerivation rec {
     inherit hash;
   };
 
-  preAutoreconf = "touch config.rpath";
-
   patches =
     lib.optional (!isFuse3 && (stdenv.hostPlatform.isAarch64 || stdenv.hostPlatform.isLoongArch64))
       (fetchpatch {
@@ -52,6 +50,7 @@ stdenv.mkDerivation rec {
             url = "https://gitweb.gentoo.org/repo/gentoo.git/plain/sys-fs/fuse/files/fuse-2.9.9-closefrom-glibc-2-34.patch?id=8a970396fca7aca2d5a761b8e7a8242f1eef14c9";
             sha256 = "sha256-ELYBW/wxRcSMssv7ejCObrpsJHtOPJcGq33B9yHQII4=";
           })
+          ./fuse2-gettext-0.25.patch
         ]
     );
 
@@ -107,9 +106,6 @@ stdenv.mkDerivation rec {
       # No need to use the SUID wrapper.
       substituteInPlace util/mount.fuse.c \
         --replace-fail '"su"' '"${lib.getBin shadow.su}/bin/su"'
-      substituteInPlace makeconf.sh \
-        --replace-fail 'CONFIG_RPATH=/usr/share/gettext/config.rpath' 'CONFIG_RPATH=${lib.getLib gettext}/share/gettext/config.rpath'
-      ./makeconf.sh
     '';
 
   # v2: no tests, v3: all tests get skipped in a sandbox
diff --git a/pkgs/os-specific/linux/fuse/fuse2-gettext-0.25.patch b/pkgs/os-specific/linux/fuse/fuse2-gettext-0.25.patch
new file mode 100644
index 000000000000..1f5cb7711eea
--- /dev/null
+++ b/pkgs/os-specific/linux/fuse/fuse2-gettext-0.25.patch
@@ -0,0 +1,13 @@
+diff --git a/configure.ac b/configure.ac
+index 9946a0e..4621771 100644
+--- a/configure.ac
++++ b/configure.ac
+@@ -4,6 +4,8 @@ AC_PREREQ(2.59d)
+ AC_CONFIG_MACRO_DIR([m4])
+ AC_CANONICAL_TARGET
+ AM_INIT_AUTOMAKE([foreign])
++AM_GNU_GETTEXT_VERSION([0.25])
++AM_GNU_GETTEXT([external])
+ m4_ifdef([AM_SILENT_RULES], [AM_SILENT_RULES(yes)])
+ AC_CONFIG_HEADERS(include/config.h)
+ 
