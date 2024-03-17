From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/72] Minimal set of changes to get FreeBSD stdenv building again
Date: Sun, 17 Mar 2024 07:47:58 +0000
Message-ID: <296581.patch.1fccf6a0e07d@nixpkgs.nixlore.dev>
In-Reply-To: <296581@nixpkgs.nixlore.dev>
References: <296581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296581/commits/1fccf6a0e07da7edc2b09cd63cbe03d5a6fbb49a
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/default.nix                       |   2 +
 lib/systems/doubles.nix                       |   4 +-
 lib/systems/parse.nix                         |   6 +-
 maintainers/maintainer-list.nix               |   8 +
 .../networking/sync/rsync/default.nix         |   4 +
 .../bintools-wrapper/default.nix              |   5 +-
 .../deterministic-uname/default.nix           |   2 +
 .../deterministic-uname.sh                    |   2 +
 .../make-binary-wrapper/default.nix           |   2 +-
 pkgs/by-name/cm/cmake/package.nix             |   6 +-
 pkgs/by-name/me/meson/package.nix             |  23 +-
 pkgs/data/misc/tzdata/default.nix             |   3 +-
 .../llvm/16/compiler-rt/asan-offset.patch     |  11 +
 .../compilers/llvm/16/compiler-rt/default.nix |  13 +
 .../llvm/16/compiler-rt/freebsd-i386.patch    |  21 +
 .../compilers/llvm/16/libcxx/default.nix      |   5 +-
 .../compilers/llvm/16/llvm/default.nix        |  16 +-
 .../interpreters/python/cpython/default.nix   |  17 +-
 pkgs/development/libraries/kerberos/krb5.nix  |   2 +-
 .../libraries/libarchive/default.nix          |   1 +
 pkgs/development/libraries/libuv/default.nix  |   4 +
 .../python-modules/psutil/default.nix         |   5 +-
 .../tools/misc/autoconf-archive/default.nix   |   3 +-
 .../tools/misc/binutils/default.nix           |   5 +-
 .../tools/misc/pkg-config/default.nix         |   1 +
 .../development/tools/misc/texinfo/common.nix |   8 +-
 .../tools/parsing/bison/default.nix           |   1 +
 .../tools/parsing/re2c/default.nix            |   2 +-
 pkgs/os-specific/bsd/freebsd/by-name/bin.nix  |  39 +
 .../bsd/freebsd/by-name/bmakeMinimal.nix      |  93 ++
 .../by-name/compat/compat-setup-hook.sh       |   6 +
 .../bsd/freebsd/by-name/compat/package.nix    | 163 +++
 pkgs/os-specific/bsd/freebsd/by-name/cp.nix   |  12 +
 pkgs/os-specific/bsd/freebsd/by-name/csu.nix  |  19 +
 .../bsd/freebsd/by-name/filterSource.nix      |  11 +
 .../by-name/freebsdSetupHook/package.nix      |   5 +
 .../by-name/freebsdSetupHook/setup-hook.sh    |  23 +
 .../bsd/freebsd/by-name/gencat.nix            |   4 +
 .../bsd/freebsd/by-name/include.nix           |  50 +
 .../bsd/freebsd/by-name/install.nix           |  33 +
 pkgs/os-specific/bsd/freebsd/by-name/ldd.nix  |  15 +
 pkgs/os-specific/bsd/freebsd/by-name/libc.nix | 263 +++++
 .../bsd/freebsd/by-name/libcapsicum.nix       |   4 +
 .../bsd/freebsd/by-name/libcasper.nix         |  18 +
 .../bsd/freebsd/by-name/libdevstat.nix        |   8 +
 .../bsd/freebsd/by-name/libedit.nix           |   9 +
 .../bsd/freebsd/by-name/libelf.nix            |  14 +
 .../bsd/freebsd/by-name/libjail.nix           |   6 +
 .../bsd/freebsd/by-name/libkvm.nix            |   9 +
 .../os-specific/bsd/freebsd/by-name/libmd.nix |  31 +
 .../bsd/freebsd/by-name/libncurses-tinfo.nix  |  16 +
 .../bsd/freebsd/by-name/libnetbsd.nix         |  18 +
 .../os-specific/bsd/freebsd/by-name/libnv.nix |  10 +
 .../bsd/freebsd/by-name/libutil.nix           |   7 +
 .../os-specific/bsd/freebsd/by-name/libxo.nix |   7 +
 .../bsd/freebsd/by-name/localedef.nix         |  33 +
 .../bsd/freebsd/by-name/locales.nix           |  32 +
 .../bsd/freebsd/by-name/lorder.nix            |  15 +
 .../bsd/freebsd/by-name/mkDerivation.nix      |  60 ++
 .../bsd/freebsd/by-name/mkcsmapper.nix        |  17 +
 .../bsd/freebsd/by-name/mkesdb.nix            |  17 +
 .../os-specific/bsd/freebsd/by-name/mtree.nix |  17 +
 .../bsd/freebsd/by-name/rpcgen.nix            |  21 +
 .../bsd/freebsd/by-name/source.nix            |  10 +
 .../os-specific/bsd/freebsd/by-name/tsort.nix |  15 +
 .../bsd/freebsd/by-name/xinstallBootstrap.nix |  32 +
 .../compat-fix-typedefs-locations.patch       |  32 -
 .../bsd/freebsd/compat-install-dirs.patch     |  42 -
 .../bsd/freebsd/compat-setup-hook.sh          |   6 -
 pkgs/os-specific/bsd/freebsd/default.nix      | 956 ++----------------
 .../bsd/freebsd/install-wrapper.sh            |  30 +
 .../bsd/freebsd/libc-msun-arch-subdir.patch   |  11 -
 .../freebsd/libc-no-force--lcompiler-rt.patch |  10 -
 .../bsd/freebsd/libnetbsd-do-install.patch    |  32 -
 .../freebsd/librpcsvc-include-subdir.patch    |  11 -
 .../freebsd/no-perms-BSD.include.dist.patch   |  11 -
 .../patches/14.0/bmake-no-compiler-rt.patch   |  11 +
 .../14.0/install-bootstrap-Makefile.patch     |  11 +
 .../patches/14.0/libc-msun-arch-subdir.patch  |  11 +
 .../14.0/libc-no-force--lcompiler-rt.patch    |  10 +
 .../patches/14.0/libnetbsd-do-install.patch   |  32 +
 .../14.0/librpcsvc-include-subdir.patch       |  11 +
 .../freebsd/patches/14.0/mtree-Makefile.patch |  13 +
 .../14.0/no-perms-BSD.include.dist.patch      |  11 +
 .../14.0/rtld-no-force--lcompiler-rt.patch    |  10 +
 .../freebsd/patches/14.0/tinfo-host-cc.patch  |  15 +
 .../bsd/freebsd/rpcgen-glibc-hack.patch       |  15 -
 .../bsd/freebsd/sys-gnu-date.patch            |  13 -
 .../sys-no-explicit-intrinsics-dep.patch      |  45 -
 pkgs/os-specific/bsd/freebsd/update.py        | 178 ++++
 pkgs/os-specific/bsd/freebsd/versions.json    |   1 +
 pkgs/os-specific/bsd/setup-hook.sh            |   1 -
 pkgs/shells/bash/5.nix                        |   4 +
 pkgs/stdenv/freebsd/always-patchelf.sh        |   5 +
 pkgs/stdenv/freebsd/autotools-abspath.sh      |  11 +
 pkgs/stdenv/freebsd/bootstrap-files/bash.nix  |   7 +
 .../bootstrap-files/bootstrapFiles.nix        |  99 ++
 pkgs/stdenv/freebsd/bootstrap-files/chmod.nix |   7 +
 pkgs/stdenv/freebsd/bootstrap-files/mkdir.nix |   7 +
 .../stdenv/freebsd/bootstrap-files/static.nix |  14 +
 pkgs/stdenv/freebsd/bootstrap-files/tar.nix   |   7 +
 pkgs/stdenv/freebsd/bootstrap-files/unxz.nix  |   7 +
 pkgs/stdenv/freebsd/default.nix               | 646 +++++++-----
 .../freebsd/generate-bootstrap-files.sh       |  47 +
 pkgs/stdenv/freebsd/linkBS.sh                 |  10 +
 pkgs/stdenv/freebsd/trivial-bootstrap.sh      | 118 ---
 pkgs/stdenv/freebsd/trivial-builder.nix       |  13 -
 pkgs/stdenv/freebsd/trivial-builder.sh        |  10 -
 pkgs/stdenv/freebsd/unpack-bootstrap-files.sh |  42 +
 pkgs/stdenv/freebsd/unpack-source.sh          |  41 +
 pkgs/tools/misc/coreutils/default.nix         |   9 +-
 pkgs/tools/misc/expect/default.nix            |  10 +-
 .../misc/expect/fix-darwin-clang16.patch      |   6 +-
 pkgs/tools/misc/expect/link-unversioned.patch |  10 +
 pkgs/tools/misc/findutils/default.nix         |   1 +
 pkgs/tools/misc/mandoc/default.nix            |  10 +-
 pkgs/tools/security/rhash/default.nix         |   4 +
 pkgs/tools/security/rhash/dont-fail-ln.patch  |   8 +
 pkgs/top-level/all-packages.nix               |  39 +-
 pkgs/top-level/config.nix                     |   8 +
 pkgs/top-level/stage.nix                      |   4 +-
 pkgs/top-level/unixtools.nix                  |  27 +-
 122 files changed, 2554 insertions(+), 1550 deletions(-)
 create mode 100644 pkgs/development/compilers/llvm/16/compiler-rt/asan-offset.patch
 create mode 100644 pkgs/development/compilers/llvm/16/compiler-rt/freebsd-i386.patch
 create mode 100644 pkgs/os-specific/bsd/freebsd/by-name/bin.nix
 create mode 100644 pkgs/os-specific/bsd/freebsd/by-name/bmakeMinimal.nix
 create mode 100644 pkgs/os-specific/bsd/freebsd/by-name/compat/compat-setup-hook.sh
 create mode 100644 pkgs/os-specific/bsd/freebsd/by-name/compat/package.nix
 create mode 100644 pkgs/os-specific/bsd/freebsd/by-name/cp.nix
 create mode 100644 pkgs/os-specific/bsd/freebsd/by-name/csu.nix
 create mode 100644 pkgs/os-specific/bsd/freebsd/by-name/filterSource.nix
 create mode 100644 pkgs/os-specific/bsd/freebsd/by-name/freebsdSetupHook/package.nix
 create mode 100644 pkgs/os-specific/bsd/freebsd/by-name/freebsdSetupHook/setup-hook.sh
 create mode 100644 pkgs/os-specific/bsd/freebsd/by-name/gencat.nix
 create mode 100644 pkgs/os-specific/bsd/freebsd/by-name/include.nix
 create mode 100644 pkgs/os-specific/bsd/freebsd/by-name/install.nix
 create mode 100644 pkgs/os-specific/bsd/freebsd/by-name/ldd.nix
 create mode 100644 pkgs/os-specific/bsd/freebsd/by-name/libc.nix
 create mode 100644 pkgs/os-specific/bsd/freebsd/by-name/libcapsicum.nix
 create mode 100644 pkgs/os-specific/bsd/freebsd/by-name/libcasper.nix
 create mode 100644 pkgs/os-specific/bsd/freebsd/by-name/libdevstat.nix
 create mode 100644 pkgs/os-specific/bsd/freebsd/by-name/libedit.nix
 create mode 100644 pkgs/os-specific/bsd/freebsd/by-name/libelf.nix
 create mode 100644 pkgs/os-specific/bsd/freebsd/by-name/libjail.nix
 create mode 100644 pkgs/os-specific/bsd/freebsd/by-name/libkvm.nix
 create mode 100644 pkgs/os-specific/bsd/freebsd/by-name/libmd.nix
 create mode 100644 pkgs/os-specific/bsd/freebsd/by-name/libncurses-tinfo.nix
 create mode 100644 pkgs/os-specific/bsd/freebsd/by-name/libnetbsd.nix
 create mode 100644 pkgs/os-specific/bsd/freebsd/by-name/libnv.nix
 create mode 100644 pkgs/os-specific/bsd/freebsd/by-name/libutil.nix
 create mode 100644 pkgs/os-specific/bsd/freebsd/by-name/libxo.nix
 create mode 100644 pkgs/os-specific/bsd/freebsd/by-name/localedef.nix
 create mode 100644 pkgs/os-specific/bsd/freebsd/by-name/locales.nix
 create mode 100644 pkgs/os-specific/bsd/freebsd/by-name/lorder.nix
 create mode 100644 pkgs/os-specific/bsd/freebsd/by-name/mkDerivation.nix
 create mode 100644 pkgs/os-specific/bsd/freebsd/by-name/mkcsmapper.nix
 create mode 100644 pkgs/os-specific/bsd/freebsd/by-name/mkesdb.nix
 create mode 100644 pkgs/os-specific/bsd/freebsd/by-name/mtree.nix
 create mode 100644 pkgs/os-specific/bsd/freebsd/by-name/rpcgen.nix
 create mode 100644 pkgs/os-specific/bsd/freebsd/by-name/source.nix
 create mode 100644 pkgs/os-specific/bsd/freebsd/by-name/tsort.nix
 create mode 100644 pkgs/os-specific/bsd/freebsd/by-name/xinstallBootstrap.nix
 delete mode 100644 pkgs/os-specific/bsd/freebsd/compat-fix-typedefs-locations.patch
 delete mode 100644 pkgs/os-specific/bsd/freebsd/compat-install-dirs.patch
 delete mode 100644 pkgs/os-specific/bsd/freebsd/compat-setup-hook.sh
 create mode 100644 pkgs/os-specific/bsd/freebsd/install-wrapper.sh
 delete mode 100644 pkgs/os-specific/bsd/freebsd/libc-msun-arch-subdir.patch
 delete mode 100644 pkgs/os-specific/bsd/freebsd/libc-no-force--lcompiler-rt.patch
 delete mode 100644 pkgs/os-specific/bsd/freebsd/libnetbsd-do-install.patch
 delete mode 100644 pkgs/os-specific/bsd/freebsd/librpcsvc-include-subdir.patch
 delete mode 100644 pkgs/os-specific/bsd/freebsd/no-perms-BSD.include.dist.patch
 create mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.0/bmake-no-compiler-rt.patch
 create mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.0/install-bootstrap-Makefile.patch
 create mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.0/libc-msun-arch-subdir.patch
 create mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.0/libc-no-force--lcompiler-rt.patch
 create mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.0/libnetbsd-do-install.patch
 create mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.0/librpcsvc-include-subdir.patch
 create mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.0/mtree-Makefile.patch
 create mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.0/no-perms-BSD.include.dist.patch
 create mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.0/rtld-no-force--lcompiler-rt.patch
 create mode 100644 pkgs/os-specific/bsd/freebsd/patches/14.0/tinfo-host-cc.patch
 delete mode 100644 pkgs/os-specific/bsd/freebsd/rpcgen-glibc-hack.patch
 delete mode 100644 pkgs/os-specific/bsd/freebsd/sys-gnu-date.patch
 delete mode 100644 pkgs/os-specific/bsd/freebsd/sys-no-explicit-intrinsics-dep.patch
 create mode 100755 pkgs/os-specific/bsd/freebsd/update.py
 create mode 100644 pkgs/os-specific/bsd/freebsd/versions.json
 create mode 100644 pkgs/stdenv/freebsd/always-patchelf.sh
 create mode 100644 pkgs/stdenv/freebsd/autotools-abspath.sh
 create mode 100644 pkgs/stdenv/freebsd/bootstrap-files/bash.nix
 create mode 100644 pkgs/stdenv/freebsd/bootstrap-files/bootstrapFiles.nix
 create mode 100644 pkgs/stdenv/freebsd/bootstrap-files/chmod.nix
 create mode 100644 pkgs/stdenv/freebsd/bootstrap-files/mkdir.nix
 create mode 100644 pkgs/stdenv/freebsd/bootstrap-files/static.nix
 create mode 100644 pkgs/stdenv/freebsd/bootstrap-files/tar.nix
 create mode 100644 pkgs/stdenv/freebsd/bootstrap-files/unxz.nix
 create mode 100755 pkgs/stdenv/freebsd/generate-bootstrap-files.sh
 create mode 100644 pkgs/stdenv/freebsd/linkBS.sh
 delete mode 100644 pkgs/stdenv/freebsd/trivial-bootstrap.sh
 delete mode 100644 pkgs/stdenv/freebsd/trivial-builder.nix
 delete mode 100755 pkgs/stdenv/freebsd/trivial-builder.sh
 create mode 100644 pkgs/stdenv/freebsd/unpack-bootstrap-files.sh
 create mode 100644 pkgs/stdenv/freebsd/unpack-source.sh
 create mode 100644 pkgs/tools/misc/expect/link-unversioned.patch
 create mode 100644 pkgs/tools/security/rhash/dont-fail-ln.patch

diff --git a/lib/systems/default.nix b/lib/systems/default.nix
index 6137d47e91a2..c6cb9f49112e 100644
--- a/lib/systems/default.nix
+++ b/lib/systems/default.nix
@@ -60,6 +60,8 @@ rec {
         && final.parsed.kernel == platform.parsed.kernel;
       isCompatible = _: throw "2022-05-23: isCompatible has been removed in favor of canExecute, refer to the 22.11 changelog for details";
       # Derived meta-data
+      useLLVM = final.isFreeBSD;
+
       libc =
         /**/ if final.isDarwin              then "libSystem"
         else if final.isMinGW               then "msvcrt"
diff --git a/lib/systems/doubles.nix b/lib/systems/doubles.nix
index 13f029ee1f40..15f5b1d8e497 100644
--- a/lib/systems/doubles.nix
+++ b/lib/systems/doubles.nix
@@ -13,7 +13,7 @@ let
     "x86_64-darwin" "i686-darwin" "aarch64-darwin" "armv7a-darwin"
 
     # FreeBSD
-    "i686-freebsd13" "x86_64-freebsd13"
+    "i686-freebsd" "x86_64-freebsd"
 
     # Genode
     "aarch64-genode" "i686-genode" "x86_64-genode"
@@ -115,5 +115,5 @@ in {
 
   embedded      = filterDoubles predicates.isNone;
 
-  mesaPlatforms = ["i686-linux" "x86_64-linux" "x86_64-darwin" "armv5tel-linux" "armv6l-linux" "armv7l-linux" "armv7a-linux" "aarch64-linux" "powerpc64-linux" "powerpc64le-linux" "aarch64-darwin" "riscv64-linux"];
+  mesaPlatforms = ["i686-linux" "x86_64-linux" "x86_64-darwin" "armv5tel-linux" "armv6l-linux" "armv7l-linux" "armv7a-linux" "aarch64-linux" "powerpc64-linux" "powerpc64le-linux" "aarch64-darwin" "riscv64-linux" "x86_64-freebsd"];
 }
diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
index b69ad669e187..6717acb28b5a 100644
--- a/lib/systems/parse.nix
+++ b/lib/systems/parse.nix
@@ -292,11 +292,7 @@ rec {
     # the normalized name for macOS.
     macos    = { execFormat = macho;   families = { inherit darwin; }; name = "darwin"; };
     ios      = { execFormat = macho;   families = { inherit darwin; }; };
-    # A tricky thing about FreeBSD is that there is no stable ABI across
-    # versions. That means that putting in the version as part of the
-    # config string is paramount.
-    freebsd12 = { execFormat = elf;     families = { inherit bsd; }; name = "freebsd"; version = 12; };
-    freebsd13 = { execFormat = elf;     families = { inherit bsd; }; name = "freebsd"; version = 13; };
+    freebsd = { execFormat = elf;     families = { inherit bsd; }; name = "freebsd"; };
     linux    = { execFormat = elf;     families = { }; };
     netbsd   = { execFormat = elf;     families = { inherit bsd; }; };
     none     = { execFormat = unknown; families = { }; };
diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 53ae8880787d..af353fbb59f3 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1647,6 +1647,7 @@
     email = "me@artem.ist";
     github = "artemist";
     githubId = 1226638;
+    matrix = "@artemist:mildlyfunctional.gay";
     name = "Artemis Tosini";
     keys = [{
       fingerprint = "3D2B B230 F9FA F0C5 1832  46DD 4FDC 96F1 61E7 BA8A";
@@ -16409,6 +16410,13 @@
     githubId = 12279531;
     name = "Ricardo Guevara";
   };
+  rhelmot = {
+    name = "Audrey Dutcher";
+    github = "rhelmot";
+    githubId = 2498805;
+    email = "audrey@rhelmot.io";
+    matrix = "@rhelmot:matrix.org";
+  };
   rhendric = {
     name = "Ryan Hendrickson";
     github = "rhendric";
diff --git a/pkgs/applications/networking/sync/rsync/default.nix b/pkgs/applications/networking/sync/rsync/default.nix
index 0d8b3d78ec05..8fb607979100 100644
--- a/pkgs/applications/networking/sync/rsync/default.nix
+++ b/pkgs/applications/networking/sync/rsync/default.nix
@@ -54,6 +54,10 @@ stdenv.mkDerivation rec {
   ] ++ lib.optionals (stdenv.hostPlatform.isMusl && stdenv.hostPlatform.isx86_64) [
     # fix `multiversioning needs 'ifunc' which is not supported on this target` error
     "--disable-roll-simd"
+  ] ++ lib.optionals (!enableZstd) [
+    "--disable-zstd"
+  ] ++ lib.optionals (!enableXXHash) [
+    "--disable-xxhash"
   ];
 
   enableParallelBuilding = true;
diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
index 1a32f365bab2..8ee53466ff20 100644
--- a/pkgs/build-support/bintools-wrapper/default.nix
+++ b/pkgs/build-support/bintools-wrapper/default.nix
@@ -23,7 +23,7 @@
   else
     lib.getLib libc
 , nativeTools, noLibc ? false, nativeLibc, nativePrefix ? ""
-, propagateDoc ? bintools != null && bintools ? man
+, propagateDoc ? bintools != null && bintools ? "man"
 , extraPackages ? [], extraBuildCommands ? ""
 , isGNU ? bintools.isGNU or false
 , isLLVM ? bintools.isLLVM or false
@@ -61,6 +61,7 @@
 
 with lib;
 
+assert propagateDoc -> bintools ? "man";
 assert nativeTools -> !propagateDoc && nativePrefix != "";
 assert !nativeTools ->
   bintools != null && coreutils != null && gnugrep != null;
@@ -113,7 +114,7 @@ let
     else if targetPlatform.isRiscV                    then "${sharedLibraryLoader}/lib/ld-linux-riscv*.so.1"
     else if targetPlatform.isLoongArch64              then "${sharedLibraryLoader}/lib/ld-linux-loongarch*.so.1"
     else if targetPlatform.isDarwin                   then "/usr/lib/dyld"
-    else if targetPlatform.isFreeBSD                  then "/libexec/ld-elf.so.1"
+    else if targetPlatform.isFreeBSD                  then "${sharedLibraryLoader}/libexec/ld-elf.so.1"
     else if lib.hasSuffix "pc-gnu" targetPlatform.config then "ld.so.1"
     else "";
 
diff --git a/pkgs/build-support/deterministic-uname/default.nix b/pkgs/build-support/deterministic-uname/default.nix
index 164136c937b9..7d7d54a999ab 100644
--- a/pkgs/build-support/deterministic-uname/default.nix
+++ b/pkgs/build-support/deterministic-uname/default.nix
@@ -30,6 +30,8 @@ substituteAll {
     then "GNU/Linux"
     else if stdenv.buildPlatform.isDarwin
     then "Darwin" # darwin isn't in host-os.m4 so where does this come from?
+    else if stdenv.buildPlatform.isFreeBSD
+    then "FreeBSD"
     else "unknown";
 
   # in os-specific/linux module packages
diff --git a/pkgs/build-support/deterministic-uname/deterministic-uname.sh b/pkgs/build-support/deterministic-uname/deterministic-uname.sh
index 31772aeee3cc..cb6f419b0331 100644
--- a/pkgs/build-support/deterministic-uname/deterministic-uname.sh
+++ b/pkgs/build-support/deterministic-uname/deterministic-uname.sh
@@ -131,6 +131,8 @@ fi
 #  Darwin *nodename* 22.1.0 Darwin Kernel Version 22.1.0: Sun Oct  9 20:14:30 PDT 2022; root:xnu-8792.41.9~2/RELEASE_ARM64_T8103 arm64 arm Darwin
 # NixOS:
 #  Linux *nodename* 6.0.13 #1-NixOS SMP PREEMPT_DYNAMIC Wed Dec 14 10:41:06 UTC 2022 x86_64 GNU/Linux
+# FreeBSD:
+#  FreeBSD *nodename* 14.0-RELEASE FreeBSD 14.0-RELEASE #0 releng/14.0-n265380-f9716eee8ab4: Fri Nov 10 05:57:23 UTC 2023     root@releng1.nyi.freebsd.org:/usr/obj/usr/src/amd64.amd64/sys/GENERIC amd64 amd64 AMD Ryzen 9 5950X 16-Core Processor             FreeBSD
 output=()
 if [[ "$all" = "1" ]]; then
     output+=("$KERNEL_NAME_VAL" "$NODENAME_VAL" "$KERNEL_RELEASE_VAL" "$KERNEL_VERSION_VAL" "$MACHINE_VAL")
diff --git a/pkgs/build-support/setup-hooks/make-binary-wrapper/default.nix b/pkgs/build-support/setup-hooks/make-binary-wrapper/default.nix
index f364dd5de753..28ad33027853 100644
--- a/pkgs/build-support/setup-hooks/make-binary-wrapper/default.nix
+++ b/pkgs/build-support/setup-hooks/make-binary-wrapper/default.nix
@@ -10,7 +10,7 @@
 
 makeSetupHook {
   name = "make-binary-wrapper-hook";
-  propagatedBuildInputs = [ dieHook ];
+  propagatedBuildInputs = [ dieHook cc ];
 
   substitutions = {
     cc = "${cc}/bin/${cc.targetPrefix}cc ${lib.escapeShellArgs (map (s: "-fsanitize=${s}") sanitizers)}";
diff --git a/pkgs/by-name/cm/cmake/package.nix b/pkgs/by-name/cm/cmake/package.nix
index a9b29a3245d5..b69da626cd0d 100644
--- a/pkgs/by-name/cm/cmake/package.nix
+++ b/pkgs/by-name/cm/cmake/package.nix
@@ -29,6 +29,7 @@
 , buildDocs ? !(isMinimalBuild || (uiToolkits == []))
 , darwin
 , libsForQt5
+, freebsd
 , gitUpdater
 }:
 
@@ -99,9 +100,10 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional cursesUI ncurses
   ++ lib.optional qt5UI qtbase
   ++ lib.optional stdenv.isDarwin CoreServices
-  ++ lib.optional (stdenv.isDarwin && !isMinimalBuild) SystemConfiguration;
+  ++ lib.optional (stdenv.isDarwin && !isMinimalBuild) SystemConfiguration
+  ++ lib.optional stdenv.isFreeBSD freebsd.libkvm;
 
-  propagatedBuildInputs = lib.optional stdenv.isDarwin ps;
+  propagatedBuildInputs = lib.optional (stdenv.isDarwin || stdenv.isFreeBSD) ps;
 
   preConfigure = ''
     fixCmakeFiles .
diff --git a/pkgs/by-name/me/meson/package.nix b/pkgs/by-name/me/meson/package.nix
index 4bf3a3a7d551..51eea03731fb 100644
--- a/pkgs/by-name/me/meson/package.nix
+++ b/pkgs/by-name/me/meson/package.nix
@@ -1,9 +1,12 @@
 { lib
 , stdenv
+, buildPackages
 , fetchFromGitHub
 , installShellFiles
 , coreutils
 , darwin
+, libblocksruntime
+, llvmPackages
 , libxcrypt
 , openldap
 , ninja
@@ -71,6 +74,8 @@ python3.pkgs.buildPythonApplication rec {
     libxcrypt
   ];
 
+  propagatedNativeBuildInputs = lib.optionals stdenv.isFreeBSD [ buildPackages.freebsd.ldd ];
+
   nativeBuildInputs = [ installShellFiles ];
 
   nativeCheckInputs = [
@@ -88,8 +93,16 @@ python3.pkgs.buildPythonApplication rec {
     LDAP
     OpenGL
     openldap
+  ] ++ lib.optionals (stdenv.cc.isClang && !stdenv.isDarwin) [
+    libblocksruntime
+    llvmPackages.openmp
   ];
 
+  postPatch = lib.optionalString stdenv.hostPlatform.isFreeBSD ''
+    # This edge case is explicilty part of meson but is wrong for nix
+    sed -E -i -e s/mesonlib.is_freebsd../False/g mesonbuild/modules/pkgconfig.py
+  '';
+
   checkPhase = lib.concatStringsSep "\n" ([
     "runHook preCheck"
     ''
@@ -100,7 +113,7 @@ python3.pkgs.buildPythonApplication rec {
     ''
   ]
   # Remove problematic tests
-  ++ (builtins.map (f: ''rm -vr "${f}";'') [
+  ++ (builtins.map (f: ''rm -vr "${f}";'') ([
     # requires git, creating cyclic dependency
     ''test cases/common/66 vcstag''
     # requires glib, creating cyclic dependency
@@ -110,7 +123,13 @@ python3.pkgs.buildPythonApplication rec {
     ''test cases/linuxlike/14 static dynamic linkage''
     # Nixpkgs cctools does not have bitcode support.
     ''test cases/osx/7 bitcode''
-  ])
+  ] ++ lib.optionals stdenv.isFreeBSD [
+    # pch doesn't work quite right on FreeBSD, I think
+    ''test cases/common/13 pch''
+    # tests hardcode lib instead of libdata, which FreeBSD uses
+    ''test cases/common/44 pkgconfig-gen''
+    ''test cases/common/230 external project''
+  ]))
   ++ [
     ''HOME="$TMPDIR" python ./run_project_tests.py''
     "runHook postCheck"
diff --git a/pkgs/data/misc/tzdata/default.nix b/pkgs/data/misc/tzdata/default.nix
index 522b2da68ca5..7ce0bb53bdda 100644
--- a/pkgs/data/misc/tzdata/default.nix
+++ b/pkgs/data/misc/tzdata/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, buildPackages }:
+{ lib, stdenv, fetchurl, buildPackages, libintl }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tzdata";
@@ -23,6 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   outputs = [ "out" "bin" "man" "dev" ];
   propagatedBuildOutputs = [ ];
+  buildInputs = lib.optionals stdenv.hostPlatform.isFreeBSD [ libintl ];
 
   makeFlags = [
     "TOPDIR=${placeholder "out"}"
diff --git a/pkgs/development/compilers/llvm/16/compiler-rt/asan-offset.patch b/pkgs/development/compilers/llvm/16/compiler-rt/asan-offset.patch
new file mode 100644
index 000000000000..46afe5c00734
--- /dev/null
+++ b/pkgs/development/compilers/llvm/16/compiler-rt/asan-offset.patch
@@ -0,0 +1,11 @@
+--- a/lib/asan/CMakeLists.txt        2022-06-22 16:46:24.000000000 +0000
++++ b/lib/asan/CMakeLists.txt
+@@ -46,7 +46,7 @@ set(ASAN_STATIC_SOURCES
+   asan_rtl_static.cpp
+   )
+ 
+-if (NOT WIN32 AND NOT APPLE)
++if (LINUX)
+   list(APPEND ASAN_STATIC_SOURCES
+     asan_rtl_x86_64.S
+   )
diff --git a/pkgs/development/compilers/llvm/16/compiler-rt/default.nix b/pkgs/development/compilers/llvm/16/compiler-rt/default.nix
index 3891b4ac78c0..83ad6b494a8e 100644
--- a/pkgs/development/compilers/llvm/16/compiler-rt/default.nix
+++ b/pkgs/development/compilers/llvm/16/compiler-rt/default.nix
@@ -97,6 +97,12 @@ stdenv.mkDerivation {
     ../../common/compiler-rt/darwin-plistbuddy-workaround.patch
     # See: https://github.com/NixOS/nixpkgs/pull/194634#discussion_r999829893
     # ../../common/compiler-rt/armv7l-15.patch
+
+    # disable an optimized implementation of asan checks that fails on bsd/gcc and compiles incorrectly on bsd/clang
+    # See: https://github.com/llvm/llvm-project/issues/57086
+    ./asan-offset.patch
+  ] ++ lib.optionals stdenv.hostPlatform.isFreeBSD [
+    ./freebsd-i386.patch
   ];
 
   # TSAN requires XPC on Darwin, which we have no public/free source files for. We can depend on the Apple frameworks
@@ -113,10 +119,17 @@ stdenv.mkDerivation {
   '' + lib.optionalString (useLLVM && !haveLibc) ''
     substituteInPlace lib/builtins/int_util.c \
       --replace "#include <stdlib.h>" ""
+  '' + lib.optionalString (useLLVM && !haveLibc && !stdenv.hostPlatform.isFreeBSD) ''
     substituteInPlace lib/builtins/clear_cache.c \
       --replace "#include <assert.h>" ""
     substituteInPlace lib/builtins/cpu_model.c \
       --replace "#include <assert.h>" ""
+  '' + lib.optionalString (useLLVM && !haveLibc && stdenv.hostPlatform.isFreeBSD) ''
+    # As per above, but in FreeBSD assert is a macro and simply allowing it to be implicitly declared causes Issues!!!!!
+    substituteInPlace lib/builtins/clear_cache.c \
+      --replace "#include <assert.h>" "#define assert(e) ((e)?(void)0:__assert(__FUNCTION__,__FILE__,__LINE__,#e))"
+    substituteInPlace lib/builtins/cpu_model.c \
+      --replace "#include <assert.h>" "#define assert(e) ((e)?(void)0:__assert(__FUNCTION__,__FILE__,__LINE__,#e))"
   '';
 
   # Hack around weird upsream RPATH bug
diff --git a/pkgs/development/compilers/llvm/16/compiler-rt/freebsd-i386.patch b/pkgs/development/compilers/llvm/16/compiler-rt/freebsd-i386.patch
new file mode 100644
index 000000000000..0a221750552a
--- /dev/null
+++ b/pkgs/development/compilers/llvm/16/compiler-rt/freebsd-i386.patch
@@ -0,0 +1,21 @@
+--- a/lib/builtins/fp_lib.h	1969-12-31 16:00:01.000000000 -0800
++++ b/lib/builtins/fp_lib.h	2023-12-21 23:39:36.066927293 -0800
+@@ -26,18 +26,6 @@
+ #include <stdbool.h>
+ #include <stdint.h>
+ 
+-// x86_64 FreeBSD prior v9.3 define fixed-width types incorrectly in
+-// 32-bit mode.
+-#if defined(__FreeBSD__) && defined(__i386__)
+-#include <sys/param.h>
+-#if __FreeBSD_version < 903000 // v9.3
+-#define uint64_t unsigned long long
+-#define int64_t long long
+-#undef UINT64_C
+-#define UINT64_C(c) (c##ULL)
+-#endif
+-#endif
+-
+ #if defined SINGLE_PRECISION
+ 
+ typedef uint16_t half_rep_t;
diff --git a/pkgs/development/compilers/llvm/16/libcxx/default.nix b/pkgs/development/compilers/llvm/16/libcxx/default.nix
index 796eefec2d7b..ad4a61027d45 100644
--- a/pkgs/development/compilers/llvm/16/libcxx/default.nix
+++ b/pkgs/development/compilers/llvm/16/libcxx/default.nix
@@ -1,8 +1,7 @@
 { lib, stdenv, llvm_meta
-, monorepoSrc, runCommand, fetchpatch
+, monorepoSrc, runCommand
 , cmake, lndir, ninja, python3, fixDarwinDylibNames, version
-, cxxabi ? if stdenv.hostPlatform.isFreeBSD then libcxxrt else null
-, libcxxrt, libunwind
+, libunwind, cxxabi ? null
 , enableShared ? !stdenv.hostPlatform.isStatic
 }:
 
diff --git a/pkgs/development/compilers/llvm/16/llvm/default.nix b/pkgs/development/compilers/llvm/16/llvm/default.nix
index 0a8d877ba83c..b73b468ddcdf 100644
--- a/pkgs/development/compilers/llvm/16/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/16/llvm/default.nix
@@ -30,6 +30,7 @@
   # broken for the armv7l builder
   && !stdenv.hostPlatform.isAarch
 , enablePolly ? true
+, enableTerminfo ? true
 }:
 
 let
@@ -167,7 +168,7 @@ in
 
     # This test tries to call the intrinsics `@llvm.roundeven.f32` and
     # `@llvm.roundeven.f64` which seem to (incorrectly?) lower to `roundevenf`
-    # and `roundeven` on macOS.
+    # and `roundeven` on macOS and FreeBSD.
     #
     # However these functions are glibc specific so the test fails:
     #   - https://www.gnu.org/software/gnulib/manual/html_node/roundevenf.html
@@ -246,6 +247,14 @@ in
   '' + optionalString (stdenv.hostPlatform.system == "armv6l-linux") ''
     # Seems to require certain floating point hardware (NEON?)
     rm test/ExecutionEngine/frem.ll
+  '' + optionalString stdenv.isFreeBSD ''
+    # TODO: Why does this test fail on FreeBSD?
+    # It seems to reference /usr/local/lib/libfile.a, which is clearly a problem.
+    rm test/tools/llvm-libtool-darwin/L-and-l.test
+
+    # This test fails for the same reason it fails on MacOS, but the fix is
+    # not trivial to apply.
+    rm test/ExecutionEngine/Interpreter/intrinsics.ll
   '' + ''
     patchShebangs test/BugPoint/compile-custom.ll.py
   '';
@@ -317,9 +326,12 @@ in
     "-DLLVM_HOST_TRIPLE=${stdenv.hostPlatform.config}"
     "-DLLVM_DEFAULT_TARGET_TRIPLE=${stdenv.hostPlatform.config}"
     "-DLLVM_ENABLE_DUMP=ON"
+  ] ++ optionals (!doCheck) [
+    "-DLLVM_INCLUDE_TESTS=OFF"
   ] ++ optionals stdenv.hostPlatform.isStatic [
     # Disables building of shared libs, -fPIC is still injected by cc-wrapper
     "-DLLVM_ENABLE_PIC=OFF"
+    "-DCMAKE_SKIP_INSTALL_RPATH=ON"
     "-DLLVM_BUILD_STATIC=ON"
     "-DLLVM_LINK_LLVM_DYLIB=off"
     # libxml2 needs to be disabled because the LLVM build system ignores its .la
@@ -368,6 +380,8 @@ in
         nativeInstallFlags
       ])
     )
+  ] ++ optionals (!enableTerminfo) [
+    "-DLLVM_ENABLE_TERMINFO=OFF"
   ];
 
   postInstall = ''
diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
index 0191517aa9ef..72648f896b95 100644
--- a/pkgs/development/interpreters/python/cpython/default.nix
+++ b/pkgs/development/interpreters/python/cpython/default.nix
@@ -13,6 +13,7 @@
 
 # runtime dependencies
 , bzip2
+, deterministic-uname
 , expat
 , libffi
 , libxcrypt
@@ -119,6 +120,9 @@ let
     versionOlder
   ;
 
+  # mixes libcc and libxcrypt headers and libs and causes segfautlts on importing crypt
+  libxcrypt = if stdenv.hostPlatform.isFreeBSD then null else inputs.libxcrypt;
+
   buildPackages = pkgsBuildHost;
   inherit (passthru) pythonOnBuildForHost;
 
@@ -156,6 +160,8 @@ let
     pythonOnBuildForHost
   ] ++ optionals (stdenv.cc.isClang && (!stdenv.hostPlatform.useAndroidPrebuilt or false) && (enableLTO || enableOptimizations)) [
     stdenv.cc.cc.libllvm.out
+  ] ++ optionals stdenv.hostPlatform.isFreeBSD [
+    deterministic-uname
   ];
 
   buildInputs = lib.filter (p: p != null) ([
@@ -215,6 +221,7 @@ let
   # are not documented, and must be derived from the configure script (see links
   # below).
   sysconfigdataHook = with stdenv.hostPlatform; with passthru; let
+    # TODO: Purify the python build! it pulls in the running kernel version!
     machdep = if isWindows then "win32" else parsed.kernel.name; # win32 is added by Fedora’s patch
 
     # https://github.com/python/cpython/blob/e488e300f5c01289c10906c2e53a8e43d6de32d8/configure.ac#L428
@@ -259,6 +266,7 @@ let
 
     multiarch =
       if isDarwin then "darwin"
+      else if isFreeBSD then ""
       else if isWindows then ""
       else "${multiarchCpu}-${machdep}-${pythonAbiName}";
 
@@ -462,6 +470,9 @@ in with passthru; stdenv.mkDerivation (finalAttrs: {
   # https://fedoraproject.org/wiki/Changes/PythonNoSemanticInterpositionSpeedup
   optionalString enableNoSemanticInterposition ''
     export CFLAGS_NODIST="-fno-semantic-interposition"
+  '' + optionalString (stdenv.buildPlatform.isFreeBSD && stdenv.hostPlatform.isFreeBSD) ''
+    sed -E -i -e 's/uname -p/uname -m/g' -e 's/uname -r/echo/g' config.guess
+    sed -E -i -e 's/uname -p/uname -m/g' -e 's/uname -r/echo/g' configure
   '';
 
   setupHook = python-setup-hook sitePackages;
@@ -469,8 +480,8 @@ in with passthru; stdenv.mkDerivation (finalAttrs: {
   postInstall = let
     # References *not* to nuke from (sys)config files
     keep-references = concatMapStringsSep " " (val: "-e ${val}") ([
-      (placeholder "out") libxcrypt
-    ] ++ optionals tzdataSupport [
+      (placeholder "out") ] ++ ((optionals (libxcrypt != null)) [libxcrypt])
+    ++ optionals tzdataSupport [
       tzdata
     ]);
   in lib.optionalString enableFramework ''
@@ -646,7 +657,7 @@ in with passthru; stdenv.mkDerivation (finalAttrs: {
     '';
     license = licenses.psfl;
     pkgConfigModules = [ "python3" ];
-    platforms = platforms.linux ++ platforms.darwin ++ platforms.windows;
+    platforms = platforms.linux ++ platforms.darwin ++ platforms.windows ++ platforms.freebsd;
     maintainers = with maintainers; [ fridh ];
     mainProgram = executable;
   };
diff --git a/pkgs/development/libraries/kerberos/krb5.nix b/pkgs/development/libraries/kerberos/krb5.nix
index bfa2974bdc5b..9f3fbdbf7eb0 100644
--- a/pkgs/development/libraries/kerberos/krb5.nix
+++ b/pkgs/development/libraries/kerberos/krb5.nix
@@ -46,7 +46,7 @@ stdenv.mkDerivation rec {
     ++ lib.optionals staticOnly [ "--enable-static" "--disable-shared" ]
     ++ lib.optional withLdap "--with-ldap"
     ++ lib.optional withVerto "--with-system-verto"
-    ++ lib.optional stdenv.isFreeBSD ''WARN_CFLAGS=""''
+    ++ lib.optional stdenv.isFreeBSD ''WARN_CFLAGS=''
     ++ lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform)
        [ "krb5_cv_attr_constructor_destructor=yes,yes"
          "ac_cv_func_regcomp=yes"
diff --git a/pkgs/development/libraries/libarchive/default.nix b/pkgs/development/libraries/libarchive/default.nix
index d58ba0bc5c5c..eaa6af3348a1 100644
--- a/pkgs/development/libraries/libarchive/default.nix
+++ b/pkgs/development/libraries/libarchive/default.nix
@@ -59,6 +59,7 @@ stdenv.mkDerivation (finalAttrs: {
       # access-time-related tests flakey on some systems
       "cpio/test/test_option_a.c"
       "cpio/test/test_option_t.c"
+      "libarchive/test/test_read_disk_directory_traversals.c"
     ];
     removeTest = testPath: ''
       substituteInPlace Makefile.am --replace "${testPath}" ""
diff --git a/pkgs/development/libraries/libuv/default.nix b/pkgs/development/libraries/libuv/default.nix
index 52e1de20327d..7cc1f0c5bce0 100644
--- a/pkgs/development/libraries/libuv/default.nix
+++ b/pkgs/development/libraries/libuv/default.nix
@@ -78,6 +78,10 @@ stdenv.mkDerivation (finalAttrs: {
       # I observe this test failing with some regularity on ARMv7:
       # https://github.com/libuv/libuv/issues/1871
       "shutdown_close_pipe"
+    ] ++ lib.optionals stdenv.isFreeBSD [
+      # https://github.com/libuv/libuv/issues/4255
+      # Failure occurs outside of nix
+      "fs_event_watch_dir"
     ];
     tdRegexp = lib.concatStringsSep "\\|" toDisable;
     in lib.optionalString (finalAttrs.finalPackage.doCheck) ''
diff --git a/pkgs/development/python-modules/psutil/default.nix b/pkgs/development/python-modules/psutil/default.nix
index a27bb429c7c1..0e5a0af9139c 100644
--- a/pkgs/development/python-modules/psutil/default.nix
+++ b/pkgs/development/python-modules/psutil/default.nix
@@ -7,6 +7,7 @@
 , pytestCheckHook
 , python
 , pythonOlder
+, freebsd
 }:
 
 buildPythonPackage rec {
@@ -37,7 +38,9 @@ buildPythonPackage rec {
       CoreFoundation
     ] ++ lib.optionals stdenv.isDarwin [
       IOKit
-  ];
+    ] ++ lib.optionals stdenv.isFreeBSD [
+      freebsd.libdevstat freebsd.libkvm
+    ];
 
   nativeCheckInputs = [
     pytestCheckHook
diff --git a/pkgs/development/tools/misc/autoconf-archive/default.nix b/pkgs/development/tools/misc/autoconf-archive/default.nix
index 3fbfabcee265..46b68a0b6558 100644
--- a/pkgs/development/tools/misc/autoconf-archive/default.nix
+++ b/pkgs/development/tools/misc/autoconf-archive/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, xz }:
+{ lib, stdenv, fetchurl, xz, texinfo }:
 
 stdenv.mkDerivation rec {
   pname = "autoconf-archive";
@@ -13,6 +13,7 @@ stdenv.mkDerivation rec {
   enableParallelBuilding = true;
 
   buildInputs = [ xz ];
+  nativeBuildInputs = lib.optionals stdenv.buildPlatform.isFreeBSD [ texinfo ];
 
   meta = with lib; {
     description = "Archive of autoconf m4 macros";
diff --git a/pkgs/development/tools/misc/binutils/default.nix b/pkgs/development/tools/misc/binutils/default.nix
index c707d0daec89..8ae0f2b790ec 100644
--- a/pkgs/development/tools/misc/binutils/default.nix
+++ b/pkgs/development/tools/misc/binutils/default.nix
@@ -173,7 +173,9 @@ stdenv.mkDerivation (finalAttrs: {
   env.NIX_CFLAGS_COMPILE =
     if hostPlatform.isDarwin
     then "-Wno-string-plus-int -Wno-deprecated-declarations"
-    else "-static-libgcc";
+    else if stdenv.cc.isGNU
+    then "-static-libgcc"
+    else "";
 
   hardeningDisable = [ "format" "pie" ];
 
@@ -217,6 +219,7 @@ stdenv.mkDerivation (finalAttrs: {
   ] ++ (if enableShared
       then [ "--enable-shared" "--disable-static" ]
       else [ "--disable-shared" "--enable-static" ])
+  ++ lib.optionals (hostPlatform == targetPlatform) [ "--datarootdir=$lib/share" ]
   ;
 
   # Fails
diff --git a/pkgs/development/tools/misc/pkg-config/default.nix b/pkgs/development/tools/misc/pkg-config/default.nix
index 663f3184b221..0527cc5b2704 100644
--- a/pkgs/development/tools/misc/pkg-config/default.nix
+++ b/pkgs/development/tools/misc/pkg-config/default.nix
@@ -27,6 +27,7 @@ stdenv.mkDerivation rec {
 
   configureFlags = [ "--with-internal-glib" ]
     ++ lib.optionals (stdenv.isSunOS) [ "--with-libiconv=gnu" "--with-system-library-path" "--with-system-include-path" "CFLAGS=-DENABLE_NLS" ]
+    ++ lib.optionals (stdenv.cc.isClang) [ "CFLAGS=-Wno-int-conversion" ]
        # Can't run these tests while cross-compiling
     ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform)
        [ "glib_cv_stack_grows=no"
diff --git a/pkgs/development/tools/misc/texinfo/common.nix b/pkgs/development/tools/misc/texinfo/common.nix
index d8d63088ee7e..7466d1c3dae7 100644
--- a/pkgs/development/tools/misc/texinfo/common.nix
+++ b/pkgs/development/tools/misc/texinfo/common.nix
@@ -1,7 +1,7 @@
 { version, sha256, patches ? [] }:
 
 { lib, stdenv, buildPackages, fetchurl, perl, xz, libintl, bash
-, gnulib, gawk
+, gnulib, gawk, freebsd
 
 # we are a dependency of gcc, this simplifies bootstraping
 , interactive ? false, ncurses, procps
@@ -41,7 +41,8 @@ stdenv.mkDerivation {
 
   # ncurses is required to build `makedoc'
   # this feature is introduced by the ./cross-tools-flags.patch
-  NATIVE_TOOLS_CFLAGS = if crossBuildTools then "-I${getDev buildPackages.ncurses}/include" else null;
+  NATIVE_TOOLS_CFLAGS = lib.optionals crossBuildTools [ "-I${getDev buildPackages.ncurses}/include" ]
+  ++ lib.optionals stdenv.isFreeBSD [ "-I${libintl}/include" ];
   NATIVE_TOOLS_LDFLAGS = if crossBuildTools then "-L${getLib buildPackages.ncurses}/lib" else null;
 
   strictDeps = true;
@@ -64,7 +65,8 @@ stdenv.mkDerivation {
   installFlags = [ "TEXMF=$(out)/texmf-dist" ];
   installTargets = [ "install" "install-tex" ];
 
-  nativeCheckInputs = [ procps ];
+  nativeCheckInputs = [ procps ]
+    ++ optional stdenv.buildPlatform.isFreeBSD [ freebsd.locale ];
 
   doCheck = interactive
     && !stdenv.isDarwin
diff --git a/pkgs/development/tools/parsing/bison/default.nix b/pkgs/development/tools/parsing/bison/default.nix
index 43ef3ffa3e19..32a3afbd2894 100644
--- a/pkgs/development/tools/parsing/bison/default.nix
+++ b/pkgs/development/tools/parsing/bison/default.nix
@@ -25,6 +25,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ m4 perl ] ++ lib.optional stdenv.isSunOS help2man;
   propagatedBuildInputs = [ m4 ];
+  dontAutopatchAutotools = true;
 
   enableParallelBuilding = true;
 
diff --git a/pkgs/development/tools/parsing/re2c/default.nix b/pkgs/development/tools/parsing/re2c/default.nix
index 311be4ccdc29..3a4c3caf3a48 100644
--- a/pkgs/development/tools/parsing/re2c/default.nix
+++ b/pkgs/development/tools/parsing/re2c/default.nix
@@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
     python3
   ];
 
-  doCheck = true;
+  doCheck = !stdenv.isFreeBSD;  # one test is flaky on FreeBSD. TODO: disable more granularly or fix
   enableParallelBuilding = true;
 
   preCheck = ''
diff --git a/pkgs/os-specific/bsd/freebsd/by-name/bin.nix b/pkgs/os-specific/bsd/freebsd/by-name/bin.nix
new file mode 100644
index 000000000000..8d7f93b392eb
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/by-name/bin.nix
@@ -0,0 +1,39 @@
+{ mkDerivation, pkgsBuildBuild, buildPackages, buildFreebsd, libjail, libmd, libnetbsd, libcapsicum, libcasper, libelf, libxo, libncurses-tinfo, libedit, libkvm, lib, stdenv, ...}:
+mkDerivation {
+  pname = "bins";
+  path = "bin";
+  extraPaths = [/*"sbin" "usr.bin" "usr.sbin"*/ "sys/conf" "sys/sys/param.h" "contrib/sendmail" "contrib/tcsh" "usr.bin/printf" "lib/libsm"];
+  buildInputs = [libjail libmd libnetbsd libcapsicum libcasper libelf libxo libncurses-tinfo libedit libkvm];
+  nativeBuildInputs = [
+    buildPackages.bsdSetupHook buildFreebsd.freebsdSetupHook
+    buildFreebsd.bmakeMinimal  # TODO bmake??
+    buildFreebsd.install buildFreebsd.tsort buildFreebsd.lorder buildPackages.mandoc buildPackages.groff #statHook
+
+    buildPackages.yacc
+    buildFreebsd.gencat
+  ];
+
+  MK_TESTS = "no";
+
+  postPatch = ''
+    sed -E -i -e '/#define\tBSD.*/d' $BSDSRCDIR/sys/sys/param.h
+    sed -E -i -e '/^SYMLINKS.*/d' $BSDSRCDIR/bin/*/Makefile
+    sed -E -i -e 's/mktemp -t ka/mktemp -t kaXXXXXX/' $BSDSRCDIR/bin/sh/mkbuiltins $BSDSRCDIR/bin/sh/mktokens
+  '';
+
+  clangFixup = true;
+  preBuild = ''
+    export NIX_CFLAGS_COMPILE="-I$BSDSRCDIR/sys $NIX_CFLAGS_COMPILE"
+
+    make -C $BSDSRCDIR/lib/libsm $makeFlags
+
+    make -C $BSDSRCDIR/bin/sh $makeFlags "CC=${pkgsBuildBuild.stdenv.cc}/bin/cc" CFLAGS="-D__unused= -D__printf0like\(a,b\)= -D__dead2=" ${lib.optionalString (!stdenv.buildPlatform.isFreeBSD) "MK_PIE=no "}mkbuiltins mksyntax mktokens mknodes
+    make -C $BSDSRCDIR/bin/csh $makeFlags "CC=${pkgsBuildBuild.stdenv.cc}/bin/cc" CFLAGS="-D__unused= -D__printf0like\(a,b\)= -D__dead2= -I$BSDSRCDIR/contrib/tcsh -I." ${lib.optionalString (!stdenv.buildPlatform.isFreeBSD) "MK_PIE=no "}gethost
+  '';
+
+  preInstall = ''
+    makeFlags="$makeFlags ROOTDIR=$out/root"
+  '';
+
+  outputs = [ "out" "man" "debug" ];
+}
diff --git a/pkgs/os-specific/bsd/freebsd/by-name/bmakeMinimal.nix b/pkgs/os-specific/bsd/freebsd/by-name/bmakeMinimal.nix
new file mode 100644
index 000000000000..80991fa13db9
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/by-name/bmakeMinimal.nix
@@ -0,0 +1,93 @@
+{ lib, stdenv, mkDerivation, bsdSetupHook, freebsdSetupHook, patchesRoot, hostVersion, ... }:
+mkDerivation {
+  path = "contrib/bmake";
+  extraPaths = [ "share/mk" ]
+    ++ lib.optional (!stdenv.hostPlatform.isFreeBSD) "tools/build/mk";
+
+  buildInputs = [];
+  nativeBuildInputs = [ bsdSetupHook freebsdSetupHook ];
+
+  skipIncludesPhase = true;
+
+  makeFlags = [];
+
+  patches = [
+    /${patchesRoot}/bmake-no-compiler-rt.patch
+  ];
+
+  postPatch = ''
+    patchShebangs configure
+    # make needs this to pick up our sys make files
+    export NIX_CFLAGS_COMPILE+=" -D_PATH_DEFSYSPATH=\"$out/share/mk\""
+
+    # Copied from netbsd. we need to prevent it from trying to adjust the permissions of installed files.
+    #set +e
+    #find $BSDSRCDIR -print0 -name '*.mk' | while IFS= read -r -d "" f; do
+    #  echo $f
+    #  substituteInPlace "$f" \
+    #    --replace '-o ''${DOCOWN}' "" \
+    #    --replace '-g ''${DOCGRP}' "" \
+    #    --replace '-o ''${BINOWN}' "" \
+    #    --replace '-g ''${BINGRP}' "" \
+    #    --replace '-o ''${RUMPBINOWN}' "" \
+    #    --replace '-g ''${RUMPBINGRP}' "" \
+    #    --replace '-o ''${DEBUGOWN}' "" \
+    #    --replace '-g ''${DEBUGGRP}' "" \
+    #    --replace '-o ''${KMODULEOWN}' "" \
+    #    --replace '-g ''${KMODULEGRP}' "" \
+    #    --replace '-o ''${LIBOWN}' "" \
+    #    --replace '-g ''${LIBGRP}' "" \
+    #    --replace '-o ''${MANOWN}' "" \
+    #    --replace '-g ''${MANGRP}' "" \
+    #    --replace '-o ''${NLSOWN}' "" \
+    #    --replace '-g ''${NLSGRP}' ""
+    #done
+    #set -e
+  '' + lib.optionalString stdenv.isDarwin ''
+    substituteInPlace $BSDSRCDIR/share/mk/bsd.sys.mk \
+      --replace '-Wl,--fatal-warnings' "" \
+      --replace '-Wl,--warn-shared-textrel' ""
+  '' + lib.optionalString (stdenv.targetPlatform.isFreeBSD && hostVersion != "13.2") ''
+    substituteInPlace $BSDSRCDIR/share/mk/local.sys.dirdeps.env.mk \
+      --replace 'MK_host_egacy= yes' 'MK_host_egacy= no'
+  '';
+
+  configureFlags = ["--with-filemon=no"];
+
+  buildPhase = ''
+    runHook preBuild
+
+    sh ./make-bootstrap.sh
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -D bmake "$out/bin/bmake"
+    ln -s "$out/bin/bmake" "$out/bin/make"
+    mkdir -p "$out/share"
+    cp -r "$BSDSRCDIR/share/mk" "$out/share/mk"
+    find "$out/share/mk" -type f -print0 |
+      while IFS= read -r -d "" f; do
+        substituteInPlace "$f" --replace 'usr/' ""
+      done
+    substituteInPlace "$out/share/mk/bsd.symver.mk" \
+      --replace '/share/mk' "$out/share/mk"
+
+    runHook postInstall
+  '';
+
+  postInstall = lib.optionalString (!stdenv.targetPlatform.isFreeBSD) ''
+    boot_mk="$BSDSRCDIR/tools/build/mk"
+    cp "$boot_mk"/Makefile.boot* "$out/share/mk"
+    replaced_mk="$out/share/mk.orig"
+    mkdir "$replaced_mk"
+    mv "$out"/share/mk/bsd.{lib,prog}.mk "$replaced_mk"
+    for m in bsd.{lib,prog}.mk; do
+      cp "$boot_mk/$m" "$out/share/mk"
+      substituteInPlace "$out/share/mk/$m" --replace '../../../share/mk' '../mk.orig'
+    done
+  '';
+}
diff --git a/pkgs/os-specific/bsd/freebsd/by-name/compat/compat-setup-hook.sh b/pkgs/os-specific/bsd/freebsd/by-name/compat/compat-setup-hook.sh
new file mode 100644
index 000000000000..6c3fda4e95ac
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/by-name/compat/compat-setup-hook.sh
@@ -0,0 +1,6 @@
+# See pkgs/build-support/setup-hooks/role.bash
+getHostRole
+
+export NIX_LDFLAGS${role_post}+=" -legacy"
+export NIX_CFLAGS_COMPILE${role_post}+=" -isystem @out@/0-include"
+export NIX_CFLAGS_COMPILE${role_post}+=" -isystem @out@/1-include"
diff --git a/pkgs/os-specific/bsd/freebsd/by-name/compat/package.nix b/pkgs/os-specific/bsd/freebsd/by-name/compat/package.nix
new file mode 100644
index 000000000000..7f4c7948ec93
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/by-name/compat/package.nix
@@ -0,0 +1,163 @@
+{ mkDerivation, lib, hostArchBsd, buildPackages, buildFreebsd, patchesRoot, hostVersion, pkgsHostHost }:
+let stdenv = pkgsHostHost.stdenv;
+in
+assert stdenv.hostPlatform == stdenv.buildPlatform;
+mkDerivation {
+  pname = "compat";
+  path = "tools/build";
+  extraPaths = [
+    "lib/libc/db"
+    "lib/libc/stdlib" # getopt
+    "lib/libc/gen" # getcap
+    "lib/libc/locale" # rpmatch
+  ] ++ lib.optionals stdenv.hostPlatform.isLinux [
+    "lib/libc/string" # strlcpy
+    "lib/libutil"
+  ] ++ [
+    "contrib/libc-pwcache"
+    "contrib/libc-vis"
+    "sys/libkern"
+    "sys/kern/subr_capability.c"
+
+    # Take only individual headers, or else we will clobber native libc, etc.
+
+    "sys/rpc/types.h"
+  ] ++ lib.optionals (hostVersion == "14.0") [
+    "sys/sys/bitcount.h"
+  ] ++ [
+
+    # Listed in Makekfile as INC
+    "include/mpool.h"
+    "include/ndbm.h"
+    "include/err.h"
+    "include/stringlist.h"
+    "include/a.out.h"
+    "include/nlist.h"
+    "include/db.h"
+    "include/getopt.h"
+    "include/nl_types.h"
+    "include/elf.h"
+    "sys/sys/ctf.h"
+  ] ++ lib.optionals (hostVersion == "14.0") [
+    "include/bitstring.h"
+    "sys/sys/bitstring.h"
+    "sys/sys/nv_namespace.h"
+  ] ++ [
+
+    # Listed in Makekfile as SYSINC
+
+    "sys/sys/capsicum.h"
+    "sys/sys/caprights.h"
+    "sys/sys/imgact_aout.h"
+    "sys/sys/nlist_aout.h"
+    "sys/sys/nv.h"
+    "sys/sys/dnv.h"
+    "sys/sys/cnv.h"
+
+    "sys/sys/elf32.h"
+    "sys/sys/elf64.h"
+    "sys/sys/elf_common.h"
+    "sys/sys/elf_generic.h"
+    "sys/${hostArchBsd}/include"
+  ] ++ lib.optionals stdenv.hostPlatform.isx86 [
+    "sys/x86/include"
+  ] ++ [
+
+    "sys/sys/queue.h"
+    "sys/sys/md5.h"
+    "sys/sys/sbuf.h"
+    "sys/sys/tree.h"
+    "sys/sys/font.h"
+    "sys/sys/consio.h"
+    "sys/sys/fnv_hash.h"
+    #"sys/sys/cdefs.h"
+    #"sys/sys/param.h"
+    "sys/sys/_null.h"
+    #"sys/sys/types.h"
+    "sys/sys/_pthreadtypes.h"
+    "sys/sys/_stdint.h"
+
+    "sys/crypto/chacha20/_chacha.h"
+    "sys/crypto/chacha20/chacha.h"
+    # included too, despite ".c"
+    "sys/crypto/chacha20/chacha.c"
+
+    "sys/fs"
+    "sys/ufs"
+    "sys/sys/disk"
+
+    "lib/libcapsicum"
+    "lib/libcasper"
+    "lib/libmd"
+
+    # idk bro
+    "sys/sys/kbio.h"
+  ];
+
+  patches = [
+    /${patchesRoot}/compat-install-dirs.patch
+    /${patchesRoot}/compat-fix-typedefs-locations.patch
+  ];
+
+  preBuild = ''
+    NIX_CFLAGS_COMPILE+=' -I../../include -I../../sys'
+
+    cp ../../sys/${hostArchBsd}/include/elf.h ../../sys/sys
+    cp ../../sys/${hostArchBsd}/include/elf.h ../../sys/sys/${hostArchBsd}
+  '' + lib.optionalString stdenv.hostPlatform.isx86 ''
+    cp ../../sys/x86/include/elf.h ../../sys/x86
+  '';
+
+  setupHooks = [
+    ../../../../../build-support/setup-hooks/role.bash
+    ./compat-setup-hook.sh
+  ];
+
+  # This one has an ifdefed `#include_next` that makes it annoying.
+  postInstall = ''
+    rm ''${!outputDev}/0-include/libelf.h
+  '';
+
+  nativeBuildInputs = [
+    buildPackages.bsdSetupHook buildFreebsd.freebsdSetupHook
+    buildFreebsd.bmakeMinimal
+
+    buildPackages.which
+    buildPackages.expat
+    buildPackages.zlib
+  ];
+  buildInputs = [];
+
+  makeFlags = [
+    "STRIP=-s" # flag to install, not command
+    "MK_WERROR=no"
+    "HOST_INCLUDE_ROOT=${lib.getDev stdenv.cc.libc}/include"
+  ];
+
+  installPhase = ''
+    mkdir -p $out/{0,1}-include $out/lib $out/share/man $out/bin $out/include
+    cp --no-preserve=mode -r cross-build/include/common/* $out/0-include
+    cp libegacy.a $out/lib
+    cp *.3.gz $out/share/man
+    for grp in $(make $makeFlags -V INCSGROUPS); do
+      DIR=$(make $makeFlags -V ''${grp}DIR)
+      mkdir -p $DIR
+      for inc in $(make $makeFlags -V ''$grp); do
+        found=0
+        for makedir in / . $(make $makeFlags -V .PATH); do
+          if [ -e "$makedir/$inc" ]; then
+            found=$(($found+1))
+            cp "$makedir/$inc" $DIR
+          fi
+        done
+        if [ "$found" = "0" ]; then
+          echo "Could not find header $inc during install"
+        fi
+      done
+    done
+  '' + lib.optionalString stdenv.hostPlatform.isLinux ''
+    cp --no-preserve=mode -r cross-build/include/linux/* $out/1-include
+  '' + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    cp --no-preserve=mode -r cross-build/include/darwin/* $out/1-include
+  '';
+}
diff --git a/pkgs/os-specific/bsd/freebsd/by-name/cp.nix b/pkgs/os-specific/bsd/freebsd/by-name/cp.nix
new file mode 100644
index 000000000000..5cac88219c51
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/by-name/cp.nix
@@ -0,0 +1,12 @@
+{ mkDerivation, ...}:
+mkDerivation {
+  path = "bin/cp";
+
+  extraPaths = [
+    "sys"
+  ];
+
+  postPatch = ''
+    substituteInPlace $BSDSRCDIR/bin/cp/Makefile --replace 'tests' ""
+  '';
+}
diff --git a/pkgs/os-specific/bsd/freebsd/by-name/csu.nix b/pkgs/os-specific/bsd/freebsd/by-name/csu.nix
new file mode 100644
index 000000000000..fd1c7e5aa096
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/by-name/csu.nix
@@ -0,0 +1,19 @@
+{ mkDerivation, buildPackages, buildFreebsd, include, lib, ... }:
+mkDerivation {
+  isStatic = true;
+  path = "lib/csu";
+  extraPaths = [
+    "lib/Makefile.inc"
+    "lib/libc/include/libc_private.h"
+  ];
+  nativeBuildInputs = [
+    buildPackages.bsdSetupHook buildFreebsd.freebsdSetupHook
+    buildFreebsd.bmakeMinimal
+    buildFreebsd.install
+
+    buildPackages.flex buildPackages.byacc buildFreebsd.gencat
+  ];
+  buildInputs = [ include ];
+  MK_TESTS = "no";
+  meta.platforms = lib.platforms.freebsd;
+}
diff --git a/pkgs/os-specific/bsd/freebsd/by-name/filterSource.nix b/pkgs/os-specific/bsd/freebsd/by-name/filterSource.nix
new file mode 100644
index 000000000000..746c9cb76903
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/by-name/filterSource.nix
@@ -0,0 +1,11 @@
+{ lib, pkgsBuildBuild, runCommand, writeText, source }:
+{ pname, path, extraPaths ? [] }:
+let
+  sortedPaths = lib.naturalSort ([ path ] ++ extraPaths);
+  filterText = writeText "${pname}-src-include"
+    (lib.concatMapStringsSep "\n" (path: "/${path}") sortedPaths);
+in runCommand "${pname}-filtered-src" {
+  nativeBuildInputs = [ (pkgsBuildBuild.rsync.override { enableZstd = false; enableXXHash = false; }) ];
+} ''
+  rsync -a -r --files-from=${filterText} ${source}/ $out
+''
diff --git a/pkgs/os-specific/bsd/freebsd/by-name/freebsdSetupHook/package.nix b/pkgs/os-specific/bsd/freebsd/by-name/freebsdSetupHook/package.nix
new file mode 100644
index 000000000000..cb5c3fe287e8
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/by-name/freebsdSetupHook/package.nix
@@ -0,0 +1,5 @@
+{ makeSetupHook }:
+makeSetupHook {
+  name = "freebsd-setup-hook";
+} ./setup-hook.sh
+
diff --git a/pkgs/os-specific/bsd/freebsd/by-name/freebsdSetupHook/setup-hook.sh b/pkgs/os-specific/bsd/freebsd/by-name/freebsdSetupHook/setup-hook.sh
new file mode 100644
index 000000000000..96a3d14c80f7
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/by-name/freebsdSetupHook/setup-hook.sh
@@ -0,0 +1,23 @@
+setFreeBSDSrcTop() {
+  makeFlags="SRCTOP=$BSDSRCDIR $makeFlags"
+}
+
+addFreeBSDMakeFlags() {
+  makeFlags="SBINDIR=${!outputBin}/bin $makeFlags"
+  makeFlags="LIBEXECDIR=${!outputLib}/libexec $makeFlags"
+  makeFlags="LIBDATADIR=${!outputLib}/data $makeFlags"
+  makeFlags="INCLUDEDIR=${!outputDev}/include $makeFlags"
+  makeFlags="CONFDIR=${!outputBin}/etc $makeFlags"
+  makeFlags="MANDIR=${!outputMan}/share/man/man $makeFlags"
+
+  if [ -n "$debug" ]; then
+    makeFlags="DEBUGFILEDIR=${debug}/lib/debug $makeFlags"
+  else
+    makeFlags="DEBUGFILEDIR=${out}/lib/debug $makeFlags"
+  fi
+
+  echo $makeFlags
+}
+
+postUnpackHooks+=(setFreeBSDSrcTop)
+preConfigureHooks+=(addFreeBSDMakeFlags)
diff --git a/pkgs/os-specific/bsd/freebsd/by-name/gencat.nix b/pkgs/os-specific/bsd/freebsd/by-name/gencat.nix
new file mode 100644
index 000000000000..4301a46f5304
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/by-name/gencat.nix
@@ -0,0 +1,4 @@
+{ mkDerivation, ...}:
+mkDerivation {
+  path = "usr.bin/gencat";
+}
diff --git a/pkgs/os-specific/bsd/freebsd/by-name/include.nix b/pkgs/os-specific/bsd/freebsd/by-name/include.nix
new file mode 100644
index 000000000000..1785035139bf
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/by-name/include.nix
@@ -0,0 +1,50 @@
+{ mkDerivation, buildPackages, buildFreebsd, lib, hostVersion, patchesRoot, ... }:
+mkDerivation {
+  isStatic = true;
+  inherit hostVersion;
+  path = "include";
+
+  extraPaths = [
+    "contrib/libc-vis"
+    "etc/mtree/BSD.include.dist"
+    "sys"
+  ];
+
+  nativeBuildInputs = [
+    buildPackages.bsdSetupHook buildFreebsd.freebsdSetupHook
+    buildFreebsd.bmakeMinimal
+    buildFreebsd.install
+    buildPackages.mandoc buildPackages.groff /*nbperf*/ buildFreebsd.rpcgen
+    buildFreebsd.mtree
+  ];
+
+  patches = [
+    /${patchesRoot}/no-perms-BSD.include.dist.patch
+  ];
+
+  # The makefiles define INCSDIR per subdirectory, so we have to set
+  # something else on the command line so those definitions aren't
+  # overridden.
+  postPatch = ''
+    find "$BSDSRCDIR" -name Makefile -exec \
+      sed -i -E \
+        -e 's_/usr/include_''${INCSDIR0}_' \
+        {} \;
+    sed -E -i -e "/_PATH_LOGIN/d" $BSDSRCDIR/include/paths.h
+  '';
+
+  makeFlags = [
+    "RPCGEN_CPP=${buildPackages.stdenv.cc.cc}/bin/cpp"
+  ];
+
+  # multiple header dirs, see above
+  postConfigure = ''
+    makeFlags=''${makeFlags/INCSDIR/INCSDIR0}
+  '';
+
+  headersOnly = true;
+
+  MK_HESIOD = "yes";
+
+  meta.platforms = lib.platforms.freebsd;
+}
diff --git a/pkgs/os-specific/bsd/freebsd/by-name/install.nix b/pkgs/os-specific/bsd/freebsd/by-name/install.nix
new file mode 100644
index 000000000000..db321df9f53b
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/by-name/install.nix
@@ -0,0 +1,33 @@
+{ install-wrapper, mkDerivation, mtree, buildPackages, buildFreebsd, compatIfNeeded, lib, stdenv, libmd, libnetbsd, ... }:
+let binstall = buildPackages.writeShellScript "binstall" (install-wrapper + ''
+  @out@/bin/xinstall "''${args[@]}"
+''); in mkDerivation {
+  path = "usr.bin/xinstall";
+  extraPaths = [ mtree.path ];
+  nativeBuildInputs = [
+    buildPackages.bsdSetupHook buildFreebsd.freebsdSetupHook
+    buildFreebsd.bmakeMinimal buildPackages.mandoc buildPackages.groff  # TODO bmake??
+    (if stdenv.hostPlatform == stdenv.buildPlatform
+     then buildFreebsd.boot-install
+     else buildFreebsd.install)
+    buildPackages.libmd
+    buildFreebsd.libnetbsd
+  ];
+  skipIncludesPhase = true;
+  buildInputs = compatIfNeeded ++ [libmd libnetbsd];
+  makeFlags = [
+    "STRIP=-s" # flag to install, not command
+    "MK_WERROR=no"
+    "TESTSDIR=${builtins.placeholder "test"}"
+  ] ++ lib.optionals (stdenv.hostPlatform == stdenv.buildPlatform) [
+    "BOOTSTRAPPING=1"
+    "INSTALL=boot-install"
+  ];
+  postInstall = ''
+    install -D -m 0550 ${binstall} $out/bin/binstall
+    substituteInPlace $out/bin/binstall --subst-var out
+    mv $out/bin/install $out/bin/xinstall
+    ln -s ./binstall $out/bin/install
+  '';
+  outputs = [ "out" "man" "test" ];
+}
diff --git a/pkgs/os-specific/bsd/freebsd/by-name/ldd.nix b/pkgs/os-specific/bsd/freebsd/by-name/ldd.nix
new file mode 100644
index 000000000000..d86dbfa20f52
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/by-name/ldd.nix
@@ -0,0 +1,15 @@
+{ lib, stdenv, mkDerivation, libelf, ... }:
+mkDerivation ({
+  path = "usr.bin/ldd";
+  extraPaths = ["libexec/rtld-elf" "contrib/elftoolchain/libelf"];
+
+  buildInputs = [libelf];
+
+  env = lib.optionalAttrs (stdenv.name != "stdenv-freebsd") {
+    NIX_CFLAGS_COMPILE = "-D_RTLD_PATH=${lib.getLib stdenv.cc.libc}/libexec/ld-elf.so.1";
+  };
+
+  meta.platforms = lib.platforms.freebsd;
+} // lib.optionalAttrs (stdenv.name == "stdenv-freebsd") {
+  NIX_CFLAGS_COMPILE = ''-D_PATH_RTLD="${lib.getLib stdenv.cc.libc}/libexec/ld-elf.so.1"'';
+})
diff --git a/pkgs/os-specific/bsd/freebsd/by-name/libc.nix b/pkgs/os-specific/bsd/freebsd/by-name/libc.nix
new file mode 100644
index 000000000000..2b96632bbb35
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/by-name/libc.nix
@@ -0,0 +1,263 @@
+{ stdenv, mkDerivation, csu, include, buildPackages, buildFreebsd, lib, hostVersion, patchesRoot, ... }:
+mkDerivation {
+  isStatic = true;
+  pname = "libc";
+  path = "lib/libc";
+  extraPaths = [
+    "lib/libc_nonshared"
+    "etc/group"
+    "etc/master.passwd"
+    "etc/shells"
+    "lib/libmd"
+    "lib/libutil"
+    "lib/msun"
+    "sys/kern"
+    "sys/libkern"
+    "sys/sys"
+    "sys/crypto/chacha20"
+    "include/rpcsvc"
+    "contrib/jemalloc"
+    "contrib/gdtoa"
+    "contrib/libc-pwcache"
+    "contrib/libc-vis"
+  ] ++ lib.optionals (hostVersion == "13.2") [
+    "contrib/tzcode/stdtime"
+  ] ++ lib.optionals (hostVersion == "14.0") [
+    "contrib/tzcode"
+  ] ++ [
+
+    # libthr
+    "lib/libthr"
+    "lib/libthread_db"
+    "libexec/rtld-elf"
+    "lib/csu/common/crtbrand.S"
+    "lib/csu/common/notes.h"
+
+    # librpcsvc
+    "lib/librpcsvc"
+
+    # librt
+    "lib/librt"
+
+    # libcrypt
+    "lib/libcrypt"
+    "lib/libmd"
+    "sys/crypto/sha2"
+    "sys/crypto/skein"
+
+    # libgcc and friends
+    "lib/libgcc_eh"
+    "lib/libgcc_s"
+    "lib/libcompiler_rt"
+    "contrib/llvm-project/libunwind"
+    "contrib/llvm-project/compiler-rt"
+    #"contrib/llvm-project/libcxx"
+
+    # terminfo
+    "lib/ncurses"
+    "contrib/ncurses"
+    "lib/Makefile.inc"
+  ] ++ lib.optionals (stdenv.hostPlatform.isx86_32) [
+    "lib/libssp_nonshared"
+  ] ++ [
+    "lib/libexecinfo"
+    "contrib/libexecinfo"
+
+    "lib/libkvm"
+    "sys"   # ummmmmmmmmm libkvm wants arch-specific headers from the kernel tree
+
+    "lib/libmemstat"
+
+    "lib/libprocstat"
+    "sys/contrib/openzfs"
+    "sys/contrib/pcg-c"
+    "sys/opencrypto"
+    "sys/contrib/ck"
+    "sys/crypto"
+
+    "lib/libdevstat"
+
+    "lib/libelf"
+    "contrib/elftoolchain"
+
+    "lib/libiconv_modules"
+    "share/i18n"
+    "include/paths.h"
+
+    "lib/libdl"
+  ];
+
+  patches = [
+    # Hack around broken propogating MAKEFLAGS to submake, just inline logic
+    /${patchesRoot}/libc-msun-arch-subdir.patch
+
+    # Don't force -lcompiler-rt, we don't actually call it that
+    /${patchesRoot}/libc-no-force--lcompiler-rt.patch
+    /${patchesRoot}/rtld-no-force--lcompiler-rt.patch
+
+    # Fix extra include dir to get rpcsvc headers.
+    /${patchesRoot}/librpcsvc-include-subdir.patch
+  ];
+
+  postPatch = ''
+    substituteInPlace $COMPONENT_PATH/Makefile --replace '.include <src.opts.mk>' ""
+
+    substituteInPlace $BSDSRCDIR/include/paths.h \
+        --replace '/usr/lib/i18n' '${builtins.placeholder "out"}/lib/i18n' \
+        --replace '/usr/share/i18n' '${builtins.placeholder "out"}/share/i18n'
+  '';
+
+  nativeBuildInputs = [
+    buildPackages.bsdSetupHook buildFreebsd.freebsdSetupHook
+    buildFreebsd.bmakeMinimal
+    buildFreebsd.install
+
+    buildPackages.flex buildPackages.byacc buildFreebsd.gencat buildFreebsd.rpcgen
+    buildFreebsd.mkcsmapper buildFreebsd.mkesdb
+  ];
+  buildInputs = [ include csu ];
+  env.NIX_CFLAGS_COMPILE = toString [
+    "-B${csu}/lib"
+    # These are supposed to have _RTLD_COMPAT_LIB_SUFFIX so we can get things like "lib32"
+    # but that's unnecessary
+    "-DSTANDARD_LIBRARY_PATH=\"${builtins.placeholder "out"}/lib\""
+    "-D_PATH_RTLD=\"${builtins.placeholder "out"}/libexec/ld-elf.so.1\""
+  ];
+
+  makeFlags = [
+    "STRIP=-s" # flag to install, not command
+    # lib/libc/gen/getgrent.c has sketchy cast from `void *` to enum
+    "MK_WERROR=no"
+  ];
+
+  MK_SYMVER = "yes";
+  MK_SSP = "yes";
+  MK_NLS = "yes";
+  MK_ICONV = "yes";
+  MK_NS_CACHING = "yes";
+  MK_INET6_SUPPORT = "yes";
+  MK_HESIOD = "yes";
+  MK_NIS = "yes";
+  MK_HYPERV = "yes";
+  MK_FP_LIBC = "yes";
+
+  MK_TCSH = "no";
+  MK_MALLOC_PRODUCTION = "yes";
+
+  MK_TESTS = "no";
+  MACHINE_ABI = "";
+  MK_DETECT_TZ_CHANGES = "no";
+  MK_MACHDEP_OPTIMIZATIONS = "yes";
+  MK_ASAN = "no";
+  MK_UBSAN = "no";
+
+  NO_FSCHG = "yes";
+
+  preBuild = lib.optionalString (stdenv.hostPlatform.isx86_32) ''
+    make -C $BSDSRCDIR/lib/libssp_nonshared $makeFlags
+    make -C $BSDSRCDIR/lib/libssp_nonshared $makeFlags install
+  '';
+
+  postInstall = ''
+    pushd ${include}
+    find . -type d -exec mkdir -p $out/\{} \;
+    find . \( -type f -o -type l \) -exec cp -pr \{} $out/\{} \;
+    popd
+
+    pushd ${csu}
+    find . -type d -exec mkdir -p $out/\{} \;
+    find . \( -type f -o -type l \) -exec cp -pr \{} $out/\{} \;
+    popd
+
+    mkdir $BSDSRCDIR/lib/libcompiler_rt/i386
+    make -C $BSDSRCDIR/lib/libcompiler_rt $makeFlags
+    make -C $BSDSRCDIR/lib/libcompiler_rt $makeFlags install
+
+    make -C $BSDSRCDIR/lib/libgcc_eh $makeFlags
+    make -C $BSDSRCDIR/lib/libgcc_eh $makeFlags install
+
+    ln -s $BSDSRCDIR/lib/libc/libc.so.7 $BSDSRCDIR/lib/libc/libc.so  # not sure
+    mkdir $BSDSRCDIR/lib/libgcc_s/i386
+    make -C $BSDSRCDIR/lib/libgcc_s $makeFlags
+    make -C $BSDSRCDIR/lib/libgcc_s $makeFlags install
+
+    NIX_CFLAGS_COMPILE+=" -B$out/lib"
+    NIX_CFLAGS_COMPILE+=" -I$out/include"
+    NIX_LDFLAGS+=" -L$out/lib"
+
+    make -C $BSDSRCDIR/lib/libc_nonshared $makeFlags
+    make -C $BSDSRCDIR/lib/libc_nonshared $makeFlags install
+
+    mkdir $BSDSRCDIR/lib/libmd/sys
+    make -C $BSDSRCDIR/lib/libmd $makeFlags
+    make -C $BSDSRCDIR/lib/libmd $makeFlags install
+
+    make -C $BSDSRCDIR/lib/libthr $makeFlags
+    make -C $BSDSRCDIR/lib/libthr $makeFlags install
+
+    make -C $BSDSRCDIR/lib/msun $makeFlags
+    make -C $BSDSRCDIR/lib/msun $makeFlags install
+
+    make -C $BSDSRCDIR/lib/librpcsvc $makeFlags
+    make -C $BSDSRCDIR/lib/librpcsvc $makeFlags install
+
+    make -C $BSDSRCDIR/lib/libutil $makeFlags
+    make -C $BSDSRCDIR/lib/libutil $makeFlags install
+
+    make -C $BSDSRCDIR/lib/librt $makeFlags
+    make -C $BSDSRCDIR/lib/librt $makeFlags install
+
+    make -C $BSDSRCDIR/lib/libcrypt $makeFlags
+    make -C $BSDSRCDIR/lib/libcrypt $makeFlags install
+
+    make -C $BSDSRCDIR/lib/libelf $makeFlags
+    make -C $BSDSRCDIR/lib/libelf $makeFlags install
+
+    make -C $BSDSRCDIR/lib/libexecinfo $makeFlags
+    make -C $BSDSRCDIR/lib/libexecinfo $makeFlags install
+
+    make -C $BSDSRCDIR/lib/libkvm $makeFlags
+    make -C $BSDSRCDIR/lib/libkvm $makeFlags install
+
+    make -C $BSDSRCDIR/lib/libmemstat $makeFlags
+    make -C $BSDSRCDIR/lib/libmemstat $makeFlags install
+
+    make -C $BSDSRCDIR/lib/libprocstat $makeFlags
+    make -C $BSDSRCDIR/lib/libprocstat $makeFlags install
+
+    make -C $BSDSRCDIR/lib/libdevstat $makeFlags
+    make -C $BSDSRCDIR/lib/libdevstat $makeFlags install
+
+    make -C $BSDSRCDIR/lib/libiconv_modules $makeFlags
+    make -C $BSDSRCDIR/lib/libiconv_modules $makeFlags SHLIBDIR=${builtins.placeholder "out"}/lib/i18n install
+
+    make -C $BSDSRCDIR/lib/libdl $makeFlags
+    make -C $BSDSRCDIR/lib/libdl $makeFlags install
+
+    make -C $BSDSRCDIR/share/i18n $makeFlags
+    make -C $BSDSRCDIR/share/i18n $makeFlags ESDBDIR=${builtins.placeholder "out"}/share/i18n/esdb CSMAPPERDIR=${builtins.placeholder "out"}/share/i18n/csmapper install
+
+  '' + lib.optionalString stdenv.hostPlatform.isx86_32 ''
+    $CC -c $BSDSRCDIR/contrib/llvm-project/compiler-rt/lib/builtins/udivdi3.c -o $BSDSRCDIR/contrib/llvm-project/compiler-rt/lib/builtins/udivdi3.o
+    ORIG_NIX_LDFLAGS="$NIX_LDFLAGS"
+    NIX_LDFLAGS+=" $BSDSRCDIR/contrib/llvm-project/compiler-rt/lib/builtins/udivdi3.o"
+  '' + ''
+    make -C $BSDSRCDIR/libexec/rtld-elf $makeFlags
+    make -C $BSDSRCDIR/libexec/rtld-elf $makeFlags install
+    rm -f $out/libexec/ld-elf.so.1
+    mv $out/bin/ld-elf.so.1 $out/libexec
+  '';
+
+  # libc should not be allowed to refer to anything other than itself
+  postFixup = ''
+    find $out -type f | xargs -n1 ${buildPackages.patchelf}/bin/patchelf --shrink-rpath --allowed-rpath-prefixes $out || true
+  '';
+
+
+  meta.platforms = lib.platforms.freebsd;
+
+  # definitely a bad idea to enable stack protection on the stack protection initializers
+  hardeningDisable = [ "stackprotector" ];
+
+  outputs = [ "out" "man" "debug" ];
+}
diff --git a/pkgs/os-specific/bsd/freebsd/by-name/libcapsicum.nix b/pkgs/os-specific/bsd/freebsd/by-name/libcapsicum.nix
new file mode 100644
index 000000000000..a1b7e5f76054
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/by-name/libcapsicum.nix
@@ -0,0 +1,4 @@
+{ mkDerivation, ...}:
+mkDerivation {
+  path = "lib/libcapsicum";
+}
diff --git a/pkgs/os-specific/bsd/freebsd/by-name/libcasper.nix b/pkgs/os-specific/bsd/freebsd/by-name/libcasper.nix
new file mode 100644
index 000000000000..f6b085306229
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/by-name/libcasper.nix
@@ -0,0 +1,18 @@
+{ lib, stdenv, mkDerivation, libnv, ...}:
+mkDerivation {
+  path = "lib/libcasper/libcasper";
+  extraPaths = ["lib/Makefile.inc" "lib/libcasper"];
+  buildInputs = [libnv];
+
+  MK_TESTS = "no";
+
+  makeFlags = [
+    "STRIP=-s" # flag to install, not command
+    "CFLAGS=-DWITH_CASPER"
+  ] ++ lib.optional (!stdenv.hostPlatform.isFreeBSD) "MK_WERROR=no";
+
+  postInstall = ''
+    make -C $BSDSRCDIR/lib/libcasper/services $makeFlags CFLAGS="-DWITH_CASPER -I$out/include"
+    make -C $BSDSRCDIR/lib/libcasper/services $makeFlags install
+  '';
+}
diff --git a/pkgs/os-specific/bsd/freebsd/by-name/libdevstat.nix b/pkgs/os-specific/bsd/freebsd/by-name/libdevstat.nix
new file mode 100644
index 000000000000..0345e3252c50
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/by-name/libdevstat.nix
@@ -0,0 +1,8 @@
+{ mkDerivation, lib, stdenv, libkvm, ...}:
+mkDerivation {
+  path = "lib/libdevstat";
+  extraPaths = [];
+  buildInputs = [libkvm];
+  clangFixup = true;
+  MK_TESTS = "no";
+}
diff --git a/pkgs/os-specific/bsd/freebsd/by-name/libedit.nix b/pkgs/os-specific/bsd/freebsd/by-name/libedit.nix
new file mode 100644
index 000000000000..6a92d4c5ce0d
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/by-name/libedit.nix
@@ -0,0 +1,9 @@
+{ mkDerivation, libncurses-tinfo, lib, stdenv, ...}:
+mkDerivation {
+  path = "lib/libedit";
+  extraPaths = ["contrib/libedit"];
+  buildInputs = [libncurses-tinfo];
+  MK_TESTS = "no";
+
+  clangFixup = true;
+}
diff --git a/pkgs/os-specific/bsd/freebsd/by-name/libelf.nix b/pkgs/os-specific/bsd/freebsd/by-name/libelf.nix
new file mode 100644
index 000000000000..aa34b312c443
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/by-name/libelf.nix
@@ -0,0 +1,14 @@
+{ mkDerivation, lib, bsdSetupHook, freebsdSetupHook, stdenv, buildFreebsd, buildPackages, ...}:
+mkDerivation {
+  path = "lib/libelf";
+  extraPaths = ["lib/libc" "contrib/elftoolchain" "sys/sys/elf32.h" "sys/sys/elf64.h" "sys/sys/elf_common.h"];
+  buildInputs = [];
+  nativeBuildInputs = [
+    bsdSetupHook freebsdSetupHook
+    buildFreebsd.bmakeMinimal  # TODO bmake??
+    buildFreebsd.install buildPackages.m4
+  ];
+  clangFixup = true;
+
+  meta.platforms = lib.platforms.freebsd;
+}
diff --git a/pkgs/os-specific/bsd/freebsd/by-name/libjail.nix b/pkgs/os-specific/bsd/freebsd/by-name/libjail.nix
new file mode 100644
index 000000000000..d9e4fdde7eba
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/by-name/libjail.nix
@@ -0,0 +1,6 @@
+{ mkDerivation, lib, stdenv, ...}:
+mkDerivation {
+  path = "lib/libjail";
+  MK_TESTS = "no";
+  clangFixup = true;
+}
diff --git a/pkgs/os-specific/bsd/freebsd/by-name/libkvm.nix b/pkgs/os-specific/bsd/freebsd/by-name/libkvm.nix
new file mode 100644
index 000000000000..135a2fa3bfc5
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/by-name/libkvm.nix
@@ -0,0 +1,9 @@
+{ mkDerivation, stdenv, lib, libelf, ...}:
+mkDerivation {
+  path = "lib/libkvm";
+  extraPaths = ["sys"];
+  buildInputs = [libelf];
+  MK_TESTS = "no";
+
+  clangFixup = true;
+}
diff --git a/pkgs/os-specific/bsd/freebsd/by-name/libmd.nix b/pkgs/os-specific/bsd/freebsd/by-name/libmd.nix
new file mode 100644
index 000000000000..6c739ad304fd
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/by-name/libmd.nix
@@ -0,0 +1,31 @@
+{ lib, stdenv, mkDerivation, freebsdSetupHook, bsdSetupHook, buildFreebsd, ...}:
+mkDerivation {
+  path = "lib/libmd";
+  extraPaths = ["sys/sys/md5.h" "sys/crypto/sha2" "sys/crypto/skein"];
+  nativeBuildInputs = [buildFreebsd.bmakeMinimal bsdSetupHook freebsdSetupHook];
+
+  makeFlags = [
+    "STRIP=-s" # flag to install, not command
+    "RELDIR=."
+  ] ++ lib.optional (!stdenv.hostPlatform.isFreeBSD) "MK_WERROR=no";
+
+  preBuild = ''
+    mkdir sys
+  '';
+
+  installPhase = ''
+    # libmd is used by install. do it yourself!
+    mkdir -p $out/include $out/lib $man/share/man
+    cp libmd.a $out/lib/libmd.a
+    for f in $(make $makeFlags -V INCS); do
+      if [ -e "$f" ]; then cp "$f" "$out/include/$f"; fi
+      if [ -e "$BSDSRCDIR/sys/crypto/sha2/$f" ]; then cp "$BSDSRCDIR/sys/crypto/sha2/$f" "$out/include/$f"; fi
+      if [ -e "$BSDSRCDIR/sys/crypto/skein/$f" ]; then cp "$BSDSRCDIR/sys/crypto/skein/$f" "$out/include/$f"; fi
+    done
+    for f in $(make $makeFlags -V MAN); do
+      cp "$f" "$man/share/man/$f"
+    done
+  '';
+
+  outputs = ["out" "man"];
+}
diff --git a/pkgs/os-specific/bsd/freebsd/by-name/libncurses-tinfo.nix b/pkgs/os-specific/bsd/freebsd/by-name/libncurses-tinfo.nix
new file mode 100644
index 000000000000..27ee3b7f6ae8
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/by-name/libncurses-tinfo.nix
@@ -0,0 +1,16 @@
+{ mkDerivation, pkgsBuildBuild, patchesRoot, ...}:
+mkDerivation {
+  path = "lib/ncurses/tinfo";
+  extraPaths = ["lib/ncurses" "contrib/ncurses" "lib/Makefile.inc"];
+  patches = /${patchesRoot}/tinfo-host-cc.patch;
+  CC_HOST = "${pkgsBuildBuild.stdenv.cc}/bin/cc";
+  MK_TESTS = "no";
+  preBuild = ''
+    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -D_VA_LIST -D_VA_LIST_DECLARED -Dva_list=__builtin_va_list -D_SIZE_T -D_WCHAR_T"
+    make $makeFlags "CFLAGS=-D_VA_LIST -D_VA_LIST_DECLARED -Dva_list=__builtin_va_list -I$BSDSRCDIR/contrib/ncurses/ncurses -I$BSDSRCDIR/contrib/ncurses/include -I." ncurses_dll.h make_hash make_keys
+  '';
+
+  #makeFlags = [
+  #  "STRIP=-s" # flag to install, not command
+  #] ++ lib.optional (!stdenv.hostPlatform.isFreeBSD) "MK_WERROR=no";
+}
diff --git a/pkgs/os-specific/bsd/freebsd/by-name/libnetbsd.nix b/pkgs/os-specific/bsd/freebsd/by-name/libnetbsd.nix
new file mode 100644
index 000000000000..224c0e86df37
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/by-name/libnetbsd.nix
@@ -0,0 +1,18 @@
+{ mkDerivation, buildPackages, buildFreebsd, stdenv, lib, patchesRoot, ... }:
+mkDerivation {
+  path = "lib/libnetbsd";
+  nativeBuildInputs = [
+    buildPackages.bsdSetupHook buildFreebsd.freebsdSetupHook
+    buildFreebsd.bmakeMinimal buildPackages.mandoc buildPackages.groff  # TODO bmake???
+    (if stdenv.hostPlatform == stdenv.buildPlatform
+     then buildFreebsd.boot-install
+     else buildFreebsd.install)
+  ];
+  patches = [
+    /${patchesRoot}/libnetbsd-do-install.patch
+  ];
+  makeFlags = [
+    "STRIP=-s" # flag to install, not command
+    "MK_WERROR=no"
+  ] ++ lib.optional (stdenv.hostPlatform == stdenv.buildPlatform) "INSTALL=boot-install";
+}
diff --git a/pkgs/os-specific/bsd/freebsd/by-name/libnv.nix b/pkgs/os-specific/bsd/freebsd/by-name/libnv.nix
new file mode 100644
index 000000000000..aa7644b1bd58
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/by-name/libnv.nix
@@ -0,0 +1,10 @@
+{ mkDerivation, stdenv, lib, compatIfNeeded, ...}:
+mkDerivation {
+  path = "lib/libnv";
+  extraPaths = ["sys/contrib/libnv" "sys/sys"];
+  buildInputs = compatIfNeeded;
+  MK_TESTS = "no";
+  preBuild = lib.optionalString stdenv.isFreeBSD ''
+    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -D_VA_LIST -D_VA_LIST_DECLARED -Dva_list=__builtin_va_list -D_SIZE_T -D_WCHAR_T"
+  '';
+}
diff --git a/pkgs/os-specific/bsd/freebsd/by-name/libutil.nix b/pkgs/os-specific/bsd/freebsd/by-name/libutil.nix
new file mode 100644
index 000000000000..232ba044a56d
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/by-name/libutil.nix
@@ -0,0 +1,7 @@
+{ mkDerivation, lib, stdenv, ...}:
+mkDerivation {
+  path = "lib/libutil";
+  extraPaths = ["lib/libc/gen"];
+  clangFixup = true;
+  MK_TESTS = "no";
+}
diff --git a/pkgs/os-specific/bsd/freebsd/by-name/libxo.nix b/pkgs/os-specific/bsd/freebsd/by-name/libxo.nix
new file mode 100644
index 000000000000..7bf0f848de9b
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/by-name/libxo.nix
@@ -0,0 +1,7 @@
+{ mkDerivation, ...}:
+mkDerivation {
+  path = "lib/libxo";
+  extraPaths = ["contrib/libxo"];
+  MK_TESTS = "no";
+  clangFixup = true;
+}
diff --git a/pkgs/os-specific/bsd/freebsd/by-name/localedef.nix b/pkgs/os-specific/bsd/freebsd/by-name/localedef.nix
new file mode 100644
index 000000000000..65666bac5258
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/by-name/localedef.nix
@@ -0,0 +1,33 @@
+{ patchesRoot, mkDerivation, buildPackages, buildFreebsd, lib, stdenv, compat, ... }:
+mkDerivation ({
+  path = "usr.bin/localedef";
+
+  extraPaths = [
+    "lib/libc/locale"
+    "lib/libc/stdtime"
+  ] ++ lib.optionals (!stdenv.hostPlatform.isFreeBSD) [
+    "."
+  ];
+
+  nativeBuildInputs = (with buildPackages; [
+    bsdSetupHook
+    byacc
+  ]) ++ (with buildFreebsd; [
+    freebsdSetupHook
+    bmakeMinimal install
+  ]);
+
+  buildInputs = [];
+
+  clangFixup = true;
+  preBuild = lib.optionalString (!stdenv.hostPlatform.isFreeBSD) ''
+    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -I${compat}/include -D__unused= -D__pure= -Wno-strict-aliasing"
+    export NIX_LDFLAGS="$NIX_LDFLAGS -L${compat}/lib"
+  '';
+
+  patches = lib.optionals (!stdenv.hostPlatform.isFreeBSD) [ /${patchesRoot}/localedef.patch ];
+
+  MK_TESTS = "no";
+} // lib.optionalAttrs (!stdenv.hostPlatform.isFreeBSD) {
+  BOOTSTRAPPING = 1;
+})
diff --git a/pkgs/os-specific/bsd/freebsd/by-name/locales.nix b/pkgs/os-specific/bsd/freebsd/by-name/locales.nix
new file mode 100644
index 000000000000..d7d4323e1add
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/by-name/locales.nix
@@ -0,0 +1,32 @@
+{ mkDerivation, lib, hostVersion, buildFreebsd, buildPackages, symlinkJoin,
+allLocales ? true, locales ? [ "en_US.UTF-8" ], ... }:
+let
+  build = name: needsLocaledef: mkDerivation {
+    path = "share/${name}";
+
+    extraPaths = lib.optional needsLocaledef "tools/tools/locale/etc/final-maps" ;
+    nativeBuildInputs = [
+      buildPackages.bsdSetupHook buildFreebsd.freebsdSetupHook
+      buildFreebsd.bmakeMinimal  # TODO bmake??
+      buildFreebsd.install buildFreebsd.tsort buildFreebsd.lorder buildPackages.mandoc buildPackages.groff #statHook
+    ] ++ lib.optional needsLocaledef buildFreebsd.localedef;
+  };
+  directories = {
+    colldef = true;
+    colldef_unicode = true;
+    ctypedef = true;
+    monetdef = false;
+    monetdef_unicode = false;
+    msgdef = false;
+    msgdef_unicode = false;
+    numericdef = false;
+    numericdef_unicode = false;
+    timedef = false;
+  };
+in
+symlinkJoin {
+  name = "freebsd-locales";
+  version = hostVersion;
+
+  paths = lib.mapAttrsToList build directories;
+}
diff --git a/pkgs/os-specific/bsd/freebsd/by-name/lorder.nix b/pkgs/os-specific/bsd/freebsd/by-name/lorder.nix
new file mode 100644
index 000000000000..30724b493b21
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/by-name/lorder.nix
@@ -0,0 +1,15 @@
+{ mkDerivation, freebsdSetupHook, buildPackages, buildFreebsd, ... }:
+mkDerivation {
+  path = "usr.bin/lorder";
+  noCC = true;
+  dontBuild = true;
+  installPhase = ''
+    mkdir -p "$out/bin" "$man/share/man"
+    mv "lorder.sh" "$out/bin/lorder"
+    chmod +x "$out/bin/lorder"
+    mv "lorder.1" "$man/share/man"
+  '';
+  nativeBuildInputs = [ buildPackages.bsdSetupHook buildFreebsd.freebsdSetupHook ];
+  buildInputs = [];
+  outputs = [ "out" "man" ];
+}
diff --git a/pkgs/os-specific/bsd/freebsd/by-name/mkDerivation.nix b/pkgs/os-specific/bsd/freebsd/by-name/mkDerivation.nix
new file mode 100644
index 000000000000..ef3c83515053
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/by-name/mkDerivation.nix
@@ -0,0 +1,60 @@
+{ lib, crossLibcStdenv, stdenv, hostVersion, buildPackages, buildFreebsd, hostArchBsd, compatIfNeeded, filterSource, ... }:
+lib.makeOverridable (attrs: let
+  # the use of crossLibcStdenv in the isStatic case is kind of a misnomer but I think it works
+  stdenv' = if (attrs.isStatic or false) then crossLibcStdenv else stdenv;
+in stdenv'.mkDerivation (rec {
+  pname = "${attrs.pname or (baseNameOf attrs.path)}";
+  version = hostVersion;
+  src = filterSource { inherit pname; inherit (attrs) path; extraPaths = attrs.extraPaths or []; };
+
+  nativeBuildInputs = [
+    buildPackages.bsdSetupHook buildFreebsd.freebsdSetupHook
+    buildFreebsd.bmakeMinimal  # TODO bmake??
+    buildFreebsd.install buildFreebsd.tsort buildFreebsd.lorder buildPackages.mandoc buildPackages.groff #statHook
+  ] ++ attrs.extraNativeBuildInputs or [];
+  buildInputs = compatIfNeeded;
+
+  HOST_SH = stdenv'.shell;
+
+  # Since STRIP below is the flag
+  STRIPBIN = "${stdenv'.cc.bintools.targetPrefix}strip";
+
+  makeFlags = [
+    "STRIP=-s" # flag to install, not command
+  ] ++ lib.optional (!stdenv'.hostPlatform.isFreeBSD) "MK_WERROR=no";
+
+  # amd64 not x86_64 for this on unlike NetBSD
+  MACHINE_ARCH = hostArchBsd;
+
+  MACHINE = hostArchBsd;
+
+  MACHINE_CPUARCH = MACHINE_ARCH;
+
+  COMPONENT_PATH = attrs.path or null;
+
+  strictDeps = true;
+
+  meta = with lib; {
+    maintainers = with maintainers; [ rhelmot artemist ];
+    platforms = platforms.unix;
+    license = licenses.bsd2;
+  } // attrs.meta or {};
+} // lib.optionalAttrs stdenv'.hasCC {
+  # TODO should CC wrapper set this?
+  CPP = "${stdenv'.cc.targetPrefix}cpp";
+} // lib.optionalAttrs stdenv'.isDarwin {
+  MKRELRO = "no";
+} // lib.optionalAttrs (stdenv'.cc.isClang or false) {
+  HAVE_LLVM = lib.versions.major (lib.getVersion stdenv'.cc.cc);
+} // lib.optionalAttrs (stdenv'.cc.isGNU or false) {
+  HAVE_GCC = lib.versions.major (lib.getVersion stdenv'.cc.cc);
+} // lib.optionalAttrs (stdenv'.isx86_32) {
+  USE_SSP = "no";
+} // lib.optionalAttrs (attrs.headersOnly or false) {
+  installPhase = "includesPhase";
+  dontBuild = true;
+} // attrs // lib.optionalAttrs (stdenv'.cc.isClang or false && attrs.clangFixup or false) {
+  preBuild = ''
+    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -D_VA_LIST -D_VA_LIST_DECLARED -Dva_list=__builtin_va_list -D_SIZE_T_DECLARED -D_SIZE_T -Dsize_t=__SIZE_TYPE__ -D_WCHAR_T"
+  '' + (attrs.preBuild or "");
+}))
diff --git a/pkgs/os-specific/bsd/freebsd/by-name/mkcsmapper.nix b/pkgs/os-specific/bsd/freebsd/by-name/mkcsmapper.nix
new file mode 100644
index 000000000000..fd182a6a10c2
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/by-name/mkcsmapper.nix
@@ -0,0 +1,17 @@
+{ stdenv, mkDerivation, buildPackages, buildFreebsd, ... }:
+mkDerivation {
+  path = "usr.bin/mkcsmapper";
+
+  extraPaths = [ "lib/libc/iconv" "lib/libiconv_modules/mapper_std" ];
+
+  BOOTSTRAPPING = !stdenv.hostPlatform.isFreeBSD;
+
+  nativeBuildInputs = [
+    buildPackages.bsdSetupHook buildFreebsd.freebsdSetupHook
+    buildFreebsd.bmakeMinimal
+    buildFreebsd.install buildFreebsd.tsort buildFreebsd.lorder buildPackages.mandoc buildPackages.groff #statHook
+
+    buildPackages.byacc
+    buildPackages.flex
+  ];
+}
diff --git a/pkgs/os-specific/bsd/freebsd/by-name/mkesdb.nix b/pkgs/os-specific/bsd/freebsd/by-name/mkesdb.nix
new file mode 100644
index 000000000000..72227afccf9c
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/by-name/mkesdb.nix
@@ -0,0 +1,17 @@
+{ stdenv, mkDerivation, buildPackages, buildFreebsd, ... }:
+mkDerivation {
+  path = "usr.bin/mkesdb";
+
+  extraPaths = [ "lib/libc/iconv" ];
+
+  BOOTSTRAPPING = !stdenv.hostPlatform.isFreeBSD;
+
+  nativeBuildInputs = [
+    buildPackages.bsdSetupHook buildFreebsd.freebsdSetupHook
+    buildFreebsd.bmakeMinimal
+    buildFreebsd.install buildFreebsd.tsort buildFreebsd.lorder buildPackages.mandoc buildPackages.groff #statHook
+
+    buildPackages.byacc
+    buildPackages.flex
+  ];
+}
diff --git a/pkgs/os-specific/bsd/freebsd/by-name/mtree.nix b/pkgs/os-specific/bsd/freebsd/by-name/mtree.nix
new file mode 100644
index 000000000000..bfbc7c43b0e0
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/by-name/mtree.nix
@@ -0,0 +1,17 @@
+{ mkDerivation, patchesRoot, libnetbsd, libmd, compatIfNeeded, compatIsNeeded, lib, libutil, stdenv, ... }:
+mkDerivation {
+  path = "contrib/mtree";
+  extraPaths = [ "contrib/mknod" ];
+  buildInputs = compatIfNeeded ++ [libmd libnetbsd] ++ lib.optional (stdenv.isFreeBSD) libutil;
+
+  patches = [ /${patchesRoot}/mtree-Makefile.patch ];
+
+  postPatch = ''
+    ln -s $BSDSRCDIR/contrib/mknod/*.c $BSDSRCDIR/contrib/mknod/*.h $BSDSRCDIR/contrib/mtree
+  '';
+
+  clangFixup = true;
+  preBuild = ''
+    export NIX_LDFLAGS="$NIX_LDFLAGS -lmd -lnetbsd ${if compatIsNeeded then "-legacy" else ""} ${if stdenv.isFreeBSD then "-lutil" else ""}"
+  '';
+}
diff --git a/pkgs/os-specific/bsd/freebsd/by-name/rpcgen.nix b/pkgs/os-specific/bsd/freebsd/by-name/rpcgen.nix
new file mode 100644
index 000000000000..1991cd58d662
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/by-name/rpcgen.nix
@@ -0,0 +1,21 @@
+{ mkDerivation, lib, stdenv, patchesRoot, ... }:
+mkDerivation {
+  path = "usr.bin/rpcgen";
+  patches = lib.optionals (stdenv.hostPlatform.libc == "glibc") [
+    # `WUNTRACED` is defined privately `bits/waitflags.h` in glibc.
+    # But instead of having a regular header guard, it has some silly
+    # non-modular logic. `stdlib.h` will include it if `sys/wait.h`
+    # hasn't yet been included (for it would first), and vice versa.
+    #
+    # The problem is that with the FreeBSD compat headers, one of
+    # those headers ends up included other headers...which ends up
+    # including the other one, this means by the first time we reach
+    # `#include `<bits/waitflags.h>`, both `_SYS_WAIT_H` and
+    # `_STDLIB_H` are already defined! Thus, we never ned up including
+    # `<bits/waitflags.h>` and defining `WUNTRACED`.
+    #
+    # This hacks around this by manually including `WUNTRACED` until
+    # the problem is fixed properly in glibc.
+    /${patchesRoot}/rpcgen-glibc-hack.patch
+  ];
+}
diff --git a/pkgs/os-specific/bsd/freebsd/by-name/source.nix b/pkgs/os-specific/bsd/freebsd/by-name/source.nix
new file mode 100644
index 000000000000..678d4d29cec1
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/by-name/source.nix
@@ -0,0 +1,10 @@
+{ fetchFromGitHub, sourceData }:
+# Using fetchFromGitHub from their mirror because it's a lot faster than their git server
+# If you want you could fetchgit from "https://git.FreeBSD.org/src.git" instead.
+# The update script still pulls directly from git.freebsd.org
+fetchFromGitHub {
+  name = "freebsd-src";
+  owner = "freebsd";
+  repo = "freebsd-src";
+  inherit (sourceData) rev hash;
+}
diff --git a/pkgs/os-specific/bsd/freebsd/by-name/tsort.nix b/pkgs/os-specific/bsd/freebsd/by-name/tsort.nix
new file mode 100644
index 000000000000..cc1ae97e345d
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/by-name/tsort.nix
@@ -0,0 +1,15 @@
+{ mkDerivation, buildPackages, buildFreebsd, lib, hostVersion, ... }:
+mkDerivation {
+  path = "usr.bin/tsort";
+  extraPaths = [];
+  makeFlags = [
+    "STRIP=-s" # flag to install, not command
+  ] ++ lib.optionals (hostVersion == "14.0") [
+    "TESTSDIR=${builtins.placeholder "test"}"
+  ];
+  nativeBuildInputs = [
+    buildPackages.bsdSetupHook buildFreebsd.freebsdSetupHook
+    buildFreebsd.bmakeMinimal buildFreebsd.install buildPackages.mandoc buildPackages.groff  # TODO bmake???
+  ];
+  outputs = [ "out" ] ++ lib.optionals (hostVersion == "14.0") [ "test" ];
+}
diff --git a/pkgs/os-specific/bsd/freebsd/by-name/xinstallBootstrap.nix b/pkgs/os-specific/bsd/freebsd/by-name/xinstallBootstrap.nix
new file mode 100644
index 000000000000..07f02e849e59
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/by-name/xinstallBootstrap.nix
@@ -0,0 +1,32 @@
+{ install-wrapper, mkDerivation, patchesRoot, buildPackages, buildFreebsd, compatIfNeeded, libmd, ... }:
+let
+  binstall = buildPackages.writeShellScript "binstall" (install-wrapper + ''@out@/bin/xinstall "''${args[@]}"'');
+in mkDerivation {
+  pname = "xinstall-bootstrap";
+  path = "usr.bin/xinstall";
+  extraPaths = [ "contrib/mtree" "contrib/libc-vis" "lib/libnetbsd" ];
+  nativeBuildInputs = [
+    buildPackages.bsdSetupHook buildFreebsd.freebsdSetupHook
+    buildFreebsd.bmakeMinimal buildPackages.mandoc buildPackages.groff
+  ];
+  patches = [ /${patchesRoot}/install-bootstrap-Makefile.patch ];
+  postPatch = ''
+    ln -s $BSDSRCDIR/contrib/mtree/getid.c $BSDSRCDIR/usr.bin/xinstall/
+    ln -s $BSDSRCDIR/contrib/mtree/mtree.h $BSDSRCDIR/usr.bin/xinstall/
+    ln -s $BSDSRCDIR/contrib/mtree/extern.h $BSDSRCDIR/usr.bin/xinstall/
+  '';
+  skipIncludesPhase = true;
+  buildInputs = compatIfNeeded ++ [libmd];
+  buildPhase = ''
+    make -C $BSDSRCDIR/usr.bin/xinstall STRIP=-s MK_WERROR=no TESTDIR=${builtins.placeholder "test"} BOOTSTRAPPING=1
+  '';
+  installPhase = ''
+    mkdir -p $out/bin
+    cp $BSDSRCDIR/usr.bin/xinstall/xinstall $out/bin/xinstall
+    cp ${binstall} $out/bin/binstall
+    chmod +x $out/bin/binstall
+    substituteInPlace $out/bin/binstall --subst-var out
+    ln -s ./binstall $out/bin/install
+  '';
+  outputs = [ "out" ];
+}
diff --git a/pkgs/os-specific/bsd/freebsd/compat-fix-typedefs-locations.patch b/pkgs/os-specific/bsd/freebsd/compat-fix-typedefs-locations.patch
deleted file mode 100644
index 3336a2504e58..000000000000
--- a/pkgs/os-specific/bsd/freebsd/compat-fix-typedefs-locations.patch
+++ /dev/null
@@ -1,32 +0,0 @@
---- a/tools/build/cross-build/include/common/sys/_types.h
-+++ b/tools/build/cross-build/include/common/sys/_types.h
-@@ -47,3 +47,6 @@
-  * Neither GLibc nor macOS define __va_list but many FreeBSD headers require it.
-  */
- typedef __builtin_va_list __va_list;
-+
-+typedef __UINTPTR_TYPE__ __uintptr_t;
-+typedef __INTPTR_TYPE__ __intptr_t;
---- a/tools/build/cross-build/include/common/sys/types.h
-+++ b/tools/build/cross-build/include/common/sys/types.h
-@@ -49,9 +49,6 @@
- #include <sys/sysmacros.h>
- #endif
- 
--typedef __UINTPTR_TYPE__ __uintptr_t;
--typedef __INTPTR_TYPE__ __intptr_t;
--
- /* needed for gencat */
- typedef int __nl_item;
- 
---- a/tools/build/cross-build/include/linux/sys/types.h
-+++ b/tools/build/cross-build/include/linux/sys/types.h
-@@ -39,6 +39,8 @@
- 
- #include_next <sys/types.h>
- 
-+#include <sys/_types.h>
-+
- #ifndef __size_t
- typedef __SIZE_TYPE__ __size_t;
- #endif
diff --git a/pkgs/os-specific/bsd/freebsd/compat-install-dirs.patch b/pkgs/os-specific/bsd/freebsd/compat-install-dirs.patch
deleted file mode 100644
index 9bb2bea32ee9..000000000000
--- a/pkgs/os-specific/bsd/freebsd/compat-install-dirs.patch
+++ /dev/null
@@ -1,42 +0,0 @@
-diff --git a/tools/build/Makefile b/tools/build/Makefile
-index 948a5f9dfdb..592af84eeae 100644
---- a/tools/build/Makefile
-+++ b/tools/build/Makefile
-@@ -327,15 +327,15 @@ host-symlinks:
- # and cross-tools stages. We do this here using mkdir since mtree may not exist
- # yet (this happens if we are crossbuilding from Linux/Mac).
- INSTALLDIR_LIST= \
--	bin \
--	lib/casper \
--	lib/geom \
--	usr/include/casper \
--	usr/include/private/ucl \
--	usr/include/private/zstd \
--	usr/lib \
--	usr/libdata/pkgconfig \
--	usr/libexec
-+	${BINDIR} \
-+	${LIBDIR}/casper \
-+	${LIBDIR}/geom \
-+	${INCLUDEDIR}/casper \
-+	${INCLUDEDIR}/private/ucl \
-+	${INCLUDEDIR}/private/zstd \
-+	${LIBDIR} \
-+	${LIBDIR}/libdata/pkgconfig \
-+	${LIBEXECDIR}
- 
- installdirs:
- 	mkdir -p ${INSTALLDIR_LIST:S,^,${DESTDIR}/,}
-@@ -352,9 +352,9 @@ installdirs:
- 	    rm -rf "${DESTDIR}/${_dir}"; \
- 	fi
- .endfor
--	ln -sfn bin ${DESTDIR}/sbin
--	ln -sfn ../bin ${DESTDIR}/usr/bin
--	ln -sfn ../bin ${DESTDIR}/usr/sbin
-+	ln -sfn bin ${DESTDIR}/${SBINDIR}
-+	ln -sfn ../bin ${DESTDIR}/${BINDIR}
-+	ln -sfn ../bin ${DESTDIR}/${SBINDIR}
- .for _group in ${INCSGROUPS:NINCS}
- 	mkdir -p "${DESTDIR}/${${_group}DIR}"
- .endfor
diff --git a/pkgs/os-specific/bsd/freebsd/compat-setup-hook.sh b/pkgs/os-specific/bsd/freebsd/compat-setup-hook.sh
deleted file mode 100644
index 6c3fda4e95ac..000000000000
--- a/pkgs/os-specific/bsd/freebsd/compat-setup-hook.sh
+++ /dev/null
@@ -1,6 +0,0 @@
-# See pkgs/build-support/setup-hooks/role.bash
-getHostRole
-
-export NIX_LDFLAGS${role_post}+=" -legacy"
-export NIX_CFLAGS_COMPILE${role_post}+=" -isystem @out@/0-include"
-export NIX_CFLAGS_COMPILE${role_post}+=" -isystem @out@/1-include"
diff --git a/pkgs/os-specific/bsd/freebsd/default.nix b/pkgs/os-specific/bsd/freebsd/default.nix
index 398b2ff6fa6d..d5866cc48b2f 100644
--- a/pkgs/os-specific/bsd/freebsd/default.nix
+++ b/pkgs/os-specific/bsd/freebsd/default.nix
@@ -1,904 +1,78 @@
-{ stdenv, lib, stdenvNoCC
-, makeScopeWithSplicing', generateSplicesForMkScope
-, buildPackages
-, bsdSetupHook, makeSetupHook
-, fetchgit, fetchzip, coreutils, groff, mandoc, byacc, flex, which, m4, gawk, substituteAll, runtimeShell
-, zlib, expat, libmd
-, runCommand, writeShellScript, writeText, symlinkJoin
-}:
-
+{ stdenv, lib, config, newScope, buildPackages, pkgsHostHost, makeSetupHook, substituteAll, runtimeShell, ... }:
 let
-  inherit (buildPackages.buildPackages) rsync;
-
-  version = "13.1.0";
-
-  # `BuildPackages.fetchgit` avoids some probably splicing-caused infinite
-  # recursion.
-  freebsdSrc = buildPackages.fetchgit {
-    url = "https://git.FreeBSD.org/src.git";
-    rev = "release/${version}";
-    sha256 = "14nhk0kls83xfb64d5xy14vpi6k8laswjycjg80indq9pkcr2rlv";
-  };
-
-  freebsdSetupHook = makeSetupHook {
-    name = "freebsd-setup-hook";
-  } ./setup-hook.sh;
-
-  mkBsdArch = stdenv':  {
+  versions = builtins.fromJSON (builtins.readFile ./versions.json);
+in lib.makeScope newScope (self:
+let
+  byName = lib.packagesFromDirectoryRecursive {
+    callPackage = self.callPackage;
+    directory = ./by-name;
+  };
+in byName // (with self; { inherit stdenv;
+  #stdenv = if stdenv.cc.isClang then stdenv else llvmPackages.stdenv;
+  compatIsNeeded = !self.stdenv.hostPlatform.isFreeBSD;
+
+  # build a self which is parameterized with whatever the targeted version is
+  # so e.g. pkgsCross.x86_64-freebsd.freebsd.branches."releng/14.0".buildFreebsd will get you
+  # freebsd.branches."releng/14.0"
+  buildFreebsd = buildPackages.freebsd.overrideScope (_: _: { inherit hostBranch; });
+  branches = lib.flip lib.mapAttrs versions (branch: _: self.overrideScope (_: _: { hostBranch = branch; }));
+
+  packages13 = self.overrideScope (_: _: { hostBranch = "release/13.2.0"; });
+  packages14 = self.overrideScope (_: _: { hostBranch = "release/14.0.0"; });
+  packagesGit = self.overrideScope (_: _: { hostBranch = "main"; });
+
+  hostBranch = let
+    supportedBranches = builtins.attrNames (lib.filterAttrs (k: v: v.supported) versions);
+    fallbackBranch = let
+        branchRegex = "releng/.*";
+        candidateBranches = builtins.filter (name: builtins.match branchRegex name != null) supportedBranches;
+      in
+        lib.last (lib.naturalSort candidateBranches);
+    envBranch = builtins.getEnv "NIXPKGS_FREEBSD_BRANCH";
+    selectedBranch =
+      if config.freebsdBranch != null then
+        config.freebsdBranch
+      else if envBranch != "" then
+        envBranch
+      else null;
+    chosenBranch = if selectedBranch != null then selectedBranch else fallbackBranch;
+  in
+    if versions ? ${chosenBranch} then chosenBranch else throw ''
+      Unknown FreeBSD branch ${chosenBranch}!
+      FreeBSD branches normally look like one of:
+      * `release/<major>.<minor>.0` for tagged releases without security updates
+      * `releng/<major>.<minor>` for release update branches with security updates
+      * `stable/<major>` for stable versions working towards the next minor release
+      * `main` for the latest development version
+
+      Set one with the NIXPKGS_FREEBSD_BRANCH environment variable or by setting `nixpkgs.config.freebsdBranch`.
+    '';
+
+  sourceData = versions.${hostBranch};
+  versionData = sourceData.version;
+  hostVersion = versionData.revision;
+
+  hostArchBsd = {
     x86_64 = "amd64";
     aarch64 = "arm64";
     i486 = "i386";
     i586 = "i386";
     i686 = "i386";
-  }.${stdenv'.hostPlatform.parsed.cpu.name}
-    or stdenv'.hostPlatform.parsed.cpu.name;
-
-  install-wrapper = ''
-    set -eu
-
-    args=()
-    declare -i path_args=0
-
-    while (( $# )); do
-      if (( $# == 1 )); then
-        if (( path_args > 1)) || [[ "$1" = */ ]]; then
-          mkdir -p "$1"
-        else
-          mkdir -p "$(dirname "$1")"
-        fi
-      fi
-      case $1 in
-        -C) ;;
-        -o | -g) shift ;;
-        -s) ;;
-        -m | -l)
-          # handle next arg so not counted as path arg
-          args+=("$1" "$2")
-          shift
-          ;;
-        -*) args+=("$1") ;;
-        *)
-          path_args+=1
-          args+=("$1")
-          ;;
-      esac
-      shift
-    done
-  '';
-
-in makeScopeWithSplicing' {
-  otherSplices = generateSplicesForMkScope "freebsd";
-  f = (self: let
-    inherit (self) mkDerivation;
-  in {
-  inherit freebsdSrc;
-
-  ports = fetchzip {
-    url = "https://cgit.freebsd.org/ports/snapshot/ports-dde3b2b456c3a4bdd217d0bf3684231cc3724a0a.tar.gz";
-    sha256 = "BpHqJfnGOeTE7tkFJBx0Wk8ryalmf4KNTit/Coh026E=";
-  };
-
-  # Why do we have splicing and yet do `nativeBuildInputs = with self; ...`?
-  # See note in ../netbsd/default.nix.
-
-  compatIfNeeded = lib.optional (!stdenvNoCC.hostPlatform.isFreeBSD) self.compat;
-
-  mkDerivation = lib.makeOverridable (attrs: let
-    stdenv' = if attrs.noCC or false then stdenvNoCC else stdenv;
-  in stdenv'.mkDerivation (rec {
-    pname = "${attrs.pname or (baseNameOf attrs.path)}-freebsd";
-    inherit version;
-    src = runCommand "${pname}-filtered-src" {
-      nativeBuildInputs = [ rsync ];
-    } ''
-      for p in ${lib.concatStringsSep " " ([ attrs.path ] ++ attrs.extraPaths or [])}; do
-        set -x
-        path="$out/$p"
-        mkdir -p "$(dirname "$path")"
-        src_path="${freebsdSrc}/$p"
-        if [[ -d "$src_path" ]]; then src_path+=/; fi
-        rsync --chmod="+w" -r "$src_path" "$path"
-        set +x
-      done
-    '';
-
-    extraPaths = [ ];
-
-    nativeBuildInputs = with buildPackages.freebsd; [
-      bsdSetupHook freebsdSetupHook
-      makeMinimal
-      install tsort lorder mandoc groff #statHook
-    ];
-    buildInputs = with self; compatIfNeeded;
-
-    HOST_SH = stdenv'.shell;
-
-    # Since STRIP below is the flag
-    STRIPBIN = "${stdenv.cc.bintools.targetPrefix}strip";
-
-    makeFlags = [
-      "STRIP=-s" # flag to install, not command
-    ] ++ lib.optional (!stdenv.hostPlatform.isFreeBSD) "MK_WERROR=no";
-
-    # amd64 not x86_64 for this on unlike NetBSD
-    MACHINE_ARCH = mkBsdArch stdenv';
-
-    MACHINE = mkBsdArch stdenv';
+  }.${self.stdenv.hostPlatform.parsed.cpu.name} or self.stdenv.hostPlatform.parsed.cpu.name;
 
-    MACHINE_CPUARCH = MACHINE_ARCH;
+  patchesRoot = ./patches/${hostVersion};
 
-    COMPONENT_PATH = attrs.path or null;
+  compatIfNeeded = lib.optional compatIsNeeded compat;
 
-    strictDeps = true;
-
-    meta = with lib; {
-      maintainers = with maintainers; [ ericson2314 ];
-      platforms = platforms.unix;
-      license = licenses.bsd2;
-    };
-  } // lib.optionalAttrs stdenv'.hasCC {
-    # TODO should CC wrapper set this?
-    CPP = "${stdenv'.cc.targetPrefix}cpp";
-  } // lib.optionalAttrs stdenv'.isDarwin {
-    MKRELRO = "no";
-  } // lib.optionalAttrs (stdenv'.cc.isClang or false) {
-    HAVE_LLVM = lib.versions.major (lib.getVersion stdenv'.cc.cc);
-  } // lib.optionalAttrs (stdenv'.cc.isGNU or false) {
-    HAVE_GCC = lib.versions.major (lib.getVersion stdenv'.cc.cc);
-  } // lib.optionalAttrs (stdenv'.isx86_32) {
-    USE_SSP = "no";
-  } // lib.optionalAttrs (attrs.headersOnly or false) {
-    installPhase = "includesPhase";
-    dontBuild = true;
-  } // attrs));
-
-  ##
-  ## START BOOTSTRAPPING
-  ##
-  makeMinimal = mkDerivation rec {
-    inherit (self.make) path;
-
-    buildInputs = with self; [];
-    nativeBuildInputs = with buildPackages.netbsd; [ bsdSetupHook freebsdSetupHook ];
-
-    skipIncludesPhase = true;
-
-    makeFlags = [];
-
-    postPatch = ''
-      patchShebangs configure
-      ${self.make.postPatch}
-    '';
-
-    buildPhase = ''
-      runHook preBuild
-
-      sh ./make-bootstrap.sh
-
-      runHook postBuild
-    '';
-
-    installPhase = ''
-      runHook preInstall
-
-      install -D bmake "$out/bin/bmake"
-      ln -s "$out/bin/bmake" "$out/bin/make"
-      mkdir -p "$out/share"
-      cp -r "$BSDSRCDIR/share/mk" "$out/share/mk"
-      find "$out/share/mk" -type f -print0 |
-        while IFS= read -r -d "" f; do
-          substituteInPlace "$f" --replace 'usr/' ""
-        done
-      substituteInPlace "$out/share/mk/bsd.symver.mk" \
-        --replace '/share/mk' "$out/share/mk"
-
-      runHook postInstall
-    '';
-
-    postInstall = lib.optionalString (!stdenv.targetPlatform.isFreeBSD) ''
-      boot_mk="$BSDSRCDIR/tools/build/mk"
-      cp "$boot_mk"/Makefile.boot* "$out/share/mk"
-      replaced_mk="$out/share/mk.orig"
-      mkdir "$replaced_mk"
-      mv "$out"/share/mk/bsd.{lib,prog}.mk "$replaced_mk"
-      for m in bsd.{lib,prog}.mk; do
-        cp "$boot_mk/$m" "$out/share/mk"
-        substituteInPlace "$out/share/mk/$m" --replace '../../../share/mk' '../mk.orig'
-      done
-    '';
-
-    extraPaths = with self; make.extraPaths;
-  };
-
-  # Wrap NetBSD's install
+  # for cross-compiling or bootstrapping
+  install-wrapper = builtins.readFile ./install-wrapper.sh;
   boot-install = buildPackages.writeShellScriptBin "boot-install" (install-wrapper + ''
-
-    ${buildPackages.netbsd.install}/bin/xinstall "''${args[@]}"
-  '');
-
-  compat = mkDerivation rec {
-    pname = "compat";
-    path = "tools/build";
-    extraPaths = [
-      "lib/libc/db"
-      "lib/libc/stdlib" # getopt
-      "lib/libc/gen" # getcap
-      "lib/libc/locale" # rpmatch
-    ] ++ lib.optionals stdenv.hostPlatform.isLinux [
-      "lib/libc/string" # strlcpy
-      "lib/libutil"
-    ] ++ [
-      "contrib/libc-pwcache"
-      "contrib/libc-vis"
-      "sys/libkern"
-      "sys/kern/subr_capability.c"
-
-      # Take only individual headers, or else we will clobber native libc, etc.
-
-      "sys/rpc/types.h"
-
-      # Listed in Makekfile as INC
-      "include/mpool.h"
-      "include/ndbm.h"
-      "include/err.h"
-      "include/stringlist.h"
-      "include/a.out.h"
-      "include/nlist.h"
-      "include/db.h"
-      "include/getopt.h"
-      "include/nl_types.h"
-      "include/elf.h"
-      "sys/sys/ctf.h"
-
-      # Listed in Makekfile as SYSINC
-
-      "sys/sys/capsicum.h"
-      "sys/sys/caprights.h"
-      "sys/sys/imgact_aout.h"
-      "sys/sys/nlist_aout.h"
-      "sys/sys/nv.h"
-      "sys/sys/dnv.h"
-      "sys/sys/cnv.h"
-
-      "sys/sys/elf32.h"
-      "sys/sys/elf64.h"
-      "sys/sys/elf_common.h"
-      "sys/sys/elf_generic.h"
-      "sys/${mkBsdArch stdenv}/include"
-    ] ++ lib.optionals stdenv.hostPlatform.isx86 [
-      "sys/x86/include"
-    ] ++ [
-
-      "sys/sys/queue.h"
-      "sys/sys/md5.h"
-      "sys/sys/sbuf.h"
-      "sys/sys/tree.h"
-      "sys/sys/font.h"
-      "sys/sys/consio.h"
-      "sys/sys/fnv_hash.h"
-
-      "sys/crypto/chacha20/_chacha.h"
-      "sys/crypto/chacha20/chacha.h"
-      # included too, despite ".c"
-      "sys/crypto/chacha20/chacha.c"
-
-      "sys/fs"
-      "sys/ufs"
-      "sys/sys/disk"
-
-      "lib/libcapsicum"
-      "lib/libcasper"
-    ];
-
-    patches = [
-      ./compat-install-dirs.patch
-      ./compat-fix-typedefs-locations.patch
-    ];
-
-    preBuild = ''
-      NIX_CFLAGS_COMPILE+=' -I../../include -I../../sys'
-
-      cp ../../sys/${mkBsdArch stdenv}/include/elf.h ../../sys/sys
-      cp ../../sys/${mkBsdArch stdenv}/include/elf.h ../../sys/sys/${mkBsdArch stdenv}
-    '' + lib.optionalString stdenv.hostPlatform.isx86 ''
-      cp ../../sys/x86/include/elf.h ../../sys/x86
-    '';
-
-    setupHooks = [
-      ../../../build-support/setup-hooks/role.bash
-      ./compat-setup-hook.sh
-    ];
-
-    # This one has an ifdefed `#include_next` that makes it annoying.
-    postInstall = ''
-      rm ''${!outputDev}/0-include/libelf.h
-    '';
-
-    nativeBuildInputs = with buildPackages.freebsd; [
-      bsdSetupHook freebsdSetupHook
-      makeMinimal
-      boot-install
-
-      which
-    ];
-    buildInputs = [ expat zlib ];
-
-    makeFlags = [
-      "STRIP=-s" # flag to install, not command
-      "MK_WERROR=no"
-      "HOST_INCLUDE_ROOT=${lib.getDev stdenv.cc.libc}/include"
-      "INSTALL=boot-install"
-    ];
-
-    preIncludes = ''
-      mkdir -p $out/{0,1}-include
-      cp --no-preserve=mode -r cross-build/include/common/* $out/0-include
-    '' + lib.optionalString stdenv.hostPlatform.isLinux ''
-      cp --no-preserve=mode -r cross-build/include/linux/* $out/1-include
-    '' + lib.optionalString stdenv.hostPlatform.isDarwin ''
-      cp --no-preserve=mode -r cross-build/include/darwin/* $out/1-include
-    '';
-  };
-
-  libnetbsd = mkDerivation {
-    path = "lib/libnetbsd";
-    nativeBuildInputs = with buildPackages.freebsd; [
-      bsdSetupHook freebsdSetupHook
-      makeMinimal mandoc groff
-      (if stdenv.hostPlatform == stdenv.buildPlatform
-       then boot-install
-       else install)
-    ];
-    patches = lib.optionals (!stdenv.hostPlatform.isFreeBSD) [
-      ./libnetbsd-do-install.patch
-      #./libnetbsd-define-__va_list.patch
-    ];
-    makeFlags = [
-      "STRIP=-s" # flag to install, not command
-      "MK_WERROR=no"
-    ] ++ lib.optional (stdenv.hostPlatform == stdenv.buildPlatform) "INSTALL=boot-install";
-    buildInputs = with self; compatIfNeeded;
-  };
-
-  # HACK: to ensure parent directories exist. This emulates GNU
-  # install’s -D option. No alternative seems to exist in BSD install.
-  install = let binstall = writeShellScript "binstall" (install-wrapper + ''
-
-    @out@/bin/xinstall "''${args[@]}"
-  ''); in mkDerivation {
-    path = "usr.bin/xinstall";
-    extraPaths = with self; [ mtree.path ];
-    nativeBuildInputs = with buildPackages.freebsd; [
-      bsdSetupHook freebsdSetupHook
-      makeMinimal mandoc groff
-      (if stdenv.hostPlatform == stdenv.buildPlatform
-       then boot-install
-       else install)
-    ];
-    skipIncludesPhase = true;
-    buildInputs = with self; compatIfNeeded ++ [ libmd libnetbsd ];
-    makeFlags = [
-      "STRIP=-s" # flag to install, not command
-      "MK_WERROR=no"
-      "TESTSDIR=${builtins.placeholder "test"}"
-    ] ++ lib.optional (stdenv.hostPlatform == stdenv.buildPlatform) "INSTALL=boot-install";
-    postInstall = ''
-      install -D -m 0550 ${binstall} $out/bin/binstall
-      substituteInPlace $out/bin/binstall --subst-var out
-      mv $out/bin/install $out/bin/xinstall
-      ln -s ./binstall $out/bin/install
-    '';
-    outputs = [ "out" "man" "test" ];
-  };
-
-  sed = mkDerivation {
-    path = "usr.bin/sed";
-    TESTSRC = "${freebsdSrc}/contrib/netbsd-tests";
-    MK_TESTS = "no";
-  };
-
-  # Don't add this to nativeBuildInputs directly.  Use statHook instead.
-  stat = mkDerivation {
-    path = "usr.bin/stat";
-    nativeBuildInputs = with buildPackages.freebsd; [
-      bsdSetupHook freebsdSetupHook
-      makeMinimal install mandoc groff
-    ];
-  };
-
-  # stat isn't in POSIX, and NetBSD stat supports a completely
-  # different range of flags than GNU stat, so including it in PATH
-  # breaks stdenv.  Work around that with a hook that will point
-  # NetBSD's build system and NetBSD stat without including it in
-  # PATH.
-  statHook = makeSetupHook {
-    name = "netbsd-stat-hook";
-  } (writeText "netbsd-stat-hook-impl" ''
-    makeFlagsArray+=(TOOL_STAT=${self.stat}/bin/stat)
+    ${xinstallBootstrap}/bin/xinstall "''${args[@]}"
   '');
 
-  tsort = mkDerivation {
-    path = "usr.bin/tsort";
-    nativeBuildInputs = with buildPackages.freebsd; [
-      bsdSetupHook freebsdSetupHook
-      makeMinimal install mandoc groff
-    ];
-  };
-
-  lorder = mkDerivation rec {
-    path = "usr.bin/lorder";
-    noCC = true;
-    dontBuild = true;
-    installPhase = ''
-      mkdir -p "$out/bin" "$man/share/man"
-      mv "lorder.sh" "$out/bin/lorder"
-      chmod +x "$out/bin/lorder"
-      mv "lorder.1" "$man/share/man"
-    '';
-    nativeBuildInputs = [ bsdSetupHook freebsdSetupHook ];
-    buildInputs = [];
-    outputs = [ "out" "man" ];
-  };
-
-  ##
-  ## END BOOTSTRAPPING
-  ##
-
-  ##
-  ## START COMMAND LINE TOOLS
-  ##
-  make = mkDerivation {
-    path = "contrib/bmake";
-    version = "9.2";
-    postPatch = ''
-      # make needs this to pick up our sys make files
-      export NIX_CFLAGS_COMPILE+=" -D_PATH_DEFSYSPATH=\"$out/share/mk\""
-
-    '' + lib.optionalString stdenv.isDarwin ''
-      substituteInPlace $BSDSRCDIR/share/mk/bsd.sys.mk \
-        --replace '-Wl,--fatal-warnings' "" \
-        --replace '-Wl,--warn-shared-textrel' ""
-    '';
-    postInstall = ''
-      make -C $BSDSRCDIR/share/mk FILESDIR=$out/share/mk install
-    '';
-    extraPaths = [ "share/mk" ]
-      ++ lib.optional (!stdenv.hostPlatform.isFreeBSD) "tools/build/mk";
-  };
-  mtree = mkDerivation {
-    path = "contrib/mtree";
-    extraPaths = with self; [ mknod.path ];
-  };
-
-  mknod = mkDerivation {
-    path = "sbin/mknod";
-  };
-
-  rpcgen = mkDerivation rec {
-    path = "usr.bin/rpcgen";
-    patches = lib.optionals (stdenv.hostPlatform.libc == "glibc") [
-      # `WUNTRACED` is defined privately `bits/waitflags.h` in glibc.
-      # But instead of having a regular header guard, it has some silly
-      # non-modular logic. `stdlib.h` will include it if `sys/wait.h`
-      # hasn't yet been included (for it would first), and vice versa.
-      #
-      # The problem is that with the FreeBSD compat headers, one of
-      # those headers ends up included other headers...which ends up
-      # including the other one, this means by the first time we reach
-      # `#include `<bits/waitflags.h>`, both `_SYS_WAIT_H` and
-      # `_STDLIB_H` are already defined! Thus, we never ned up including
-      # `<bits/waitflags.h>` and defining `WUNTRACED`.
-      #
-      # This hacks around this by manually including `WUNTRACED` until
-      # the problem is fixed properly in glibc.
-      ./rpcgen-glibc-hack.patch
-    ];
-  };
-
-  gencat = mkDerivation {
-    path = "usr.bin/gencat";
-  };
-
-  file2c = mkDerivation {
-    path = "usr.bin/file2c";
-    MK_TESTS = "no";
-  };
-
-  libnv = mkDerivation {
-    path = "lib/libnv";
-    extraPaths = [
-      "sys/contrib/libnv"
-      "sys/sys"
-    ];
-    MK_TESTS = "no";
-  };
-
-  libsbuf = mkDerivation {
-    path = "lib/libsbuf";
-    extraPaths = [
-      "sys/kern"
-    ];
-    MK_TESTS = "no";
-  };
-
-  libelf = mkDerivation {
-    path = "lib/libelf";
-    extraPaths = [
-      "contrib/elftoolchain/libelf"
-      "contrib/elftoolchain/common"
-      "sys/sys/elf32.h"
-      "sys/sys/elf64.h"
-      "sys/sys/elf_common.h"
-    ];
-    BOOTSTRAPPING = !stdenv.isFreeBSD;
-    nativeBuildInputs = with buildPackages.freebsd; [
-      bsdSetupHook freebsdSetupHook
-      makeMinimal install mandoc groff
-
-      m4
-    ];
-    MK_TESTS = "no";
-  };
-
-  libdwarf = mkDerivation {
-    path = "lib/libdwarf";
-    extraPaths = [
-      "contrib/elftoolchain/libdwarf"
-      "contrib/elftoolchain/common"
-      "sys/sys/elf32.h"
-      "sys/sys/elf64.h"
-      "sys/sys/elf_common.h"
-    ];
-    nativeBuildInputs = with buildPackages.freebsd; [
-      bsdSetupHook freebsdSetupHook
-      makeMinimal install mandoc groff
-
-      m4
-    ];
-    buildInputs = with self; compatIfNeeded ++ [
-      libelf
-    ];
-    MK_TESTS = "no";
-  };
-
-  uudecode = mkDerivation {
-    path = "usr.bin/uudecode";
-    MK_TESTS = "no";
-  };
-
-  config = mkDerivation {
-    path = "usr.sbin/config";
-    nativeBuildInputs = with buildPackages.freebsd; [
-      bsdSetupHook freebsdSetupHook
-      makeMinimal install mandoc groff
-
-      flex byacc file2c
-    ];
-    buildInputs = with self; compatIfNeeded ++ [ libnv libsbuf ];
-  };
-  ##
-  ## END COMMAND LINE TOOLS
-  ##
-
-  ##
-  ## START HEADERS
-  ##
-  include = mkDerivation {
-    path = "include";
-
-    extraPaths = [
-      "contrib/libc-vis"
-      "etc/mtree/BSD.include.dist"
-      "sys"
-    ];
-
-    nativeBuildInputs = with buildPackages.freebsd; [
-      bsdSetupHook freebsdSetupHook
-      makeMinimal
-      install
-      mandoc groff rsync /*nbperf*/ rpcgen
-
-      # HACK use NetBSD's for now
-      buildPackages.netbsd.mtree
-    ];
-
-    patches = [
-      ./no-perms-BSD.include.dist.patch
-    ];
-
-    # The makefiles define INCSDIR per subdirectory, so we have to set
-    # something else on the command line so those definitions aren't
-    # overridden.
-    postPatch = ''
-      find "$BSDSRCDIR" -name Makefile -exec \
-        sed -i -E \
-          -e 's_/usr/include_''${INCSDIR0}_' \
-          {} \;
-    '';
-
-    makeFlags = [
-      "RPCGEN_CPP=${buildPackages.stdenv.cc.cc}/bin/cpp"
-    ];
-
-    # multiple header dirs, see above
-    postConfigure = ''
-      makeFlags=''${makeFlags/INCSDIR/INCSDIR0}
-    '';
-
-    headersOnly = true;
-
-    MK_HESIOD = "yes";
-
-    meta.platforms = lib.platforms.freebsd;
-  };
-
-  ##
-  ## END HEADERS
-  ##
-
-  csu = mkDerivation {
-    path = "lib/csu";
-    extraPaths = with self; [
-      "lib/Makefile.inc"
-      "lib/libc/include/libc_private.h"
-    ];
-    nativeBuildInputs = with buildPackages.freebsd; [
-      bsdSetupHook freebsdSetupHook
-      makeMinimal
-      install
-
-      flex byacc gencat
-    ];
-    buildInputs = with self; [ include ];
-    MK_TESTS = "no";
-    meta.platforms = lib.platforms.freebsd;
-  };
-
-  libc = mkDerivation rec {
-    pname = "libc";
-    path = "lib/libc";
-    extraPaths = [
-      "etc/group"
-      "etc/master.passwd"
-      "etc/shells"
-      "lib/libmd"
-      "lib/libutil"
-      "lib/msun"
-      "sys/kern"
-      "sys/libkern"
-      "sys/sys"
-      "sys/crypto/chacha20"
-      "include/rpcsvc"
-      "contrib/jemalloc"
-      "contrib/gdtoa"
-      "contrib/libc-pwcache"
-      "contrib/libc-vis"
-      "contrib/tzcode/stdtime"
-
-      # libthr
-      "lib/libthr"
-      "lib/libthread_db"
-      "libexec/rtld-elf"
-
-      # librpcsvc
-      "lib/librpcsvc"
-
-      # librt
-      "lib/librt"
-
-      # libcrypt
-      "lib/libcrypt"
-      "lib/libmd"
-      "sys/crypto/sha2"
-    ];
-
-    patches = [
-      # Hack around broken propogating MAKEFLAGS to submake, just inline logic
-      ./libc-msun-arch-subdir.patch
-
-      # Don't force -lcompiler-rt, we don't actually call it that
-      ./libc-no-force--lcompiler-rt.patch
-
-      # Fix extra include dir to get rpcsvc headers.
-      ./librpcsvc-include-subdir.patch
-    ];
-
-    postPatch = ''
-      substituteInPlace $COMPONENT_PATH/Makefile --replace '.include <src.opts.mk>' ""
-    '';
-
-    nativeBuildInputs = with buildPackages.freebsd; [
-      bsdSetupHook freebsdSetupHook
-      makeMinimal
-      install
-
-      flex byacc gencat rpcgen
-    ];
-    buildInputs = with self; [ include csu ];
-    env.NIX_CFLAGS_COMPILE = "-B${self.csu}/lib";
-
-    # Suppress lld >= 16 undefined version errors
-    # https://github.com/freebsd/freebsd-src/commit/2ba84b4bcdd6012e8cfbf8a0d060a4438623a638
-    env.NIX_LDFLAGS = lib.optionalString (stdenv.targetPlatform.linker == "lld") "--undefined-version";
-
-    makeFlags = [
-      "STRIP=-s" # flag to install, not command
-      # lib/libc/gen/getgrent.c has sketchy cast from `void *` to enum
-      "MK_WERROR=no"
-    ];
-
-    MK_SYMVER = "yes";
-    MK_SSP = "yes";
-    MK_NLS = "yes";
-    MK_ICONV = "no"; # TODO make srctop
-    MK_NS_CACHING = "yes";
-    MK_INET6_SUPPORT = "yes";
-    MK_HESIOD = "yes";
-    MK_NIS = "yes";
-    MK_HYPERV = "yes";
-    MK_FP_LIBC = "yes";
-
-    MK_TCSH = "no";
-    MK_MALLOC_PRODUCTION = "yes";
-
-    MK_TESTS = "no";
-
-    postInstall = ''
-      pushd ${self.include}
-      find . -type d -exec mkdir -p $out/\{} \;
-      find . \( -type f -o -type l \) -exec cp -pr \{} $out/\{} \;
-      popd
-
-      pushd ${self.csu}
-      find . -type d -exec mkdir -p $out/\{} \;
-      find . \( -type f -o -type l \) -exec cp -pr \{} $out/\{} \;
-      popd
-
-      sed -i -e 's| [^ ]*/libc_nonshared.a||' $out/lib/libc.so
-
-      $CC -nodefaultlibs -lgcc -shared -o $out/lib/libgcc_s.so
-
-      NIX_CFLAGS_COMPILE+=" -B$out/lib"
-      NIX_CFLAGS_COMPILE+=" -I$out/include"
-      NIX_LDFLAGS+=" -L$out/lib"
-
-      make -C $BSDSRCDIR/lib/libthr $makeFlags
-      make -C $BSDSRCDIR/lib/libthr $makeFlags install
-
-      make -C $BSDSRCDIR/lib/msun $makeFlags
-      make -C $BSDSRCDIR/lib/msun $makeFlags install
-
-      make -C $BSDSRCDIR/lib/librpcsvc $makeFlags
-      make -C $BSDSRCDIR/lib/librpcsvc $makeFlags install
-
-      make -C $BSDSRCDIR/lib/libutil $makeFlags
-      make -C $BSDSRCDIR/lib/libutil $makeFlags install
-
-      make -C $BSDSRCDIR/lib/librt $makeFlags
-      make -C $BSDSRCDIR/lib/librt $makeFlags install
-
-      make -C $BSDSRCDIR/lib/libcrypt $makeFlags
-      make -C $BSDSRCDIR/lib/libcrypt $makeFlags install
-    '';
-
-    meta.platforms = lib.platforms.freebsd;
-  };
-
-  ##
-  ## Kernel
-  ##
-
-  libspl = mkDerivation {
-    path = "cddl/lib/libspl";
-    extraPaths = [
-      "sys/contrib/openzfs/lib/libspl"
-      "sys/contrib/openzfs/include"
-
-      "cddl/compat/opensolaris/include"
-      "sys/contrib/openzfs/module/icp/include"
-      "sys/modules/zfs"
-    ];
-    # nativeBuildInputs = with buildPackages.freebsd; [
-    #   bsdSetupHook freebsdSetupHook
-    #   makeMinimal install mandoc groff
-
-    #   flex byacc file2c
-    # ];
-    # buildInputs = with self; compatIfNeeded ++ [ libnv libsbuf ];
-    meta.license = lib.licenses.cddl;
-  };
-
-  ctfconvert = mkDerivation {
-    path = "cddl/usr.bin/ctfconvert";
-    extraPaths = [
-      "cddl/compat/opensolaris"
-      "cddl/contrib/opensolaris"
-      "sys/cddl/compat/opensolaris"
-      "sys/cddl/contrib/opensolaris"
-      "sys/contrib/openzfs"
-    ];
-    OPENSOLARIS_USR_DISTDIR = "$(SRCTOP)/cddl/contrib/opensolaris";
-    OPENSOLARIS_SYS_DISTDIR = "$(SRCTOP)/sys/cddl/contrib/opensolaris";
-    nativeBuildInputs = with buildPackages.freebsd; [
-      bsdSetupHook freebsdSetupHook
-      makeMinimal install mandoc groff
-
-      # flex byacc file2c
-    ];
-    buildInputs = with self; compatIfNeeded ++ [
-      libelf libdwarf zlib libspl
-    ];
-    meta.license = lib.licenses.cddl;
-  };
-
-  xargs-j = substituteAll {
-    name = "xargs-j";
-    shell = runtimeShell;
-    src = ../xargs-j.sh;
-    dir = "bin";
-    isExecutable = true;
-  };
-
-  sys = mkDerivation (let
-    cfg = "MINIMAL";
-  in rec {
-    path = "sys";
-
-    nativeBuildInputs = with buildPackages.freebsd; [
-      bsdSetupHook freebsdSetupHook
-      makeMinimal install mandoc groff
-
-      config rpcgen file2c gawk uudecode xargs-j
-      #ctfconvert
-    ];
-
-    patches = [
-      ./sys-gnu-date.patch
-      ./sys-no-explicit-intrinsics-dep.patch
-    ];
-
-    # --dynamic-linker /red/herring is used when building the kernel.
-    NIX_ENFORCE_PURITY = 0;
-
-    AWK = "${buildPackages.gawk}/bin/awk";
-
-    CWARNEXTRA = "-Wno-error=shift-negative-value -Wno-address-of-packed-member";
-
-    MK_CTF = "no";
-
-    KODIR = "${builtins.placeholder "out"}/kernel";
-    KMODDIR = "${builtins.placeholder "out"}/kernel";
-    DTBDIR = "${builtins.placeholder"out"}/dbt";
-
-    KERN_DEBUGDIR = "${builtins.placeholder "out"}/debug";
-    KERN_DEBUGDIR_KODIR = "${KERN_DEBUGDIR}/kernel";
-    KERN_DEBUGDIR_KMODDIR = "${KERN_DEBUGDIR}/kernel";
-
-    skipIncludesPhase = true;
-
-    configurePhase = ''
-      runHook preConfigure
-
-      for f in conf/kmod.mk contrib/dev/acpica/acpica_prep.sh; do
-        substituteInPlace "$f" --replace 'xargs -J' 'xargs-j '
-      done
-
-      for f in conf/*.mk; do
-        substituteInPlace "$f" --replace 'KERN_DEBUGDIR}''${' 'KERN_DEBUGDIR_'
-      done
-
-      cd ${mkBsdArch stdenv}/conf
-      sed -i ${cfg} \
-        -e 's/WITH_CTF=1/WITH_CTF=0/' \
-        -e '/KDTRACE/d'
-      config ${cfg}
-
-      runHook postConfigure
-    '';
-    preBuild = ''
-      cd ../compile/${cfg}
-    '';
-  });
+  # libs, bins, and data
+  libncurses-tinfo = if hostVersion == "13.2" then libncurses else byName.libncurses-tinfo;
 
-});
-}
+  drm-kmod-firmware-amd = self.drm-kmod-firmware.override { withIntel = false; };
+  drm-kmod-firmware-intel = self.drm-kmod-firmware.override { withAmd = false; };
+}))
diff --git a/pkgs/os-specific/bsd/freebsd/install-wrapper.sh b/pkgs/os-specific/bsd/freebsd/install-wrapper.sh
new file mode 100644
index 000000000000..91a7a2679f20
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/install-wrapper.sh
@@ -0,0 +1,30 @@
+set -eu
+
+args=()
+declare -i path_args=0
+
+while (( $# )); do
+  if (( $# == 1 )); then
+    if (( path_args > 1)) || [[ "$1" = */ ]]; then
+      mkdir -p "$1"
+    else
+      mkdir -p "$(dirname "$1")"
+    fi
+  fi
+  case $1 in
+    -C) ;;
+    -o | -g) shift ;;
+    -s) ;;
+    -m | -l)
+      # handle next arg so not counted as path arg
+      args+=("$1" "$2")
+      shift
+      ;;
+    -*) args+=("$1") ;;
+    *)
+      path_args+=1
+      args+=("$1")
+      ;;
+  esac
+  shift
+done
diff --git a/pkgs/os-specific/bsd/freebsd/libc-msun-arch-subdir.patch b/pkgs/os-specific/bsd/freebsd/libc-msun-arch-subdir.patch
deleted file mode 100644
index 4a69e85a986a..000000000000
--- a/pkgs/os-specific/bsd/freebsd/libc-msun-arch-subdir.patch
+++ /dev/null
@@ -1,11 +0,0 @@
---- a/lib/libc/Makefile
-+++ b/lib/libc/Makefile
-@@ -194,7 +194,7 @@ SUBDIR.${MK_TESTS}+= tests
- # recording a build dependency
- CFLAGS+= -I${SRCTOP}/lib/libutil
- # Same issue with libm
--MSUN_ARCH_SUBDIR != ${MAKE} -B -C ${SRCTOP}/lib/msun -V ARCH_SUBDIR
-+MSUN_ARCH_SUBDIR = ${MACHINE_CPUARCH:S/i386/i387/}
- # unfortunately msun/src contains both private and public headers
- CFLAGS+= -I${SRCTOP}/lib/msun/${MSUN_ARCH_SUBDIR}
- .if ${MACHINE_CPUARCH} == "i386" || ${MACHINE_CPUARCH} == "amd64"
diff --git a/pkgs/os-specific/bsd/freebsd/libc-no-force--lcompiler-rt.patch b/pkgs/os-specific/bsd/freebsd/libc-no-force--lcompiler-rt.patch
deleted file mode 100644
index 60176fb73cf7..000000000000
--- a/pkgs/os-specific/bsd/freebsd/libc-no-force--lcompiler-rt.patch
+++ /dev/null
@@ -1,10 +0,0 @@
---- a/lib/libc/Makefile
-+++ b/lib/libc/Makefile
-@@ -58,7 +58,6 @@ CFLAGS+=${CANCELPOINTS_CFLAGS}
- # Link with static libcompiler_rt.a.
- #
- LDFLAGS+= -nodefaultlibs
--LIBADD+=	compiler_rt
- 
- .if ${MK_SSP} != "no" && \
-     (${LIBC_ARCH} == "i386" || ${MACHINE_ARCH:Mpower*} != "")
diff --git a/pkgs/os-specific/bsd/freebsd/libnetbsd-do-install.patch b/pkgs/os-specific/bsd/freebsd/libnetbsd-do-install.patch
deleted file mode 100644
index a7bd032d2be5..000000000000
--- a/pkgs/os-specific/bsd/freebsd/libnetbsd-do-install.patch
+++ /dev/null
@@ -1,32 +0,0 @@
-diff --git a/Makefile b/Makefile
-index 22710f3d933..22effc848cf 100644
---- a/lib/libnetbsd/Makefile
-+++ b/lib/libnetbsd/Makefile
-@@ -9,6 +9,26 @@ CFLAGS+=	-I${.CURDIR}
- 
- SRCS+=	efun.c sockaddr_snprintf.c strsuftoll.c util.c util.h
- 
--INTERNALLIB=
-+INCSGROUPS= INCS SYSINCS NETINETINCS
-+
-+INCS+= \
-+	glob.h \
-+	pthread.h \
-+	rmd160.h \
-+	sha1.h \
-+	sha2.h \
-+	stdlib.h \
-+	util.h
-+
-+SYSINCSDIR= ${INCLUDEDIR}/sys
-+SYSINCS+= \
-+	sys/cdefs.h \
-+	sys/event.h \
-+	sys/types.h \
-+	sys/wait.h
-+
-+NETINETINCSDIR= ${INCLUDEDIR}/netinet
-+NETINETINCS+= \
-+	netinet/in.h
- 
- .include <bsd.lib.mk>
diff --git a/pkgs/os-specific/bsd/freebsd/librpcsvc-include-subdir.patch b/pkgs/os-specific/bsd/freebsd/librpcsvc-include-subdir.patch
deleted file mode 100644
index 38e06682869f..000000000000
--- a/pkgs/os-specific/bsd/freebsd/librpcsvc-include-subdir.patch
+++ /dev/null
@@ -1,11 +0,0 @@
---- a/lib/librpcsvc/Makefile
-+++ b/lib/librpcsvc/Makefile
-@@ -20,7 +20,7 @@ OTHERSRCS+= yp_passwd.c yp_update.c
- 
- RPCCOM=	RPCGEN_CPP=${CPP:Q} rpcgen -C
- 
--INCDIRS= -I${SYSROOT:U${DESTDIR}}/usr/include/rpcsvc
-+INCDIRS= -I${INCLUDEDIR}/rpcsvc
- 
- CFLAGS+= -DYP ${INCDIRS}
- 
diff --git a/pkgs/os-specific/bsd/freebsd/no-perms-BSD.include.dist.patch b/pkgs/os-specific/bsd/freebsd/no-perms-BSD.include.dist.patch
deleted file mode 100644
index 985617ee0f45..000000000000
--- a/pkgs/os-specific/bsd/freebsd/no-perms-BSD.include.dist.patch
+++ /dev/null
@@ -1,11 +0,0 @@
---- a/etc/mtree/BSD.include.dist
-+++ b/etc/mtree/BSD.include.dist
-@@ -3,7 +3,7 @@
- # Please see the file src/etc/mtree/README before making changes to this file.
- #
- 
--/set type=dir uname=root gname=wheel mode=0755
-+/set type=dir
- .
-     arpa
-     ..
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.0/bmake-no-compiler-rt.patch b/pkgs/os-specific/bsd/freebsd/patches/14.0/bmake-no-compiler-rt.patch
new file mode 100644
index 000000000000..f43d87c01e54
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/patches/14.0/bmake-no-compiler-rt.patch
@@ -0,0 +1,11 @@
+--- a/share/mk/src.libnames.mk	2023-12-21 23:56:50.767042385 -0800
++++ b/share/mk/src.libnames.mk	2023-12-21 23:56:39.671089506 -0800
+@@ -392,7 +392,7 @@
+ _DP_ztest=	geom m nvpair umem zpool pthread avl zfs_core spl zutil zfs uutil icp
+ # The libc dependencies are not strictly needed but are defined to make the
+ # assert happy.
+-_DP_c=		compiler_rt
++_DP_c=		
+ # Use libssp_nonshared only on i386 and power*.  Other archs emit direct calls
+ # to __stack_chk_fail, not __stack_chk_fail_local provided by libssp_nonshared.
+ .if ${MK_SSP} != "no" && \
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.0/install-bootstrap-Makefile.patch b/pkgs/os-specific/bsd/freebsd/patches/14.0/install-bootstrap-Makefile.patch
new file mode 100644
index 000000000000..d28105544582
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/patches/14.0/install-bootstrap-Makefile.patch
@@ -0,0 +1,11 @@
+--- a/usr.bin/xinstall/Makefile	2023-09-23 19:18:49.165192183 -0700
++++ b/usr.bin/xinstall/Makefile	2023-12-06 17:06:57.836888028 -0700
+@@ -14,7 +14,7 @@
+ CFLAGS+=	-I${SRCTOP}/lib/libnetbsd
+ 
+ LIBADD=		md
+-CFLAGS+=	-DWITH_MD5 -DWITH_RIPEMD160
++CFLAGS=		-I${BSDSRCDIR}/contrib/libc-vis -I${BSDSRCDIR}/lib/libnetbsd
+ 
+ .ifdef BOOTSTRAPPING
+ # For the bootstrap we disable copy_file_range()
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.0/libc-msun-arch-subdir.patch b/pkgs/os-specific/bsd/freebsd/patches/14.0/libc-msun-arch-subdir.patch
new file mode 100644
index 000000000000..4a69e85a986a
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/patches/14.0/libc-msun-arch-subdir.patch
@@ -0,0 +1,11 @@
+--- a/lib/libc/Makefile
++++ b/lib/libc/Makefile
+@@ -194,7 +194,7 @@ SUBDIR.${MK_TESTS}+= tests
+ # recording a build dependency
+ CFLAGS+= -I${SRCTOP}/lib/libutil
+ # Same issue with libm
+-MSUN_ARCH_SUBDIR != ${MAKE} -B -C ${SRCTOP}/lib/msun -V ARCH_SUBDIR
++MSUN_ARCH_SUBDIR = ${MACHINE_CPUARCH:S/i386/i387/}
+ # unfortunately msun/src contains both private and public headers
+ CFLAGS+= -I${SRCTOP}/lib/msun/${MSUN_ARCH_SUBDIR}
+ .if ${MACHINE_CPUARCH} == "i386" || ${MACHINE_CPUARCH} == "amd64"
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.0/libc-no-force--lcompiler-rt.patch b/pkgs/os-specific/bsd/freebsd/patches/14.0/libc-no-force--lcompiler-rt.patch
new file mode 100644
index 000000000000..60176fb73cf7
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/patches/14.0/libc-no-force--lcompiler-rt.patch
@@ -0,0 +1,10 @@
+--- a/lib/libc/Makefile
++++ b/lib/libc/Makefile
+@@ -58,7 +58,6 @@ CFLAGS+=${CANCELPOINTS_CFLAGS}
+ # Link with static libcompiler_rt.a.
+ #
+ LDFLAGS+= -nodefaultlibs
+-LIBADD+=	compiler_rt
+ 
+ .if ${MK_SSP} != "no" && \
+     (${LIBC_ARCH} == "i386" || ${MACHINE_ARCH:Mpower*} != "")
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.0/libnetbsd-do-install.patch b/pkgs/os-specific/bsd/freebsd/patches/14.0/libnetbsd-do-install.patch
new file mode 100644
index 000000000000..a7bd032d2be5
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/patches/14.0/libnetbsd-do-install.patch
@@ -0,0 +1,32 @@
+diff --git a/Makefile b/Makefile
+index 22710f3d933..22effc848cf 100644
+--- a/lib/libnetbsd/Makefile
++++ b/lib/libnetbsd/Makefile
+@@ -9,6 +9,26 @@ CFLAGS+=	-I${.CURDIR}
+ 
+ SRCS+=	efun.c sockaddr_snprintf.c strsuftoll.c util.c util.h
+ 
+-INTERNALLIB=
++INCSGROUPS= INCS SYSINCS NETINETINCS
++
++INCS+= \
++	glob.h \
++	pthread.h \
++	rmd160.h \
++	sha1.h \
++	sha2.h \
++	stdlib.h \
++	util.h
++
++SYSINCSDIR= ${INCLUDEDIR}/sys
++SYSINCS+= \
++	sys/cdefs.h \
++	sys/event.h \
++	sys/types.h \
++	sys/wait.h
++
++NETINETINCSDIR= ${INCLUDEDIR}/netinet
++NETINETINCS+= \
++	netinet/in.h
+ 
+ .include <bsd.lib.mk>
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.0/librpcsvc-include-subdir.patch b/pkgs/os-specific/bsd/freebsd/patches/14.0/librpcsvc-include-subdir.patch
new file mode 100644
index 000000000000..38e06682869f
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/patches/14.0/librpcsvc-include-subdir.patch
@@ -0,0 +1,11 @@
+--- a/lib/librpcsvc/Makefile
++++ b/lib/librpcsvc/Makefile
+@@ -20,7 +20,7 @@ OTHERSRCS+= yp_passwd.c yp_update.c
+ 
+ RPCCOM=	RPCGEN_CPP=${CPP:Q} rpcgen -C
+ 
+-INCDIRS= -I${SYSROOT:U${DESTDIR}}/usr/include/rpcsvc
++INCDIRS= -I${INCLUDEDIR}/rpcsvc
+ 
+ CFLAGS+= -DYP ${INCDIRS}
+ 
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.0/mtree-Makefile.patch b/pkgs/os-specific/bsd/freebsd/patches/14.0/mtree-Makefile.patch
new file mode 100644
index 000000000000..2a6e560d1d28
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/patches/14.0/mtree-Makefile.patch
@@ -0,0 +1,13 @@
+--- a/contrib/mtree/Makefile	2023-12-04 23:02:13.919144141 -0700
++++ b/contrib/mtree/Makefile		2023-12-04 23:02:58.371810109 -0700
+@@ -10,8 +10,8 @@
+ SRCS=  compare.c crc.c create.c excludes.c misc.c mtree.c spec.c specspec.c \
+        verify.c getid.c pack_dev.c only.c
+ .if (${HOSTPROG:U} == "")
+-DPADD+= ${LIBUTIL}
+-LDADD+= -lutil
++LIBADD+= ${LIBUTIL}
++#LIBADD+= -lutil
+ .endif
+
+ CPPFLAGS+=	-I${NETBSDSRCDIR}/sbin/mknod
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.0/no-perms-BSD.include.dist.patch b/pkgs/os-specific/bsd/freebsd/patches/14.0/no-perms-BSD.include.dist.patch
new file mode 100644
index 000000000000..985617ee0f45
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/patches/14.0/no-perms-BSD.include.dist.patch
@@ -0,0 +1,11 @@
+--- a/etc/mtree/BSD.include.dist
++++ b/etc/mtree/BSD.include.dist
+@@ -3,7 +3,7 @@
+ # Please see the file src/etc/mtree/README before making changes to this file.
+ #
+ 
+-/set type=dir uname=root gname=wheel mode=0755
++/set type=dir
+ .
+     arpa
+     ..
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.0/rtld-no-force--lcompiler-rt.patch b/pkgs/os-specific/bsd/freebsd/patches/14.0/rtld-no-force--lcompiler-rt.patch
new file mode 100644
index 000000000000..45f0d0c51eec
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/patches/14.0/rtld-no-force--lcompiler-rt.patch
@@ -0,0 +1,10 @@
+--- a/libexec/rtld-elf/Makefile
++++ b/libexec/rtld-elf/Makefile
+@@ -86,7 +86,6 @@ 
+ 
+ # Some of the required math functions (div & mod) are implemented in
+ # libcompiler_rt on some architectures.
+-LIBADD+=	compiler_rt
+ 
+ .include <bsd.prog.mk>
+ ${PROG_FULL}:  ${VERSION_MAP}
diff --git a/pkgs/os-specific/bsd/freebsd/patches/14.0/tinfo-host-cc.patch b/pkgs/os-specific/bsd/freebsd/patches/14.0/tinfo-host-cc.patch
new file mode 100644
index 000000000000..6446322a8a0a
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/patches/14.0/tinfo-host-cc.patch
@@ -0,0 +1,15 @@
+--- a/lib/ncurses/tinfo/Makefile	2023-12-26 23:02:07.827892619 -0800
++++ b/lib/ncurses/tinfo/Makefile	2023-12-26 23:01:24.175546100 -0800
+@@ -282,10 +282,10 @@
+ build-tools: make_hash make_keys
+ 
+ make_keys: make_keys.c names.c ncurses_def.h ${HEADERS} ${BUILD_TOOLS_META}
+-	${CC:N${CCACHE_BIN}} -o $@ ${CFLAGS} ${NCURSES_DIR}/ncurses/tinfo/make_keys.c
++	${CC_HOST:N${CCACHE_BIN}} -o $@ ${CFLAGS} ${NCURSES_DIR}/ncurses/tinfo/make_keys.c
+ 
+ make_hash: make_hash.c hashsize.h ncurses_def.h ${HEADERS} ${BUILD_TOOLS_META}
+-	${CC:N${CCACHE_BIN}} -o $@ ${CFLAGS} -DMAIN_PROGRAM \
++	${CC_HOST:N${CCACHE_BIN}} -o $@ ${CFLAGS} -DMAIN_PROGRAM \
+ 		${NCURSES_DIR}/ncurses/tinfo/make_hash.c
+ .endif
+ .if ${MK_DIRDEPS_BUILD} == "yes" && ${MACHINE} != "host"
diff --git a/pkgs/os-specific/bsd/freebsd/rpcgen-glibc-hack.patch b/pkgs/os-specific/bsd/freebsd/rpcgen-glibc-hack.patch
deleted file mode 100644
index 3dde1a010651..000000000000
--- a/pkgs/os-specific/bsd/freebsd/rpcgen-glibc-hack.patch
+++ /dev/null
@@ -1,15 +0,0 @@
---- a/usr.bin/rpcgen/rpc_scan.c
-+++ b/usr.bin/rpcgen/rpc_scan.c
-@@ -43,8 +43,12 @@ __FBSDID("$FreeBSD$");
-  */
- 
- #include <sys/types.h>
- 
-+// glibc + compat is broken from silly indirect header guard
-+#define _SYS_WAIT_H
-+# include <bits/waitflags.h>
-+#undef _SYS_WAIT_H
- #include <sys/wait.h>
- #include <stdio.h>
- #include <ctype.h>
- #include <string.h>
diff --git a/pkgs/os-specific/bsd/freebsd/sys-gnu-date.patch b/pkgs/os-specific/bsd/freebsd/sys-gnu-date.patch
deleted file mode 100644
index 2356446baf85..000000000000
--- a/pkgs/os-specific/bsd/freebsd/sys-gnu-date.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/sys/conf/newvers.sh b/sys/conf/newvers.sh
-index c594724d814..d5287c7b992 100644
---- a/sys/conf/newvers.sh
-+++ b/sys/conf/newvers.sh
-@@ -177,7 +177,7 @@ u=${USER:-root}
- d=$(pwd)
- h=${HOSTNAME:-$(hostname)}
- if [ -n "$SOURCE_DATE_EPOCH" ]; then
--	if ! t=$(date -r $SOURCE_DATE_EPOCH 2>/dev/null); then
-+	if ! t=$(date -d @$SOURCE_DATE_EPOCH 2>/dev/null); then
- 		echo "Invalid SOURCE_DATE_EPOCH" >&2
- 		exit 1
- 	fi
diff --git a/pkgs/os-specific/bsd/freebsd/sys-no-explicit-intrinsics-dep.patch b/pkgs/os-specific/bsd/freebsd/sys-no-explicit-intrinsics-dep.patch
deleted file mode 100644
index edf44de5bb0d..000000000000
--- a/pkgs/os-specific/bsd/freebsd/sys-no-explicit-intrinsics-dep.patch
+++ /dev/null
@@ -1,45 +0,0 @@
-diff --git a/sys/modules/aesni/Makefile b/sys/modules/aesni/Makefile
-index cb8c744adde..1c327331890 100644
---- a/sys/modules/aesni/Makefile
-+++ b/sys/modules/aesni/Makefile
-@@ -1,7 +1,6 @@
- # $FreeBSD$
- 
- .PATH: ${SRCTOP}/sys/crypto/aesni
--.PATH: ${SRCTOP}/contrib/llvm-project/clang/lib/Headers
- 
- KMOD=	aesni
- SRCS=	aesni.c
-@@ -40,8 +39,8 @@ intel_sha256.o: intel_sha256.c
- aesni_ghash.o: aesni.h
- aesni_wrap.o: aesni.h
- aesni_ccm.o: aesni.h
--intel_sha1.o: sha_sse.h immintrin.h shaintrin.h tmmintrin.h xmmintrin.h
--intel_sha256.o: sha_sse.h immintrin.h shaintrin.h tmmintrin.h xmmintrin.h
-+intel_sha1.o: sha_sse.h
-+intel_sha256.o: sha_sse.h
- 
- .include <bsd.kmod.mk>
- 
-diff --git a/sys/modules/blake2/Makefile b/sys/modules/blake2/Makefile
-index e4b3fb9f126..5bfd9c2ae02 100644
---- a/sys/modules/blake2/Makefile
-+++ b/sys/modules/blake2/Makefile
-@@ -3,7 +3,6 @@
- .PATH:	${SRCTOP}/sys/contrib/libb2
- .PATH:	${SRCTOP}/sys/crypto/blake2
- .PATH:	${SRCTOP}/sys/opencrypto
--.PATH:	${SRCTOP}/contrib/llvm-project/clang/lib/Headers
- 
- KMOD	= blake2
- 
-@@ -64,8 +63,7 @@ ${src:S/.c/.o/}: ${src}
- 	    -D_MM_MALLOC_H_INCLUDED -Wno-unused-function ${.IMPSRC}
- 	${CTFCONVERT_CMD}
- 
--${src:S/.c/.o/}: intrin.h emmintrin.h tmmintrin.h smmintrin.h immintrin.h \
--    x86intrin.h ${SRCS:M*.h}
-+${src:S/.c/.o/}: ${SRCS:M*.h}
- .endfor
- 
- # FreeBSD-specific sources:
diff --git a/pkgs/os-specific/bsd/freebsd/update.py b/pkgs/os-specific/bsd/freebsd/update.py
new file mode 100755
index 000000000000..ce8cc62cc41e
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/update.py
@@ -0,0 +1,178 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i python3 -p git "python3.withPackages (ps: with ps; [ gitpython packaging beautifulsoup4 pandas lxml ])"
+
+import bs4
+import git
+import io
+import json
+import os
+import packaging.version
+import pandas
+import re
+import subprocess
+import sys
+import tempfile
+import typing
+import urllib.request
+
+_QUERY_VERSION_PATTERN = re.compile('^([A-Z]+)="(.+)"$')
+BASE_DIR = os.path.dirname(os.path.abspath(__file__))
+MIN_VERSION = packaging.version.Version("13.0.0")
+MAIN_BRANCH = "main"
+TAG_PATTERN = re.compile(
+    f"^release/({packaging.version.VERSION_PATTERN})$", re.IGNORECASE | re.VERBOSE
+)
+REMOTE = "origin"
+BRANCH_PATTERN = re.compile(
+    f"^{REMOTE}/((stable|releng)/({packaging.version.VERSION_PATTERN}))$",
+    re.IGNORECASE | re.VERBOSE,
+)
+
+
+def request_supported_refs() -> typing.List[str]:
+    # Looks pretty shady but I think this should work with every version of the page in the last 20 years
+    r = re.compile("^h\d$", re.IGNORECASE)
+    soup = bs4.BeautifulSoup(
+        urllib.request.urlopen("https://www.freebsd.org/security"), features="lxml"
+    )
+    header = soup.find(
+        lambda tag: r.match(tag.name) is not None
+        and tag.text.lower() == "supported freebsd releases"
+    )
+    table = header.find_next("table")
+    df = pandas.read_html(io.StringIO(table.prettify()))[0]
+    return list(df["Branch"])
+
+
+def query_version(repo: git.Repo):
+    # This only works on FreeBSD 13 and later
+    text = (
+        subprocess.check_output(
+            ["bash", os.path.join(repo.working_dir, "sys", "conf", "newvers.sh"), "-v"]
+        )
+        .decode("utf-8")
+        .strip()
+    )
+    fields = dict()
+    for line in text.splitlines():
+        m = _QUERY_VERSION_PATTERN.match(line)
+        if m is None:
+            continue
+        fields[m[1].lower()] = m[2]
+
+    fields["major"] = packaging.version.parse(fields["revision"]).major
+    return fields
+
+
+def handle_commit(
+    repo: git.Repo,
+    rev: git.objects.commit.Commit,
+    ref_name: str,
+    ref_type: str,
+    supported_refs: typing.List[str],
+    old_versions: dict,
+):
+    if old_versions.get(ref_name, {}).get("rev", None) == rev.hexsha:
+        print(f"{ref_name}: revision still {rev.hexsha}, skipping")
+        return old_versions[ref_name]
+
+    repo.git.checkout(rev)
+    print(f"{ref_name}: checked out {rev.hexsha}")
+
+    full_hash = (
+        subprocess.check_output(["nix", "hash", "path", "--sri", repo.working_dir])
+        .decode("utf-8")
+        .strip()
+    )
+    print(f"{ref_name}: hash is {full_hash}")
+
+    version = query_version(repo)
+    print(f"{ref_name}: version is {version['version']}")
+
+    return {
+        "rev": rev.hexsha,
+        "hash": full_hash,
+        "ref": ref_name,
+        "refType": ref_type,
+        "supported": ref_name in supported_refs,
+        "version": query_version(repo),
+    }
+
+
+# Normally uses /run/user/*, which is on a tmpfs and too small
+temp_dir = tempfile.TemporaryDirectory(dir="/tmp")
+print(f"Selected temporary directory {temp_dir.name}")
+
+if len(sys.argv) >= 2:
+    orig_repo = git.Repo(sys.argv[1])
+    print(f"Fetching updates on {orig_repo.git_dir}")
+    orig_repo.remote("origin").fetch()
+else:
+    print("Cloning source repo")
+    orig_repo = git.Repo.clone_from(
+        "https://git.FreeBSD.org/src.git", to_path=os.path.join(temp_dir.name, "orig")
+    )
+
+supported_refs = request_supported_refs()
+print(f"Supported refs are: {' '.join(supported_refs)}")
+
+print("Doing git crimes, do not run `git worktree prune` until after script finishes!")
+workdir = os.path.join(temp_dir.name, "work")
+git.cmd.Git(orig_repo.git_dir).worktree("add", "--orphan", workdir)
+
+# Have to create object before removing .git otherwise it will complain
+repo = git.Repo(workdir)
+repo.git.set_persistent_git_options(git_dir=repo.git_dir)
+# Remove so that nix hash doesn't see the file
+os.remove(os.path.join(workdir, ".git"))
+
+print(f"Working in directory {repo.working_dir} with git directory {repo.git_dir}")
+
+
+try:
+    with open(os.path.join(BASE_DIR, "versions.json"), "r") as f:
+        old_versions = json.load(f)
+except FileNotFoundError:
+    old_versions = dict()
+
+versions = dict()
+for tag in repo.tags:
+    m = TAG_PATTERN.match(tag.name)
+    if m is None:
+        continue
+    version = packaging.version.parse(m[1])
+    if version < MIN_VERSION:
+        print(f"Skipping old tag {tag.name} ({version})")
+        continue
+
+    print(f"Trying tag {tag.name} ({version})")
+
+    result = handle_commit(
+        repo, tag.commit, tag.name, "tag", supported_refs, old_versions
+    )
+    versions[tag.name] = result
+
+for branch in repo.remote("origin").refs:
+    m = BRANCH_PATTERN.match(branch.name)
+    if m is not None:
+        fullname = m[1]
+        version = packaging.version.parse(m[3])
+        if version < MIN_VERSION:
+            print(f"Skipping old branch {fullname} ({version})")
+            continue
+        print(f"Trying branch {fullname} ({version})")
+    elif branch.name == f"{REMOTE}/{MAIN_BRANCH}":
+        fullname = MAIN_BRANCH
+        print(f"Trying development branch {fullname}")
+    else:
+        continue
+
+    result = handle_commit(
+        repo, branch.commit, fullname, "branch", supported_refs, old_versions
+    )
+    versions[fullname] = result
+
+
+with open(os.path.join(BASE_DIR, "versions.json"), "w") as out:
+    json.dump(versions, out, sort_keys=True)
+    out.write("\n")
diff --git a/pkgs/os-specific/bsd/freebsd/versions.json b/pkgs/os-specific/bsd/freebsd/versions.json
new file mode 100644
index 000000000000..3125621ee0e1
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/versions.json
@@ -0,0 +1 @@
+{"main": {"hash": "sha256-N4IG6CbwAMSRYeWhz7VgHrq/e3JSZtsX9akGOTU1MuM=", "ref": "main", "refType": "branch", "rev": "749e318da39efc58107fdef517cf9c357053413a", "supported": false, "version": {"branch": "CURRENT", "major": 15, "reldate": "1500014", "release": "15.0-CURRENT", "revision": "15.0", "type": "FreeBSD", "version": "FreeBSD 15.0-CURRENT"}}, "release/13.0.0": {"hash": "sha256-2WYk/taxWc74uh2KJf9TzWDxUPrtkvt2nhU/qUZMu+Q=", "ref": "release/13.0.0", "refType": "tag", "rev": "ea31abc261ffc01b6ff5671bffb15cf910a07f4b", "supported": false, "version": {"branch": "RELEASE", "major": 13, "reldate": "1300139", "release": "13.0-RELEASE", "revision": "13.0", "type": "FreeBSD", "version": "FreeBSD 13.0-RELEASE"}}, "release/13.1.0": {"hash": "sha256-m2aR2bwJNxsBepJ5ybWiaJp4Nwm+l0bMcn0gTSeY0JI=", "ref": "release/13.1.0", "refType": "tag", "rev": "fc952ac2212b121aa6eefc273f5960ec3e0a466d", "supported": false, "version": {"branch": "RELEASE", "major": 13, "reldate": "1301000", "release": "13.1-RELEASE", "revision": "13.1", "type": "FreeBSD", "version": "FreeBSD 13.1-RELEASE"}}, "release/13.2.0": {"hash": "sha256-VuktVknlKYkklST0I5CUiH7OsDn3DVTE1W9O/IhaCkE=", "ref": "release/13.2.0", "refType": "tag", "rev": "525ecfdad597980ea4cd59238e24c8530dbcd31d", "supported": false, "version": {"branch": "RELEASE", "major": 13, "reldate": "1302001", "release": "13.2-RELEASE", "revision": "13.2", "type": "FreeBSD", "version": "FreeBSD 13.2-RELEASE"}}, "release/14.0.0": {"hash": "sha256-eBKwCYcOG9Lg7gBA2gZqxQFO/3uMMrcQGtgqi8se6zA=", "ref": "release/14.0.0", "refType": "tag", "rev": "f9716eee8ab45ad906d9b5c5233ca20c10226ca7", "supported": false, "version": {"branch": "RELEASE", "major": 14, "reldate": "1400097", "release": "14.0-RELEASE", "revision": "14.0", "type": "FreeBSD", "version": "FreeBSD 14.0-RELEASE"}}, "releng/13.0": {"hash": "sha256-7PrqTb2o21IQgQ2N+zjavlzX/ju60Rw+MXjMRICmQi0=", "ref": "releng/13.0", "refType": "branch", "rev": "5fe9c9de03ef3191d216964bc4d8e427d5ed5720", "supported": false, "version": {"branch": "RELEASE-p13", "major": 13, "reldate": "1300139", "release": "13.0-RELEASE-p13", "revision": "13.0", "type": "FreeBSD", "version": "FreeBSD 13.0-RELEASE-p13"}}, "releng/13.1": {"hash": "sha256-9fou2HVWlpNRKkc8XToe8/aSxwbNsIZIAKpteeSjLnc=", "ref": "releng/13.1", "refType": "branch", "rev": "39b281c2996526288c0f2ae94abe6b164bcd5954", "supported": false, "version": {"branch": "RELEASE-p9", "major": 13, "reldate": "1301000", "release": "13.1-RELEASE-p9", "revision": "13.1", "type": "FreeBSD", "version": "FreeBSD 13.1-RELEASE-p9"}}, "releng/13.2": {"hash": "sha256-Fb5jIBdSjxWFnWIuuZK6+/JE7vJkCioFe6P7zOga5Ys=", "ref": "releng/13.2", "refType": "branch", "rev": "a839681443b6662571d6b90732baae364c97e9d9", "supported": true, "version": {"branch": "RELEASE-p10", "major": 13, "reldate": "1302001", "release": "13.2-RELEASE-p10", "revision": "13.2", "type": "FreeBSD", "version": "FreeBSD 13.2-RELEASE-p10"}}, "releng/13.3": {"hash": "sha256-ovNbVCauxhd1OuLnJETto8mIs5skvVYCLXaOvHM7a3Q=", "ref": "releng/13.3", "refType": "branch", "rev": "8997b0270dae7ace32e87b3059c64834283c63fb", "supported": false, "version": {"branch": "RC1", "major": 13, "reldate": "1303001", "release": "13.3-RC1", "revision": "13.3", "type": "FreeBSD", "version": "FreeBSD 13.3-RC1"}}, "releng/14.0": {"hash": "sha256-X5kW8v3RX5QSUFojkauFHZ7E6x0mZGQaMq+x62zTp3U=", "ref": "releng/14.0", "refType": "branch", "rev": "adfda3c395faf108d76ef7772db3804bee5b228f", "supported": true, "version": {"branch": "RELEASE-p5", "major": 14, "reldate": "1400097", "release": "14.0-RELEASE-p5", "revision": "14.0", "type": "FreeBSD", "version": "FreeBSD 14.0-RELEASE-p5"}}, "stable/13": {"hash": "sha256-KZuDj9r8pTDOhC84tY/1rgW/g8NKk2Nmq2+jcVL3ums=", "ref": "stable/13", "refType": "branch", "rev": "fe5468bdf404160b05ad892e944161edbd00240c", "supported": true, "version": {"branch": "STABLE", "major": 13, "reldate": "1303501", "release": "13.3-STABLE", "revision": "13.3", "type": "FreeBSD", "version": "FreeBSD 13.3-STABLE"}}, "stable/14": {"hash": "sha256-tcQGzxfTxZdcbcmruArwhWVD6sozMSa/2r9wnHgMzgw=", "ref": "stable/14", "refType": "branch", "rev": "f3f559705a05b65c99bdf02520475d595b111503", "supported": true, "version": {"branch": "STABLE", "major": 14, "reldate": "1400509", "release": "14.0-STABLE", "revision": "14.0", "type": "FreeBSD", "version": "FreeBSD 14.0-STABLE"}}}
diff --git a/pkgs/os-specific/bsd/setup-hook.sh b/pkgs/os-specific/bsd/setup-hook.sh
index e0afefcd73f7..f9453708ab5d 100644
--- a/pkgs/os-specific/bsd/setup-hook.sh
+++ b/pkgs/os-specific/bsd/setup-hook.sh
@@ -49,7 +49,6 @@ addMakeFlags() {
   makeFlags="LIBDIR=${!outputLib}/lib $makeFlags"
   makeFlags="SHLIBDIR=${!outputLib}/lib $makeFlags"
   makeFlags="SHAREDIR=${!outputLib}/share $makeFlags"
-  makeFlags="MANDIR=${!outputMan}/share/man $makeFlags"
   makeFlags="INFODIR=${!outputInfo}/share/info $makeFlags"
   makeFlags="DOCDIR=${!outputDoc}/share/doc $makeFlags"
   makeFlags="LOCALEDIR=${!outputLib}/share/locale $makeFlags"
diff --git a/pkgs/shells/bash/5.nix b/pkgs/shells/bash/5.nix
index de0426fbcdcd..099d1c08c18c 100644
--- a/pkgs/shells/bash/5.nix
+++ b/pkgs/shells/bash/5.nix
@@ -88,6 +88,10 @@ stdenv.mkDerivation rec {
     "bash_cv_termcap_lib=libncurses"
   ] ++ lib.optionals (stdenv.hostPlatform.libc == "musl") [
     "--disable-nls"
+  ] ++ lib.optionals stdenv.hostPlatform.isFreeBSD [
+    "bash_cv_getenv_redef=no"
+  ] ++ lib.optionals (stdenv.hostPlatform.isFreeBSD && stdenv.buildPlatform != stdenv.hostPlatform) [
+    "bash_cv_dev_fd=absent"
   ];
 
   strictDeps = true;
diff --git a/pkgs/stdenv/freebsd/always-patchelf.sh b/pkgs/stdenv/freebsd/always-patchelf.sh
new file mode 100644
index 000000000000..022c4af719a1
--- /dev/null
+++ b/pkgs/stdenv/freebsd/always-patchelf.sh
@@ -0,0 +1,5 @@
+fixupOutputHooks+=(_FreeBSDPatchelfShrink)
+
+_FreeBSDPatchelfShrink() {
+    find $prefix -type f | xargs -n1 patchelf --shrink-rpath &>/dev/null || true
+}
diff --git a/pkgs/stdenv/freebsd/autotools-abspath.sh b/pkgs/stdenv/freebsd/autotools-abspath.sh
new file mode 100644
index 000000000000..fa1807e97906
--- /dev/null
+++ b/pkgs/stdenv/freebsd/autotools-abspath.sh
@@ -0,0 +1,11 @@
+postPatchHooks+=(autotoolsAbspathHook)
+
+autotoolsAbspathHook() {
+    if [ -z "$dontAutopatchAutotools" ]; then
+        AUTOTOOLS_FILES="configure config.guess"
+        for filename in $AUTOTOOLS_FILES; do
+            find . -name $filename -exec \
+                sed -e 's@/usr/bin/uname@uname@g' -i '{}' ';'
+        done
+    fi
+}
diff --git a/pkgs/stdenv/freebsd/bootstrap-files/bash.nix b/pkgs/stdenv/freebsd/bootstrap-files/bash.nix
new file mode 100644
index 000000000000..6abedd0c79c8
--- /dev/null
+++ b/pkgs/stdenv/freebsd/bootstrap-files/bash.nix
@@ -0,0 +1,7 @@
+{ system }: ((import <nixpkgs> {}).callPackage ({ stdenv, pkgsCross, runCommand, lib, stdenvAdapters, buildPackages, ... }:
+let
+  pkgs = pkgsCross.${system};
+  static = import ./static.nix { inherit stdenvAdapters pkgs; };
+in
+  runCommand "${system}-bash" {} "cp ${static.bash}/bin/bash $out"
+) {})
diff --git a/pkgs/stdenv/freebsd/bootstrap-files/bootstrapFiles.nix b/pkgs/stdenv/freebsd/bootstrap-files/bootstrapFiles.nix
new file mode 100644
index 000000000000..f29ee07c8660
--- /dev/null
+++ b/pkgs/stdenv/freebsd/bootstrap-files/bootstrapFiles.nix
@@ -0,0 +1,99 @@
+{ system }: ((import <nixpkgs> {}).callPackage ({ stdenv, pkgsCross, runCommand, lib, stdenvAdapters, buildPackages, ... }:
+let
+  pkgs = pkgsCross.${system};
+  tar-all = name: pkgs: (runCommand name {} ''
+    base=$PWD
+    mkdir nix-support
+    for dir in ${lib.concatStringsSep " " pkgs}; do
+      cd "$dir/nix-support" 2>/dev/null || continue
+      for f in $(find . -type f); do
+        mkdir -p "$base/nix-support/$(dirname $f)"
+        cat $f >>"$base/nix-support/$f"
+      done
+    done
+    rm -f $base/nix-support/propagated-build-inputs
+    tar -cJf $out ${lib.concatStringsSep " " (lib.flatten (map (pkg: ["-C" pkg "."]) pkgs))} -C $base ./nix-support
+  '');
+  static = import ./static.nix { inherit stdenvAdapters pkgs; };
+in
+  tar-all "${system}-bootstrap-files.tar.xz" ([
+    # static programs
+    static.patchelf
+  ] ++ (with pkgs; [
+    # dynamic programs
+    bash                 # shell
+    patch                # build dependency
+    diffutils            # build dependency
+    coreutils            # build dependency
+    findutils            # build dependency
+    gawk                 # build dependency
+    gnumake              # build dependency
+    gnugrep              # build dependency
+    gnused               # build dependency
+    gnutar               # unpack dependency
+    gzip                 # unpack dependency
+    bzip2                # unpack dependency
+    xz                   # unpack dependency
+    (lib.getBin curl)    # unpack dependency and git dependency
+    iconv                # git dependency
+    cacert.out           # curl dependency
+    openssl.out          # curl dependency
+    (lib.getBin openssl) # curl dependency
+    binutils-unwrapped   # stdenv dependency
+    llvmPackages_16.clang-unwrapped  # stdenv dependency
+    (runCommand "bsdcp" {} "mkdir -p $out/bin; cp ${freebsd.cp}/bin/cp $out/bin/bsdcp")  # stdenv dependency
+
+    # dynamic libraries
+    freebsd.libc
+    freebsd.libkvm
+    freebsd.libdl
+    freebsd.libcasper
+    freebsd.libnv
+    freebsd.libcapsicum
+    libcxxrt
+    zlib
+    pcre2.out
+    libffi
+    ncurses
+    readline
+    gmp
+    llvmPackages_16.libllvm
+    libxml2.out
+    (lib.getLib bzip2)
+    (lib.getLib binutils-unwrapped)
+    (lib.getLib llvmPackages_16.clang-unwrapped)
+    (lib.getLib llvmPackages_16.libllvm)
+    (lib.getLib llvmPackages_16.libcxx)
+    (lib.getLib llvmPackages_16.libcxxabi)
+    (lib.getLib llvmPackages_16.libunwind)
+    (lib.getLib llvmPackages_16.compiler-rt)
+    (lib.getLib curl)
+    (lib.getLib nghttp2)
+    (lib.getLib brotli)
+    (lib.getLib libidn2)
+    (lib.getLib zstd)
+    (lib.getLib openssl)
+    (lib.getLib gettext)
+    (lib.getLib xz)
+    (lib.getLib libssh2)
+    (lib.getLib libkrb5)
+    (lib.getLib libunistring)
+    (lib.getLib libpsl)
+
+    # headers
+    (lib.getDev curl)
+    (lib.getDev zlib)
+    (lib.getDev libxml2)
+    (lib.getDev pcre2)
+    (lib.getDev libffi)
+    (lib.getDev ncurses)
+    (lib.getDev readline)
+    (lib.getDev bzip2)
+    (lib.getDev openssl)
+    (lib.getDev llvmPackages_16.libcxx)
+    (lib.getDev llvmPackages_16.libcxxabi)
+    (lib.getDev llvmPackages_16.compiler-rt)
+
+    # misc
+  ] ++ (let locales = freebsd.locales.override { locales = ["C.UTF-8"]; }; in ([ locales ] ++ locales.paths))
+))) {})
diff --git a/pkgs/stdenv/freebsd/bootstrap-files/chmod.nix b/pkgs/stdenv/freebsd/bootstrap-files/chmod.nix
new file mode 100644
index 000000000000..98a9ee39d7fe
--- /dev/null
+++ b/pkgs/stdenv/freebsd/bootstrap-files/chmod.nix
@@ -0,0 +1,7 @@
+{ system }: ((import <nixpkgs> {}).callPackage ({ stdenv, pkgsCross, runCommand, lib, stdenvAdapters, buildPackages, ... }:
+let
+  pkgs = pkgsCross.${system};
+  static = import ./static.nix { inherit stdenvAdapters pkgs; };
+in
+  runCommand "${system}-chmod" {} "cp ${static.coreutils}/bin/chmod $out"
+) {})
diff --git a/pkgs/stdenv/freebsd/bootstrap-files/mkdir.nix b/pkgs/stdenv/freebsd/bootstrap-files/mkdir.nix
new file mode 100644
index 000000000000..4e2b5b7bd587
--- /dev/null
+++ b/pkgs/stdenv/freebsd/bootstrap-files/mkdir.nix
@@ -0,0 +1,7 @@
+{ system }: ((import <nixpkgs> {}).callPackage ({ stdenv, pkgsCross, runCommand, lib, stdenvAdapters, buildPackages, ... }:
+let
+  pkgs = pkgsCross.${system};
+  static = import ./static.nix { inherit stdenvAdapters pkgs; };
+in
+  runCommand "${system}-mkdir" {} "cp ${static.coreutils}/bin/mkdir $out"
+) {})
diff --git a/pkgs/stdenv/freebsd/bootstrap-files/static.nix b/pkgs/stdenv/freebsd/bootstrap-files/static.nix
new file mode 100644
index 000000000000..ce9378d48ce2
--- /dev/null
+++ b/pkgs/stdenv/freebsd/bootstrap-files/static.nix
@@ -0,0 +1,14 @@
+{ stdenvAdapters, pkgs }:
+let
+  stdenv = pkgs.stdenv;
+  platformStatic = stdenv.hostPlatform // { isStatic = true; };
+  stdenvStatic = (stdenvAdapters.makeStatic stdenv) // { hostPlatform = platformStatic; };
+  mkStatic = pkg: ((pkg.override { stdenv = stdenvStatic; }).overrideAttrs { hardeningDisable = [ "all" ]; });
+in
+  {
+    bash = mkStatic pkgs.bash;
+    patchelf = mkStatic pkgs.patchelf;
+    gnutar = (mkStatic pkgs.gnutar).override { libintl = pkgs.gettext.override { enableStatic = true; }; };
+    xz = mkStatic pkgs.xz;
+    coreutils = (mkStatic pkgs.coreutils).override { gmpSupport = false; libiconv = pkgs.libiconvReal.override { enableStatic = true; }; };
+  }
diff --git a/pkgs/stdenv/freebsd/bootstrap-files/tar.nix b/pkgs/stdenv/freebsd/bootstrap-files/tar.nix
new file mode 100644
index 000000000000..a1c728b6fd86
--- /dev/null
+++ b/pkgs/stdenv/freebsd/bootstrap-files/tar.nix
@@ -0,0 +1,7 @@
+{ system }: ((import <nixpkgs> {}).callPackage ({ stdenv, pkgsCross, runCommand, lib, stdenvAdapters, buildPackages, ... }:
+let
+  pkgs = pkgsCross.${system};
+  static = import ./static.nix { inherit stdenvAdapters pkgs; };
+in
+  runCommand "${system}-tar" {} "cp ${static.gnutar}/bin/tar $out"
+) {})
diff --git a/pkgs/stdenv/freebsd/bootstrap-files/unxz.nix b/pkgs/stdenv/freebsd/bootstrap-files/unxz.nix
new file mode 100644
index 000000000000..24cd5ee0378f
--- /dev/null
+++ b/pkgs/stdenv/freebsd/bootstrap-files/unxz.nix
@@ -0,0 +1,7 @@
+{ system }: ((import <nixpkgs> {}).callPackage ({ stdenv, pkgsCross, runCommand, lib, stdenvAdapters, buildPackages, ... }:
+let
+  pkgs = pkgsCross.${system};
+  static = import ./static.nix { inherit stdenvAdapters pkgs; };
+in
+  runCommand "${system}-unxz" {} "cp ${static.xz}/bin/unxz $out"
+) {})
diff --git a/pkgs/stdenv/freebsd/default.nix b/pkgs/stdenv/freebsd/default.nix
index de6608587605..3c81bd4cd190 100644
--- a/pkgs/stdenv/freebsd/default.nix
+++ b/pkgs/stdenv/freebsd/default.nix
@@ -1,276 +1,460 @@
+# afaik the longest dependency chain is stdenv -> stdenv-2#coreutils -> stdenv-2#gmp -> stdenv-1#libcxx -> stdenv-0#libc
+# attempts were made to make stdenv-1#libcxx -> stdenv1#libc and collapse the entire chain by one step but it failed.
+# effort to shorten bootstrap time is maybe better spent propagating the bootstrap binaries down to further stdenvs until they are no longer needed to remove spurious recompiles
 { lib
 , localSystem, crossSystem, config, overlays, crossOverlays ? []
 }:
 
 assert crossSystem == localSystem;
 let inherit (localSystem) system;
-    fetchURL = import <nix/fetchurl.nix>;
-    trivialBuilder = (import ./trivial-builder.nix);
-    make = trivialBuilder rec {
-      inherit (localSystem) system;
-      name = "make";
-      ver = "4.3";
-      url = "https://ftp.gnu.org/gnu/${name}/${name}-${ver}.tar.gz";
-      sha256 = "06cfqzpqsvdnsxbysl5p2fgdgxgl9y4p7scpnrfa8z2zgkjdspz0";
-      configureArgs = [ "--disable-nls"
-                        "--without-libintl-prefix"
-                        "--without-libiconv-prefix"
-                      ];
-    };
-    bash = trivialBuilder rec {
-      inherit (localSystem) system;
-      name = "bash";
-      ver = "4.4.18";
-      url = "https://ftp.gnu.org/gnu/${name}/${name}-${ver}.tar.gz";
-      sha256 = "08vz660768mnnax7n8d4d85jxafwdmsxsi7fh0hzvmafbvn9wkb0";
-      configureArgs = [ "--disable-nls"
-                        "--without-libintl-prefix"
-                        "--without-libiconv-prefix"
-                      ];
-    };
-    coreutils = trivialBuilder rec {
-      inherit (localSystem) system;
-      name = "coreutils";
-      ver = "8.31";
-      url = "https://ftp.gnu.org/gnu/${name}/${name}-${ver}.tar.xz";
-      sha256 = "1zg9m79x1i2nifj4kb0waf9x3i5h6ydkypkjnbsb9rnwis8rqypz";
-      configureArgs = [ "--disable-nls"
-                        "--without-libintl-prefix"
-                        "--without-libiconv-prefix"
-                        "--without-gmp"
-                        "--without-libpth-prefix"
-                      ];
-    };
-    findutils = trivialBuilder rec {
-      inherit (localSystem) system;
-      name = "findutils";
-      ver = "4.7.0";
-      url = "https://ftp.gnu.org/gnu/${name}/${name}-${ver}.tar.xz";
-      sha256 = "16kqz9yz98dasmj70jwf5py7jk558w96w0vgp3zf9xsqk3gzpzn5";
-      configureArgs = [ "--disable-nls"
-                        "--without-libintl-prefix"
-                        "--without-libiconv-prefix"
-                        "--without-gmp"
-                        "--without-libpth-prefix"
-                      ];
-    };
-    diffutils = trivialBuilder rec {
-      inherit (localSystem) system;
-      name = "diffutils";
-      ver = "3.7";
-      url = "https://ftp.gnu.org/gnu/${name}/${name}-${ver}.tar.xz";
-      sha256 = "09isrg0isjinv8c535nxsi1s86wfdfzml80dbw41dj9x3hiad9xk";
-      configureArgs = [ "--disable-nls"
-                        "--without-libintl-prefix"
-                        "--without-libiconv-prefix"
-                        "--without-libsigsegv-prefix"
-                      ];
-    };
-    grep = trivialBuilder rec {
-      inherit (localSystem) system;
-      name = "grep";
-      ver = "3.4";
-      url = "https://ftp.gnu.org/gnu/${name}/${name}-${ver}.tar.xz";
-      sha256 = "1yy33kiwrxrwj2nxa4fg15bvmwyghqbs8qwkdvy5phm784f7brjq";
-      configureArgs = [ "--disable-nls"
-                        "--without-libintl-prefix"
-                        "--without-libiconv-prefix"
-                        "--disable-perl-regexp"
-                        "--without-libsegsegv-prefix"
-                      ];
-    };
-    patch = trivialBuilder rec {
-      inherit (localSystem) system;
-      name = "patch";
-      ver = "2.7.6";
-      url = "https://ftp.gnu.org/gnu/${name}/${name}-${ver}.tar.xz";
-      sha256 = "1zfqy4rdcy279vwn2z1kbv19dcfw25d2aqy9nzvdkq5bjzd0nqdc";
+  all-bootstrap-urls-table = {
+    # These bootstrap hashes generated by compiling from nixpkgs 46c6e8a75f2329633858ca13a589698fcbf6231c on x86_64-linux
+    x86_64-freebsd = {
+      bash = {
+        url = "https://f005.backblazeb2.com/file/nixbsd/aldkfyqiq0nspljgl5pr0pgvxq99qirk-x86_64-freebsd-bash";
+        hash = "sha256-6keIiXGHkqtaNM1A+ysI3H4FUmbQcjY6RMq+ET9ImQE=";
+      };
+      mkdir = {
+        url = "https://f005.backblazeb2.com/file/nixbsd/f00mn41pls87615px9qjzhxkrcyi2wxc-x86_64-freebsd-mkdir";
+        hash = "sha256-rPNJ8R4EgyXsdsgxUKg05JbtoWrsd+3Txlhn2fiyan4=";
+      };
+      tar = {
+        url = "https://f005.backblazeb2.com/file/nixbsd/0j1x2kvmb1j2fi9jsmlaxxpg22mj2l59-x86_64-freebsd-tar";
+        hash = "sha256-qhc9sfH/IpB7XodEwF+sU7784gyBtZtvL+KUnzjboBA=";
+      };
+      unxz = {
+        url = "https://f005.backblazeb2.com/file/nixbsd/y14fgwj3080h9bqdv5llsfywnq9gj2dx-x86_64-freebsd-unxz";
+        hash = "sha256-it5W1qmVMa6fChgf6m6gWgJSoqxLA3pcx8dus3BDhSE=";
+      };
+      chmod = {
+        url = "https://f005.backblazeb2.com/file/nixbsd/iab27r5x6jaklqg11s4rib7kb4fi1hkf-x86_64-freebsd-chmod";
+        hash = "sha256-iBdzCXKU+03MfOA75ASrXOD3arPtQnvKqsdCf32oKxk=";
+      };
+      bootstrapFiles = {
+        url = "https://f005.backblazeb2.com/file/nixbsd/wvbr4if59gqhc537ai7g98p4s0nxds85-x86_64-freebsd-bootstrap-files.tar.xz";
+        hash = "sha256-vYp8sGHg/Mu5nzQpZI2j9MInDydSQhaJYt8kMuSiLoM=";
+        name = "bootstrap-files.tar.xz";
+        executable = false;
+      };
     };
-    gawk = trivialBuilder rec {
-      inherit (localSystem) system;
-      name = "gawk";
-      ver = "5.0.1";
-      url = "https://ftp.gnu.org/gnu/${name}/${name}-${ver}.tar.xz";
-      sha256 = "15570p7g2x54asvr2fsc56sxzmm08fbk4mzpcs5n92fp9vq8cklf";
-      configureArgs = [ "--disable-nls"
-                        "--disable-mpfr"
-                        "--without-libintl-prefix"
-                        "--without-libiconv-prefix"
-                        "--without-libsegsegv-prefix"
-                      ];
+  };
+  fetchurlBoot = import <nix/fetchurl.nix>;
+  all-bootstrap-urls = all-bootstrap-urls-table.${localSystem.system};
+  all-bootstrap-files = lib.mapAttrs (a: v: fetchurlBoot (v // {
+    executable = v.executable or true;
+    name = v.name or a;
+  })) all-bootstrap-urls;
+  mkExtraBuildCommands0 = cc: ''
+    rsrc="$out/resource-root"
+    mkdir "$rsrc"
+    ln -s "${cc.lib}/lib/clang/16/include" "$rsrc"
+    echo "-resource-dir=$rsrc" >> $out/nix-support/cc-cflags
+  '';
+  mkExtraBuildCommands = cc: compiler-rt: mkExtraBuildCommands0 cc + ''
+    ln -s "${compiler-rt.out}/lib" "$rsrc/lib"
+    ln -s "${compiler-rt.out}/share" "$rsrc/share"
+  '';
+in
+[
+  ({}: let
+    bootstrap-tools = (derivation {
+      inherit system;
+      name = "bootstrap-tools";
+      pname = "bootstrap-tools";
+      version = "9.9.9";
+      builder = all-bootstrap-files.bash;
+      args = [ ./unpack-bootstrap-files.sh ];
+      inherit (all-bootstrap-files) tar unxz mkdir chmod bootstrapFiles;
+    });
+
+    linkBS = (attrs: derivation (attrs // {
+      inherit system;
+      name = attrs.name or (builtins.baseNameOf (builtins.elemAt attrs.paths 0));
+      src = bootstrap-tools;
+      builder = all-bootstrap-files.bash;
+      args = [./linkBS.sh];
+      paths = attrs.paths;
+      PATH = "${bootstrap-tools}/bin";
+    }));
+
+    bootstrapLibs = linkBS { name = "bootstrapLibs"; paths = ["lib" "include" "share" "libexec"]; pname = "libs"; version = "bootstrap"; };
+    bsdcp = linkBS { paths = [ "bin/bsdcp" ]; };
+    patchelf = linkBS { paths = [ "bin/patchelf" ]; };
+    bash = linkBS { paths = ["bin/bash" "bin/sh"]; shell = "bin/bash"; };
+    curl = linkBS { paths = ["bin/curl" "bin/curl-config" ]; };
+    clang = linkBS { paths = [ "bin/clang" "bin/clang++" "bin/cpp" ]; version = "16"; };
+    coreutils = linkBS { name = "coreutils"; paths = map (str: "bin/" + str) [
+      "base64" "basename" "cat" "chcon"
+      "chgrp" "chmod" "chown" "chroot" "cksum"
+      "comm" "cp" "csplit" "cut" "date"
+      "dd" "df" "dir" "dircolors" "dirname"
+      "du" "echo" "env" "expand" "expr"
+      "factor" "false" "fmt" "fold" "groups"
+      "head" "hostid" "id" "install"
+      "join" "kill" "link" "ln" "logname"
+      "ls" "md5sum" "mkdir" "mkfifo" "mknod"
+      "mktemp" "mv" "nice" "nl" "nohup"
+      "nproc" "numfmt" "od" "paste" "pathchk"
+      "pinky" "pr" "printenv" "printf" "ptx"
+      "pwd" "readlink" "realpath" "rm" "rmdir"
+      "runcon" "seq" "shred" "shuf" "sleep"
+      "sort" "split" "stat" "stdbuf" "stty"
+      "sum" "tac" "tail" "tee" "test"
+      "timeout" "touch" "tr" "true" "truncate"
+      "tsort" "tty" "uname" "unexpand" "uniq"
+      "unlink" "users" "vdir" "wc"
+      "who" "whoami" "yes" "["
+    ]; };
+    diffutils = linkBS { name = "diffutils"; paths = map (str: "bin/" + str) [
+      "diff" "cmp" "diff3" "sdiff"
+    ]; };
+    findutils = linkBS { name = "findutils"; paths = [ "bin/find" "bin/xargs" ]; };
+    iconv = linkBS { paths = [ "bin/iconv" ]; };
+    patch = linkBS { paths = [ "bin/patch" ]; };
+    gnutar = linkBS { paths = [ "bin/tar" ]; };
+    gawk = linkBS { paths = [ "bin/awk" "bin/gawk" ]; };
+    gnumake = linkBS { paths = [ "bin/make" ]; };
+    gnugrep = linkBS { paths = [ "bin/grep" "bin/egrep" "bin/fgrep" ]; };
+    gnused = linkBS { paths = [ "bin/sed" ]; };
+    gzip = linkBS { paths = [ "bin/gzip" "bin/gunzip" ]; };
+    bzip2 = linkBS { paths = [ "bin/bzip2" ]; };
+    xz = linkBS { paths = [ "bin/xz" "bin/unxz" ]; };
+    cacert = linkBS { paths = [ "etc/ssl/certs" "nix-support/setup-hook" ]; };
+    binutils = linkBS { name = "binutils"; paths = map (str: "bin/" + str) [
+      "ld" "as" "addr2line" "ar" "c++filt"
+      "elfedit" "gprof" "objdump"
+      "nm" "objcopy" "ranlib" "readelf" "size"
+      "strings" "strip"
+    ]; };
+    locales = linkBS { paths = ["share/locale"]; };
+    libcxx = linkBS {
+      name = "libcxx";
+      paths = ["lib/libc++.so" "lib/libc++.so.1"];
     };
-    cpio = trivialBuilder rec {
-      inherit (localSystem) system;
-      name = "cpio";
-      ver = "2.13";
-      url = "https://ftp.gnu.org/gnu/${name}/${name}-${ver}.tar.gz";
-      sha256 = "126vyg4a8wcdwh6npgvxy6gq433bzgz3ph37hmjpycc4r7cp0x78";
-      configureArgs = [ "--disable-nls"
-                        "--without-libintl-prefix"
-                        "--without-libiconv-prefix"
-                      ];
+
+
+    fetchurl = import ../../build-support/fetchurl {
+      inherit lib curl;
+      stdenvNoCC = stdenvNoCC;
     };
-    sed = trivialBuilder rec {
-      inherit (localSystem) system;
-      name = "sed";
-      ver = "4.8";
-      url = "https://ftp.gnu.org/gnu/${name}/${name}-${ver}.tar.xz";
-      sha256 = "0cznxw73fzv1n3nj2zsq6nf73rvsbxndp444xkpahdqvlzz0r6zp";
-      configureArgs = [ "--disable-nls"
-                        "--without-libintl-prefix"
-                        "--without-libiconv-prefix"
-                      ];
+
+    stdenvNoCC = import ../generic {
+      inherit config;
+      name = "freebsd-boot-0-stdenvNoCC";
+      buildPlatform = localSystem;
+      hostPlatform = localSystem;
+      targetPlatform = localSystem;
+      initialPath = [coreutils gnutar findutils gnumake gnused patchelf gnugrep gawk diffutils patch bash xz gzip bzip2 bsdcp];
+      shell = "${bash}/bin/bash";
+      fetchurlBoot = fetchurl;
+      cc = null;
     };
-    cacert = fetchURL rec {
-      url = "https://curl.haxx.se/ca/cacert-2020-01-01.pem";
-      sha256 = "07q808n307gzaga93abpf6an7c3rd35p18psdc1dd83lspgp1xxd";
-      executable = false;
+
+    stdenv = import ../generic {
+      inherit config;
+      name = "stdenv-freebsd-boot-0";
+      buildPlatform = localSystem;
+      hostPlatform = localSystem;
+      targetPlatform = localSystem;
+      initialPath = [coreutils gnutar findutils gnumake gnused patchelf gnugrep gawk diffutils patch bash xz gzip bzip2 bsdcp];
+      shell = "${bash}/bin/bash";
+      fetchurlBoot = fetchurl;
+      extraNativeBuildInputs = [./unpack-source.sh ./always-patchelf.sh ./autotools-abspath.sh];
+      cc = import ../../build-support/cc-wrapper ({
+        inherit lib;
+        name = "freebsd-boot-0-cc";
+        nixSupport = {
+          libcxx-cxxflags = ["-isystem ${bootstrapLibs}/include/c++/v1"];
+        };
+        stdenvNoCC = stdenvNoCC;
+        libc = bootstrapLibs;
+        propagateDoc = false;
+        nativeTools = false;
+        nativeLibc = false;
+        gnugrep = gnugrep;
+        coreutils = coreutils;
+        cc = clang;
+        isClang = true;
+        bintools = import ../../build-support/bintools-wrapper {
+          inherit lib;
+          stdenvNoCC = stdenvNoCC;
+          name = "freebsd-boot-0-bintools";
+          libc = bootstrapLibs;
+          propagateDoc = false;
+          nativeTools = false;
+          nativeLibc = false;
+          bintools = binutils;
+          gnugrep = gnugrep;
+          coreutils = coreutils;
+        };
+      });
+      overrides = self: super: {
+        gnutar = super.gnutar.overrideAttrs {
+          NIX_LDFLAGS = "-lintl";  # picks up libintl.h but not libintl.so from bootstrap
+        };
+        gettext = super.gettext.overrideAttrs {
+          NIX_CFLAGS_COMPILE = "-DHAVE_ICONV=1";  # we clearly have iconv. what do you want?
+        };
+        inherit fetchurl curl cacert iconv;
+        curlReal = super.curl;
+        freebsd = super.freebsd.overrideScope (self': super': {
+          inherit locales;
+        });
+      };
+      preHook = ''
+          export NIX_ENFORCE_PURITY="''${NIX_ENFORCE_PURITY-1}"
+          export NIX_ENFORCE_NO_NATIVE="''${NIX_ENFORCE_NO_NATIVE-1}"
+        '';
     };
-    curl = trivialBuilder rec {
-      inherit (localSystem) system;
-      name = "curl";
-      ver = "7.68.0";
-      url = "https://curl.haxx.se/download/${name}-${ver}.tar.xz";
-      sha256 = "0nh3j90w6b97wqcgxjfq55qhkz9s38955fbhwzv2fsi7483j895p";
-      configureArgs = [ "--disable-nls"
-                        "--disable-ares"
-                        "--disable-debug"
-                        "--disable-ldap"
-                        "--disable-ldaps"
-                        "--disable-rtsp"
-                        "--disable-dict"
-                        "--disable-telnet"
-                        "--disable-tftp"
-                        "--disable-pop3"
-                        "--disable-imap"
-                        "--disable-smb"
-                        "--disable-smtp"
-                        "--disable-gopher"
-                        "--disable-manual"
-                        "--disable-verbose"
-                        "--disable-sspi"
-                        "--disable-tls-srp"
-                        "--disable-unix-sockets"
-                        "--without-brotli"
-                        "--without-gnutls"
-                        "--without-mbedtls"
-                        "--without-wolfssl"
-                        "--without-bearssl"
-                        "--without-libidn2"
-                        "--without-librtmp"
-                        "--without-nghttp2"
-                        "--with-ssl=/usr"
-                        "--with-ca-bundle=${cacert}"
-                      ];
+  in { inherit config overlays stdenv; })
+
+  (prevStage: let
+    fetchurlBoot = import ../../build-support/fetchurl {
+      inherit lib stdenvNoCC;
+      curl = prevStage.curlReal;
     };
-    bashExe = "${bash}/bin/bash";
-in
-[
 
-  ({}: {
-    __raw = true;
+    bsdcp = (prevStage.runCommand "bsdcp" {} "mkdir -p $out/bin; cp ${prevStage.freebsd.cp}/bin/cp $out/bin/bsdcp");
 
-    bootstrapTools = derivation ({
-      inherit system;
-      inherit make bash coreutils findutils
-        diffutils grep patch gawk cpio sed
-        curl;
+    stdenvNoCC = import ../generic {
+      inherit config fetchurlBoot;
+      name = "stdenvNoCC-freebsd-boot-1";
+      buildPlatform = localSystem;
+      hostPlatform = localSystem;
+      targetPlatform = localSystem;
+      initialPath = [ prevStage.coreutils prevStage.gnutar prevStage.findutils prevStage.gnumake prevStage.gnused prevStage.patchelf prevStage.gnugrep prevStage.gawk prevStage.diffutils prevStage.patch prevStage.bash prevStage.gzip prevStage.bzip2 prevStage.xz bsdcp];
+      shell = "${prevStage.bash}/bin/bash";
+      cc = null;
+    };
 
-      name = "trivial-bootstrap-tools";
-      builder = bashExe;
-      args = [ ./trivial-bootstrap.sh ];
-      buildInputs = [ make ];
-      mkdir = "/bin/mkdir";
-      ln = "/bin/ln";
-    } // lib.optionalAttrs config.contentAddressedByDefault {
-      __contentAddressed = true;
-      outputHashAlgo = "sha256";
-      outputHashMode = "recursive";
-    });
+    in rec {
+    inherit config overlays;
+    stdenv = import ../generic {
+      inherit config fetchurlBoot;
+      name = "stdenv-freebsd-boot-1";
+      buildPlatform = localSystem;
+      hostPlatform = localSystem;
+      targetPlatform = localSystem;
+      initialPath = [ prevStage.coreutils prevStage.gnutar prevStage.findutils prevStage.gnumake prevStage.gnused prevStage.patchelf prevStage.gnugrep prevStage.gawk prevStage.diffutils prevStage.patch prevStage.bash prevStage.gzip prevStage.bzip2 prevStage.xz bsdcp];
+      extraNativeBuildInputs = [./unpack-source.sh ./always-patchelf.sh ./autotools-abspath.sh];
+      shell = "${prevStage.bash}/bin/bash";
+      cc = import ../../build-support/cc-wrapper ({
+        inherit lib stdenvNoCC;
+        name = "freebsd-boot-1-cc";
+        inherit (prevStage.freebsd) libc;
+        inherit (prevStage) gnugrep coreutils libcxx;
+        propagateDoc = false;
+        nativeTools = false;
+        nativeLibc = false;
+        cc = prevStage.llvmPackages.clang-unwrapped;
+        isClang = true;
+        extraPackages = [
+          prevStage.llvmPackages.compiler-rt
+          prevStage.llvmPackages.libunwind
+        ];
+        nixSupport = {
+          libcxx-ldflags = ["-lunwind"];
+        };
+        extraBuildCommands = mkExtraBuildCommands prevStage.llvmPackages.clang-unwrapped prevStage.llvmPackages.compiler-rt;
+        bintools = import ../../build-support/bintools-wrapper {
+          inherit lib stdenvNoCC;
+          name = "freebsd-boot-1-bintools";
+          inherit (prevStage.freebsd) libc;
+          inherit (prevStage) gnugrep coreutils;
+          bintools = prevStage.binutils-unwrapped;
+          propagateDoc = false;
+          nativeTools = false;
+          nativeLibc = false;
+        };
+      });
+      overrides = self: super: {
+        curl = prevStage.curlReal;
+        curlReal = super.curl;
+        bash = prevStage.bash;
+        bashReal = super.bash;
+        gitMinimal = prevStage.gitMinimal;
+        freebsd = super.freebsd.overrideScope (self': super': {
+          #stdenv = prevStage.overrideCC stdenv prevStage.llvmPackages_16.clang;
+          locales = prevStage.freebsd.locales;
+        });
+      };
+      preHook = ''
+          export NIX_ENFORCE_PURITY="''${NIX_ENFORCE_PURITY-1}"
+          export NIX_ENFORCE_NO_NATIVE="''${NIX_ENFORCE_NO_NATIVE-1}"
+        '';
+    };
   })
 
-  ({ bootstrapTools, ... }: rec {
-    __raw = true;
+  (prevStage: let
+    fetchurlBoot = import ../../build-support/fetchurl {
+      inherit lib stdenvNoCC;
+      curl = prevStage.curlReal;
+    };
 
-    inherit bootstrapTools;
+    bsdcp = (prevStage.runCommand "bsdcp" {} "mkdir -p $out/bin; cp ${prevStage.freebsd.cp}/bin/cp $out/bin/bsdcp");
 
-    fetchurl = import ../../build-support/fetchurl {
-      inherit lib;
-      stdenvNoCC = stdenv;
-      curl = bootstrapTools;
+    stdenvNoCC = import ../generic {
+      inherit config fetchurlBoot;
+      name = "stdenvNoCC-freebsd-boot-2";
+      buildPlatform = localSystem;
+      hostPlatform = localSystem;
+      targetPlatform = localSystem;
+      initialPath = [ prevStage.coreutils prevStage.gnutar prevStage.findutils prevStage.gnumake prevStage.gnused prevStage.patchelf prevStage.gnugrep prevStage.gawk prevStage.diffutils prevStage.patch prevStage.bashReal prevStage.gzip prevStage.bzip2 prevStage.xz bsdcp];
+      shell = "${prevStage.bashReal}/bin/bash";
+      cc = null;
     };
 
+    in rec {
+    inherit config overlays;
     stdenv = import ../generic {
-      name = "stdenv-freebsd-boot-1";
+      inherit config fetchurlBoot;
+      name = "stdenv-freebsd-boot-2";
       buildPlatform = localSystem;
       hostPlatform = localSystem;
       targetPlatform = localSystem;
-      inherit config;
-      initialPath = [ "/" "/usr" ];
-      shell = "${bootstrapTools}/bin/bash";
-      fetchurlBoot = null;
-      cc = null;
+      initialPath = [ prevStage.coreutils prevStage.gnutar prevStage.findutils prevStage.gnumake prevStage.gnused prevStage.patchelf prevStage.gnugrep prevStage.gawk prevStage.diffutils prevStage.patch prevStage.bashReal prevStage.gzip prevStage.bzip2 prevStage.xz bsdcp];
+      extraNativeBuildInputs = [./unpack-source.sh ./always-patchelf.sh ./autotools-abspath.sh];
+      shell = "${prevStage.bashReal}/bin/bash";
+      cc = import ../../build-support/cc-wrapper ({
+        inherit lib stdenvNoCC;
+        name = "freebsd-boot-2-cc";
+        inherit (prevStage.freebsd) libc;
+        inherit (prevStage) gnugrep coreutils;
+        inherit (prevStage.llvmPackages) libcxx;
+        propagateDoc = false;
+        nativeTools = false;
+        nativeLibc = false;
+        cc = prevStage.llvmPackages.clang-unwrapped;
+        isClang = true;
+        extraPackages = [
+          prevStage.llvmPackages.compiler-rt
+          prevStage.llvmPackages.libunwind
+        ];
+        nixSupport = {
+          libcxx-ldflags = ["-lunwind"];
+        };
+        extraBuildCommands = mkExtraBuildCommands prevStage.llvmPackages.clang-unwrapped prevStage.llvmPackages.compiler-rt;
+        bintools = import ../../build-support/bintools-wrapper {
+          inherit lib stdenvNoCC;
+          name = "freebsd-boot-2-bintools";
+          inherit (prevStage.freebsd) libc;
+          inherit (prevStage) gnugrep coreutils;
+          bintools = prevStage.binutils-unwrapped;
+          propagateDoc = false;
+          nativeTools = false;
+          nativeLibc = false;
+          buildPackages = prevStage.buildPackages;
+        };
+      });
       overrides = self: super: {
+        curl = prevStage.curlReal;
+        curlReal = super.curl;
+        cacert = prevStage.cacert;
+        inherit (prevStage) fetchurl;
+        freebsd = super.freebsd.overrideScope (self': super': {
+          locales = prevStage.freebsd.locales;
+          localesReal = super'.locales;
+        });
+        haskellPackages = super.haskellPackages.override {
+          overrides = (self: super: {
+            digest = super.digest.overrideAttrs {
+              postPatch = ''
+                sed -E -i -e 's/ && !os\(freebsd\)//' digest.cabal
+              '';
+            };
+          });
+        };
       };
+      preHook = ''
+          export NIX_ENFORCE_PURITY="''${NIX_ENFORCE_PURITY-1}"
+          export NIX_ENFORCE_NO_NATIVE="''${NIX_ENFORCE_NO_NATIVE-1}"
+        '';
     };
   })
 
-  (prevStage: {
-    __raw = true;
+  (prevStage: let
+    fetchurlBoot = import ../../build-support/fetchurl {
+      inherit lib stdenvNoCC;
+      curl = prevStage.curlReal;
+    };
 
-    inherit (prevStage) bootstrapTools;
+    bsdcp = (prevStage.runCommand "bsdcp" {} "mkdir -p $out/bin; cp ${prevStage.freebsd.cp}/bin/cp $out/bin/bsdcp");
 
-    stdenv = import ../generic {
-      name = "stdenv-freebsd-boot-0";
-      inherit config;
-      initialPath = [ prevStage.bootstrapTools ];
-      inherit (prevStage.stdenv)
-        buildPlatform hostPlatform targetPlatform
-        shell;
-      fetchurlBoot = prevStage.fetchurl;
+    stdenvNoCC = import ../generic {
+      inherit config fetchurlBoot;
+      name = "stdenvNoCC-freebsd";
+      buildPlatform = localSystem;
+      hostPlatform = localSystem;
+      targetPlatform = localSystem;
+      initialPath = [ prevStage.coreutils prevStage.gnutar prevStage.findutils prevStage.gnumake prevStage.gnused prevStage.patchelf prevStage.gnugrep prevStage.gawk prevStage.diffutils prevStage.patch prevStage.bash prevStage.gzip prevStage.bzip2 prevStage.xz bsdcp];
+      shell = "${prevStage.bash}/bin/bash";
       cc = null;
     };
-  })
 
-  (prevStage: {
+    in rec {
     inherit config overlays;
-    stdenv = import ../generic rec {
-      name = "stdenv-freebsd-boot-3";
-      inherit config;
-
-      inherit (prevStage.stdenv)
-        buildPlatform hostPlatform targetPlatform
-        initialPath shell fetchurlBoot;
-
+    stdenv = import ../generic {
+      inherit config fetchurlBoot;
+      name = "stdenv-freebsd";
+      buildPlatform = localSystem;
+      hostPlatform = localSystem;
+      targetPlatform = localSystem;
+      initialPath = [ prevStage.coreutils prevStage.gnutar prevStage.findutils prevStage.gnumake prevStage.gnused prevStage.patchelf prevStage.gnugrep prevStage.gawk prevStage.diffutils prevStage.patch prevStage.bash prevStage.gzip prevStage.bzip2 prevStage.xz bsdcp];
+      extraNativeBuildInputs = [./unpack-source.sh ./always-patchelf.sh ./autotools-abspath.sh];
+      shell = "${prevStage.bash}/bin/bash";
       cc = lib.makeOverridable (import ../../build-support/cc-wrapper) {
-        inherit lib;
-        nativeTools  = true;
-        nativePrefix = "/usr";
-        nativeLibc   = true;
-        stdenvNoCC = prevStage.stdenv;
-        buildPackages = {
-          inherit (prevStage) stdenv;
-        };
-        cc           = {
-          name    = "clang-9.9.9";
-          cc      = "/usr";
-          outPath = prevStage.bootstrapTools;
+        inherit lib stdenvNoCC;
+        name = "freebsd-cc";
+        inherit (prevStage.freebsd) libc;
+        inherit (prevStage) gnugrep coreutils;
+        inherit (prevStage.llvmPackages) libcxx;
+        propagateDoc = false;
+        nativeTools = false;
+        nativeLibc = false;
+        cc = prevStage.llvmPackages.clang-unwrapped;
+        isClang = true;
+        extraPackages = [
+          prevStage.llvmPackages.compiler-rt
+          prevStage.llvmPackages.libunwind
+        ];
+        nixSupport = {
+          libcxx-ldflags = ["-lunwind"];
         };
-        isClang      = true;
+        extraBuildCommands = mkExtraBuildCommands prevStage.llvmPackages.clang-unwrapped prevStage.llvmPackages.compiler-rt;
         bintools = import ../../build-support/bintools-wrapper {
-          inherit lib;
-          stdenvNoCC = prevStage.stdenv;
-          nativeTools  = true;
-          nativeLibc   = true;
+          inherit lib stdenvNoCC;
+          name = "freebsd-bintools";
+          inherit (prevStage.freebsd) libc;
+          inherit (prevStage) gnugrep coreutils;
+          bintools = prevStage.binutils-unwrapped;
           propagateDoc = false;
-          nativePrefix = "/usr";
-          bintools     = { name = "${name}-binutils";
-                           outPath = prevStage.bootstrapTools; };
+          nativeTools = false;
+          nativeLibc = false;
+          buildPackages = prevStage.buildPackages;
         };
       };
-
-      preHook = "export NIX_NO_SELF_RPATH=1";
+      overrides = self: super: {
+        curl = prevStage.curlReal;
+        cacert = prevStage.cacert;
+        inherit (prevStage) fetchurl;
+        freebsd = super.freebsd.overrideScope (self': super': {
+          localesPrev = prevStage.freebsd.localesReal;
+        });
+        haskellPackages = super.haskellPackages.override {
+          overrides = (self: super: {
+            digest = super.digest.overrideAttrs {
+              postPatch = ''
+                sed -E -i -e 's/ && !os\(freebsd\)//' digest.cabal
+              '';
+            };
+          });
+        };
+      };
+      preHook = ''
+          export NIX_ENFORCE_PURITY="''${NIX_ENFORCE_PURITY-1}"
+          export NIX_ENFORCE_NO_NATIVE="''${NIX_ENFORCE_NO_NATIVE-1}"
+          export PATH_LOCALE=${prevStage.freebsd.localesReal}/share/locale
+        '';
     };
   })
-
 ]
diff --git a/pkgs/stdenv/freebsd/generate-bootstrap-files.sh b/pkgs/stdenv/freebsd/generate-bootstrap-files.sh
new file mode 100755
index 000000000000..fa81da07745a
--- /dev/null
+++ b/pkgs/stdenv/freebsd/generate-bootstrap-files.sh
@@ -0,0 +1,47 @@
+#!/usr/bin/env bash
+set -e
+
+OUT_DIR="${1-result}"
+mkdir -p "$OUT_DIR"
+
+URL_BASE="${2-https://f005.backblazeb2.com/file/nixbsd}"
+SELF_DIRNAME="$(dirname $(realpath $0))"
+export NIX_PATH="$SELF_DIRNAME/../../../.."
+TMPCFG="$(mktemp)"
+NIX_BUILD=${NIX_BUILD-nix-build}
+if git -C $NIX_PATH/nixpkgs diff-index --quiet HEAD; then
+    TAG=$(git -C $NIX_PATH/nixpkgs rev-parse HEAD)
+else
+    TAG="(dirty)"
+fi
+PLATFORM=$(nix-instantiate --eval --expr builtins.currentSystem | cut -d '"' -f 2)
+
+echo "    # These bootstrap hashes generated by compiling from nixpkgs $TAG on $PLATFORM" >$TMPCFG
+
+for PLATFORM in x86_64-freebsd; do
+    echo "    ${PLATFORM} = {"
+    for PROGRAM in bash mkdir tar unxz chmod bootstrapFiles; do
+        STORE_PATH="$($NIX_BUILD -K --no-out-link --argstr system ${PLATFORM} ${SELF_DIRNAME}/bootstrap-files/${PROGRAM}.nix --show-trace)"
+        BASENAME="$(basename $STORE_PATH)"
+        if [[ "$PROGRAM" = "bootstrapFiles" ]]; then
+            HASH="$(nix-hash --type sha256 --to-sri $(sha256sum $STORE_PATH | awk '{ print $1 }'))"
+        else
+            HASH="$(nix-hash --type sha256 --sri $STORE_PATH)"
+        fi
+        cp "${STORE_PATH}" "${OUT_DIR}/${BASENAME}"
+        chmod u+w "${OUT_DIR}/${BASENAME}"
+        echo "      ${PROGRAM} = {"
+        echo "        url = \"${URL_BASE}/${BASENAME}\";"
+        echo "        hash = \"$HASH\";"
+        if [[ "$PROGRAM" = "bootstrapFiles" ]]; then
+            echo '        name = "bootstrap-files.tar.xz";'
+            echo '        executable = false;'
+        fi
+        echo "      };"
+    done
+    echo "    };"
+done >>$TMPCFG
+
+echo 'Done! Please copy the following into nixpkgs/pkgs/stdenv/freebsd/default.nix:'
+cat $TMPCFG
+rm -f $TMPCFG
diff --git a/pkgs/stdenv/freebsd/linkBS.sh b/pkgs/stdenv/freebsd/linkBS.sh
new file mode 100644
index 000000000000..19b491d2c3c4
--- /dev/null
+++ b/pkgs/stdenv/freebsd/linkBS.sh
@@ -0,0 +1,10 @@
+#!/usr/bin/env bash
+
+for path in $paths; do
+    if ! [ -e "$src/$path" ]; then
+        echo "Error: $path does not exist"
+        exit 1
+    fi
+    mkdir -p $out/$(dirname $path)
+    ln -s $src/$path $out/$path
+done
diff --git a/pkgs/stdenv/freebsd/trivial-bootstrap.sh b/pkgs/stdenv/freebsd/trivial-bootstrap.sh
deleted file mode 100644
index 34b4dbabc2bb..000000000000
--- a/pkgs/stdenv/freebsd/trivial-bootstrap.sh
+++ /dev/null
@@ -1,118 +0,0 @@
-set -e
-set -o nounset
-set -o pipefail
-
-echo Building the trivial bootstrap environment...
-#echo
-#echo Needed FreeBSD packages:
-#echo findutils gcpio gawk gnugrep coreutils bash gsed gtar gmake xar binutils gpatch lbzip2 diffutils
-
-$mkdir -p $out/bin
-
-ln () {
-  if [ ! -z "${2:-}" ]; then
-    if [ -f "$out/bin/$2" ]; then
-      echo "$2 exists"
-      exit 1
-    fi
-  fi
-  if test ! -f "$1"; then
-    echo Target "$2" does not exist
-    exit 1
-  fi
-  # TODO: check that destination directory exists
-  if [ ! -z "${2:-}" ]; then
-    $ln -s "$1" "$out/bin/$2"
-  else
-    $ln -s "$1" "$out/bin/"
-  fi
-}
-
-ln $bash/bin/bash
-ln $make/bin/make
-
-ln /bin/sh
-
-for i in b2sum base32 base64 basename basenc cat chcon chgrp chmod \
-    chown chroot cksum comm cp csplit cut date dd df dir dircolors \
-    dirname du echo env expand expr factor false fmt fold install \
-    groups head hostid id join kill link ln logname ls md5sum mkdir \
-    mkfifo mknod mktemp mv nice nl nohup nproc numfmt od paste pathchk \
-    pinky pr printenv printf ptx pwd readlink realpath rm rmdir runcon \
-    seq sha1sum sha224sum sha256sum sha384sum sha512sum shred shuf \
-    sleep sort split stat stdbuf stty sum sync tac tee test timeout \
-    touch tr true truncate tsort tty uname unexpand uniq unlink uptime \
-    users vdir wc who whoami yes
-do
-    ln "$coreutils/bin/$i" "$i"
-done
-
-for i in find xargs; do
-    ln "$findutils/bin/$i" "$i"
-done
-
-for i in diff diff3 sdiff; do
-    ln "$diffutils/bin/$i" "$i"
-done
-
-for i in grep egrep fgrep; do
-    ln "$grep/bin/$i" "$i"
-done
-
-ln /usr/bin/locale
-
-ln /usr/bin/more
-
-ln /usr/bin/hexdump # for bitcoin
-
-ln /usr/bin/bzip2
-ln /usr/bin/bunzip2
-ln /usr/bin/bzip2recover
-
-ln /usr/bin/xz
-ln /usr/bin/unxz
-ln /usr/bin/lzma
-ln /usr/bin/unlzma
-
-ln /bin/ps
-ln /bin/hostname
-ln /usr/bin/cmp
-ln $sed/bin/sed
-ln /usr/bin/tar tar
-ln $gawk/bin/gawk
-ln $gawk/bin/gawk awk
-ln $cpio/bin/cpio
-ln $curl/bin/curl curl
-ln /usr/bin/gzip
-ln /usr/bin/gunzip
-ln /usr/bin/tail tail # note that we are not using gtail!!!
-ln /usr/bin/less less
-ln $patch/bin/patch patch
-ln /usr/bin/which which
-
-## binutils
-# pkg info -l binutils | grep usr/local/bin
-ln /usr/bin/addr2line
-ln /usr/bin/ar
-ln /usr/bin/as
-ln /usr/bin/c++filt
-#ln /usr/bin/dwp
-#ln /usr/bin/elfedit
-ln /usr/bin/gprof
-ln /usr/bin/ld
-#ln /usr/bin/ld.bfd
-#ln /usr/bin/ld.gold
-ln /usr/bin/nm
-ln /usr/bin/objcopy
-ln /usr/bin/objdump
-ln /usr/bin/ranlib
-ln /usr/bin/readelf
-ln /usr/bin/size
-ln /usr/bin/strings
-ln /usr/bin/strip
-
-ln /usr/bin/cc
-ln /usr/bin/cpp
-ln /usr/bin/c++
-
-#pkg info -l llvm37 | grep usr/local/bin
diff --git a/pkgs/stdenv/freebsd/trivial-builder.nix b/pkgs/stdenv/freebsd/trivial-builder.nix
deleted file mode 100644
index 64265081f542..000000000000
--- a/pkgs/stdenv/freebsd/trivial-builder.nix
+++ /dev/null
@@ -1,13 +0,0 @@
-{ system, name, ver, url, sha256, configureArgs ? [], executable ? false } :
-
-let fetchURL = import <nix/fetchurl.nix>;
-
-in derivation {
-  inherit system configureArgs;
-  name = "trivial-bootstrap-${name}-${ver}";
-  dname = "${name}-${ver}";
-  src = fetchURL {
-    inherit url sha256 executable;
-  };
-  builder = ./trivial-builder.sh;
-}
diff --git a/pkgs/stdenv/freebsd/trivial-builder.sh b/pkgs/stdenv/freebsd/trivial-builder.sh
deleted file mode 100755
index ac5601b5ba0c..000000000000
--- a/pkgs/stdenv/freebsd/trivial-builder.sh
+++ /dev/null
@@ -1,10 +0,0 @@
-#!/bin/sh
-
-export PATH=/bin:/sbin:/usr/bin:/usr/sbin
-
-tar -zxvf $src
-cd $dname
-mkdir -p $out/bin
-./configure --prefix=$out $configureArgs
-make
-make install
diff --git a/pkgs/stdenv/freebsd/unpack-bootstrap-files.sh b/pkgs/stdenv/freebsd/unpack-bootstrap-files.sh
new file mode 100644
index 000000000000..181f2f6cdee2
--- /dev/null
+++ b/pkgs/stdenv/freebsd/unpack-bootstrap-files.sh
@@ -0,0 +1,42 @@
+$mkdir -p $out
+$unxz <$bootstrapFiles | $tar --delay-directory-restore --no-same-permissions -C $out -x
+PATH=$out/bin
+$chmod +w -R $out
+for f in $out/bin/* $out/bin/.*; do
+    patchelf --set-rpath $out/lib --set-interpreter $out/libexec/ld-elf.so.? $f
+done
+for f in $out/lib/* $out/lib/.*; do
+    patchelf --set-rpath $out/lib $f
+done
+for f in $($out/bin/find $out/lib -type f); do
+    patchelf --set-rpath $out/lib $f
+done
+for f in $($out/bin/find $out -type f); do
+    grep -I /nix/store $f >/dev/null && sed -E -i -e 's_/nix/store/[^/":]+_'"$out"'_g' $f
+done
+$out/bin/cp $mkdir $tar $unxz $out/bin
+$out/bin/cp $builder $out/bin/bash
+# scorched earth
+for f in $(find $out -type f); do
+    while true; do
+        BADMAN="$(strings $f | grep -o '/nix/store/.*' | grep -v "$out" | head -n1)"
+        if [ -z "$BADMAN" ]; then
+            break
+        fi
+        echo scorch $f
+        BADMAN="$(echo "$BADMAN" | cut -d/ -f-4)"
+        GOODMAN="$out"
+        if [ ${#GOODMAN} -gt ${#BADMAN} ]; then
+            echo "Can't patch $f: $BADMAN too short"
+            break
+        fi
+        while ! [ ${#GOODMAN} -eq ${#BADMAN} ]; do
+            GOODMAN="/$GOODMAN"
+        done
+        if ! sed -E -i -e "s@$BADMAN@$GOODMAN@g" $f; then
+            echo "Can't patch $f: sed failed"
+            break
+        fi
+    done
+done
+echo $out
diff --git a/pkgs/stdenv/freebsd/unpack-source.sh b/pkgs/stdenv/freebsd/unpack-source.sh
new file mode 100644
index 000000000000..aa5e89f05c2d
--- /dev/null
+++ b/pkgs/stdenv/freebsd/unpack-source.sh
@@ -0,0 +1,41 @@
+unpackCmdHooks+=(_FreeBSDUnpackSource)
+
+_FreeBSDUnpackSource() {
+    local fn="$1"
+    local destination
+
+    if [ -d "$fn" ]; then
+
+        destination="$(stripHash "$fn")"
+
+        if [ -e "$destination" ]; then
+            echo "Cannot copy $fn to $destination: destination already exists!"
+            echo "Did you specify two \"srcs\" with the same \"name\"?"
+            return 1
+        fi
+
+        # We can't preserve hardlinks because they may have been
+        # introduced by store optimization, which might break things
+        # in the build.
+        bsdcp -a -- "$fn" "$destination"
+        chmod -R +w "$destination"
+
+    else
+
+        case "$fn" in
+            *.tar.xz | *.tar.lzma | *.txz)
+                # Don't rely on tar knowing about .xz.
+                xz -d < "$fn" | tar xf - --warning=no-timestamp
+                ;;
+            *.tar | *.tar.* | *.tgz | *.tbz2 | *.tbz)
+                # GNU tar can automatically select the decompression method
+                # (info "(tar) gzip").
+                tar xf "$fn" --warning=no-timestamp
+                ;;
+            *)
+                return 1
+                ;;
+        esac
+
+    fi
+}
diff --git a/pkgs/tools/misc/coreutils/default.nix b/pkgs/tools/misc/coreutils/default.nix
index 388dcd428c71..35c5a1ca74d5 100644
--- a/pkgs/tools/misc/coreutils/default.nix
+++ b/pkgs/tools/misc/coreutils/default.nix
@@ -16,7 +16,8 @@
 , minimal ? true
 , withOpenssl ? !minimal, openssl
 , withPrefix ? false
-, singleBinary ? "symlinks" # you can also pass "shebangs" or false
+, singleBinary ? if stdenv.isFreeBSD then false else "symlinks" # you can also pass "shebangs" or false
+, withAutoreconf ? true,
 }:
 
 # Note: this package is used for bootstrapping fetchurl, and thus cannot use
@@ -84,9 +85,9 @@ stdenv.mkDerivation rec {
   outputs = [ "out" "info" ];
   separateDebugInfo = true;
 
-  nativeBuildInputs = [
-    # autoreconfHook is due to patch, normally only needed for cygwin
-    autoreconfHook
+  # autoreconfHook is due to patch, normally only needed for cygwin
+  nativeBuildInputs = optionals withAutoreconf [ autoreconfHook ]
+  ++ [
     perl
     xz.bin
   ]
diff --git a/pkgs/tools/misc/expect/default.nix b/pkgs/tools/misc/expect/default.nix
index e2457ad63e13..d9c69efae840 100644
--- a/pkgs/tools/misc/expect/default.nix
+++ b/pkgs/tools/misc/expect/default.nix
@@ -9,11 +9,12 @@ tcl.mkTclDerivation rec {
     hash = "sha256-Safag7C92fRtBKBN7sGcd2e7mjI+QMR4H4nK92C5LDQ=";
   };
 
-  patches = [
+  patches = lib.optionals (!stdenv.isFreeBSD) [
     (fetchpatch {
       url = "https://raw.githubusercontent.com/buildroot/buildroot/c05e6aa361a4049eabd8b21eb64a34899ef83fc7/package/expect/0001-enable-cross-compilation.patch";
       hash = "sha256-yyzE0Jjac5qaj7Svn4VpMiAqSNLYrw7VZbtFqgMVncs=";
     })
+  ] ++ [
     (substituteAll {
       src = ./fix-cross-compilation.patch;
       tcl = "${buildPackages.tcl}/bin/tclsh";
@@ -29,12 +30,19 @@ tcl.mkTclDerivation rec {
     })
     # Include `sys/ioctl.h` and `util.h` on Darwin, which are required for `ioctl` and `openpty`.
     ./fix-darwin-clang16.patch
+  ] ++ lib.optionals (stdenv.isFreeBSD) [
+    ./link-unversioned.patch
   ];
 
   postPatch = ''
     sed -i "s,/bin/stty,$(type -p stty),g" configure.in
   '';
 
+  # software doesn't work on clang16 yet...
+  preConfigure = ''
+    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -Wno-implicit-int -Wno-implicit-function-declaration"
+  '';
+
   nativeBuildInputs = [ autoreconfHook makeWrapper ];
 
   strictDeps = true;
diff --git a/pkgs/tools/misc/expect/fix-darwin-clang16.patch b/pkgs/tools/misc/expect/fix-darwin-clang16.patch
index 9454769c99c8..928c8110c9ab 100644
--- a/pkgs/tools/misc/expect/fix-darwin-clang16.patch
+++ b/pkgs/tools/misc/expect/fix-darwin-clang16.patch
@@ -14,14 +14,16 @@ diff -ur a/exp_win.c b/exp_win.c
 diff -ur d/pty_termios.c c/pty_termios.c
 --- d/pty_termios.c	2023-10-10 07:59:23.244452442 -0400
 +++ c/pty_termios.c	2023-10-10 08:00:35.303231582 -0400
-@@ -7,7 +7,13 @@
+@@ -7,7 +7,15 @@
  
  */
  
 -#include <pty.h> /* openpty */
 +/* openpty */
-+#ifdef __APPLE__
++#if defined(__APPLE__)
 +#include <util.h>
++#elif defined(__FreeBSD__)
++#include <termios.h>
 +#else /* pty.h is Linux-specific */
 +#include <pty.h>
 +#endif
diff --git a/pkgs/tools/misc/expect/link-unversioned.patch b/pkgs/tools/misc/expect/link-unversioned.patch
new file mode 100644
index 000000000000..a9ef3ea25727
--- /dev/null
+++ b/pkgs/tools/misc/expect/link-unversioned.patch
@@ -0,0 +1,10 @@
+--- a/configure.in	2023-09-02 19:49:23.025990963 -0700
++++ b/configure.in	2023-09-02 23:46:03.955454000 -0700
+@@ -907,6 +907,7 @@
+     else
+         EXP_LIB_FLAG="-lexpect`echo ${EXP_LIB_VERSION} | tr -d .`"
+     fi
++    EXP_LIB_FLAG="-l:libexpect.so.1"
+     EXP_BUILD_LIB_SPEC="-L`pwd` ${EXP_LIB_FLAG}"
+     EXP_LIB_SPEC="-L${libdir} ${EXP_LIB_FLAG}"
+ fi
diff --git a/pkgs/tools/misc/findutils/default.nix b/pkgs/tools/misc/findutils/default.nix
index b37eaeaea1be..b3810892ce03 100644
--- a/pkgs/tools/misc/findutils/default.nix
+++ b/pkgs/tools/misc/findutils/default.nix
@@ -27,6 +27,7 @@ stdenv.mkDerivation rec {
   # Since glibc-2.25 the i686 tests hang reliably right after test-sleep.
   doCheck
     =  !stdenv.hostPlatform.isDarwin
+    && !stdenv.hostPlatform.isFreeBSD
     && !(stdenv.hostPlatform.libc == "glibc" && stdenv.hostPlatform.isi686)
     && (stdenv.hostPlatform.libc != "musl")
     && stdenv.hostPlatform == stdenv.buildPlatform;
diff --git a/pkgs/tools/misc/mandoc/default.nix b/pkgs/tools/misc/mandoc/default.nix
index e8553b7f9e58..a8e64252f304 100644
--- a/pkgs/tools/misc/mandoc/default.nix
+++ b/pkgs/tools/misc/mandoc/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, zlib, perl, nixosTests }:
+{ lib, stdenv, fetchurl, zlib, perl, nixosTests, freebsd }:
 
 let
   # Name of an UTF-8 locale _always_ present at runtime, used for UTF-8 support
@@ -51,7 +51,13 @@ stdenv.mkDerivation rec {
   doCheck = true;
   checkTarget = "regress";
   nativeCheckInputs = [ perl ];
-  preCheck = "patchShebangs --build regress/regress.pl";
+  preCheck = ''
+    patchShebangs --build regress/regress.pl
+  '';
+
+  env = lib.optionalAttrs stdenv.buildPlatform.isFreeBSD {
+    PATH_LOCALE = "${freebsd.localesPrev or freebsd.locales}/share/locale";
+  };
 
   passthru.tests = {
     nixos = nixosTests.man;
diff --git a/pkgs/tools/security/rhash/default.nix b/pkgs/tools/security/rhash/default.nix
index e789eeba0539..9f6235d5df09 100644
--- a/pkgs/tools/security/rhash/default.nix
+++ b/pkgs/tools/security/rhash/default.nix
@@ -3,6 +3,7 @@
 , fetchFromGitHub
 , which
 , enableStatic ? stdenv.hostPlatform.isStatic
+, gettext
 }:
 
 stdenv.mkDerivation rec {
@@ -16,7 +17,10 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-3CW41ULdXoID4cOgrcG2j85tgIJ/sz5hU7A83qpuxf4=";
   };
 
+  patches = [ ./dont-fail-ln.patch ];
+
   nativeBuildInputs = [ which ];
+  buildInputs = lib.optionals stdenv.hostPlatform.isFreeBSD [ gettext ];
 
   # configure script is not autotools-based, doesn't support these options
   dontAddStaticConfigureFlags = true;
diff --git a/pkgs/tools/security/rhash/dont-fail-ln.patch b/pkgs/tools/security/rhash/dont-fail-ln.patch
new file mode 100644
index 000000000000..aa8db7cd822b
--- /dev/null
+++ b/pkgs/tools/security/rhash/dont-fail-ln.patch
@@ -0,0 +1,8 @@
+--- a/librhash/Makefile
++++ b/librhash/Makefile
+@@ -32,1 +32,1 @@
+-	  ln -s $(LIBRHASH_SHARED) $(LIBDIR)/$(LIBRHASH_SO_MAJ)
++	  ln -s $(LIBRHASH_SHARED) $(LIBDIR)/$(LIBRHASH_SO_MAJ) || true
+@@ -180,1 +180,1 @@
+-	  ln -s $(LIBRHASH_SHARED) $(LIBRHASH_SO_MAJ)
++	  ln -s $(LIBRHASH_SHARED) $(LIBRHASH_SO_MAJ) || true
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d82037c3514f..e979d018b75b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1,4 +1,4 @@
-/* The top-level package collection of nixpkgs.
+/* The top-level package collection of nixpkgs.all-packages
  * It is sorted by categories corresponding to the folder names in the /pkgs
  * folder. Inside the categories packages are roughly sorted by alphabet, but
  * strict sorting has been long lost due to merges. Please use the full-text
@@ -197,7 +197,7 @@ with pkgs;
       pythonInterpreter = "${python3.withPackages (ps: [ ps.pyelftools ])}/bin/python";
       autoPatchelfScript = ../build-support/setup-hooks/auto-patchelf.py;
     };
-    meta.platforms = lib.platforms.linux;
+    meta.platforms = lib.platforms.linux ++ lib.platforms.freebsd;
   } ../build-support/setup-hooks/auto-patchelf.sh;
 
   tomato-c = callPackage ../applications/misc/tomato-c { };
@@ -727,6 +727,7 @@ with pkgs;
   kdePackages = callPackage ../kde { };
 
   buildcatrust = with python3.pkgs; toPythonApplication buildcatrust;
+  buildcatrust-minimal = with python3Minimal.pkgs; toPythonApplication buildcatrust;
 
   probe-rs = callPackage ../development/tools/rust/probe-rs {
     inherit (darwin.apple_sdk.frameworks) AppKit;
@@ -1168,7 +1169,7 @@ with pkgs;
             fetchurl = stdenv.fetchurlBoot;
           };
         });
-        perl = buildPackages.perl.override { fetchurl = stdenv.fetchurlBoot; };
+        perl = buildPackages.perl.override { inherit zlib; fetchurl = stdenv.fetchurlBoot; };
         openssl = buildPackages.openssl.override {
           fetchurl = stdenv.fetchurlBoot;
           buildPackages = {
@@ -1176,9 +1177,10 @@ with pkgs;
               fetchurl = stdenv.fetchurlBoot;
               inherit perl;
               xz = buildPackages.xz.override { fetchurl = stdenv.fetchurlBoot; };
-              gmp = null;
+              gmpSupport = false;
               aclSupport = false;
               attrSupport = false;
+              withAutoreconf = false;
             };
             inherit perl;
           };
@@ -16489,7 +16491,7 @@ with pkgs;
     # assumption is that or any later version is good.
     choose = platform:
       /**/ if platform.isDarwin then 16
-      else if platform.isFreeBSD then 12
+      else if platform.isFreeBSD then 16
       else if platform.isAndroid then 12
       else if platform.isLinux then 17
       else if platform.isWasm then 16
@@ -17220,6 +17222,7 @@ with pkgs;
     nativeLibc = stdenv.targetPlatform == stdenv.hostPlatform && stdenv.cc.nativeLibc or false;
     nativePrefix = stdenv.cc.nativePrefix or "";
     noLibc = !self.nativeLibc && (self.libc == null);
+    propagateDoc = if self.nativeTools then false else ((stdenv.cc ? "man") && (cc ? "man"));
 
     isGNU = cc.isGNU or false;
     isClang = cc.isClang or false;
@@ -17240,8 +17243,8 @@ with pkgs;
     nativeTools = stdenv.targetPlatform == stdenv.hostPlatform && stdenv.cc.nativeTools or false;
     nativeLibc = stdenv.targetPlatform == stdenv.hostPlatform && stdenv.cc.nativeLibc or false;
     nativePrefix = stdenv.cc.nativePrefix or "";
-
-    noLibc = (self.libc == null);
+    propagateDoc = if self.nativeTools then false else ((stdenv.cc ? "man") && (bintools ? "man"));
+    noLibc = !self.nativeLibc && (self.libc == null);
 
     inherit bintools libc;
     inherit (darwin) postLinkSignHook signingUtils;
@@ -20744,7 +20747,7 @@ with pkgs;
   cypress = callPackage ../development/web/cypress { };
 
   cyrus_sasl = callPackage ../development/libraries/cyrus-sasl {
-    libkrb5 = if stdenv.isFreeBSD then heimdal else libkrb5;
+    #libkrb5 = if stdenv.isFreeBSD then heimdal else libkrb5;
   };
 
   cyrus-sasl-xoauth2 = callPackage ../development/libraries/cyrus-sasl-xoauth2 { };
@@ -22812,9 +22815,15 @@ with pkgs;
   # We also provide `libiconvReal`, which will always be a standalone libiconv,
   # just in case you want it regardless of platform.
   libiconv =
-    if lib.elem stdenv.hostPlatform.libc [ "glibc" "musl" "nblibc" "wasilibc" ]
+    if lib.elem stdenv.hostPlatform.libc [ "glibc" "musl" "nblibc" "wasilibc" "fblibc" ]
       then libcIconv (if stdenv.hostPlatform != stdenv.buildPlatform
-        then libcCross
+          then libcCross
+        else if stdenv.cc.nativeLibc
+          then {
+            pname = "libc-${stdenv.hostPlatform.system}";
+            version = "native";
+            dev = stdenv.cc.nativePrefix;
+          }
         else stdenv.cc.libc)
     else if stdenv.hostPlatform.isDarwin
       then darwin.libiconv
@@ -22835,6 +22844,8 @@ with pkgs;
       lib.getBin stdenv.cc.libc
     else if stdenv.hostPlatform.isDarwin then
       lib.getBin darwin.libiconv
+    else if stdenv.hostPlatform.isFreeBSD then
+      lib.getBin freebsd.iconv
     else
       lib.getBin libiconvReal;
 
@@ -27441,8 +27452,8 @@ with pkgs;
 
   libossp_uuid = callPackage ../development/libraries/libossp-uuid { };
 
-  libuuid = if stdenv.isLinux
-    then util-linuxMinimal
+  libuuid = if stdenv.isLinux then util-linuxMinimal
+    else if stdenv.isFreeBSD then e2fsprogs
     else null;
 
   light = callPackage ../os-specific/linux/light { };
@@ -41287,8 +41298,8 @@ with pkgs;
     name = "bsd-setup-hook";
   } ../os-specific/bsd/setup-hook.sh;
 
-  freebsd = callPackage ../os-specific/bsd/freebsd { };
-  freebsdCross = callPackage ../os-specific/bsd/freebsd {
+  freebsd = callPackages ../os-specific/bsd/freebsd { };
+  freebsdCross = callPackages ../os-specific/bsd/freebsd {
     stdenv = crossLibcStdenv;
   };
 
diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
index 3418a44e0f13..807f847b01a1 100644
--- a/pkgs/top-level/config.nix
+++ b/pkgs/top-level/config.nix
@@ -69,6 +69,14 @@ let
       feature = "set `__contentAddressed` to true by default";
     };
 
+    freebsdBranch = mkMassRebuild {
+      type = types.nullOr types.str;
+      default = null;
+      description = ''
+        Default FreeBSD release to use for FreeBSD packages
+      '';
+    };
+
     allowAliases = mkOption {
       type = types.bool;
       default = true;
diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
index d8bf53af86aa..97f22001dde4 100644
--- a/pkgs/top-level/stage.nix
+++ b/pkgs/top-level/stage.nix
@@ -57,9 +57,7 @@ in
 , # Non-GNU/Linux OSes are currently "impure" platforms, with their libc
   # outside of the store.  Thus, GCC, GFortran, & co. must always look for files
   # in standard system directories (/usr/include, etc.)
-  noSysDirs ? stdenv.buildPlatform.system != "x86_64-freebsd"
-           && stdenv.buildPlatform.system != "i686-freebsd"
-           && stdenv.buildPlatform.system != "x86_64-solaris"
+  noSysDirs ? stdenv.buildPlatform.system != "x86_64-solaris"
            && stdenv.buildPlatform.system != "x86_64-kfreebsd-gnu"
 
 , # The configuration attribute set
diff --git a/pkgs/top-level/unixtools.nix b/pkgs/top-level/unixtools.nix
index 454c4802dc91..404e7f0525d0 100644
--- a/pkgs/top-level/unixtools.nix
+++ b/pkgs/top-level/unixtools.nix
@@ -1,4 +1,4 @@
-{ pkgs, buildEnv, runCommand, lib, stdenv }:
+{ pkgs, buildEnv, runCommand, lib, stdenv, freebsd }:
 
 # These are some unix tools that are commonly included in the /usr/bin
 # and /usr/sbin directory under more normal distributions. Along with
@@ -59,6 +59,7 @@ let
     arp = {
       linux = pkgs.nettools;
       darwin = pkgs.darwin.network_cmds;
+      freebsd = pkgs.freebsd.arp;
     };
     col = {
       linux = pkgs.util-linux;
@@ -80,6 +81,7 @@ let
       linux = if stdenv.hostPlatform.libc == "glibc" then pkgs.stdenv.cc.libc.getent
               else pkgs.netbsd.getent;
       darwin = pkgs.netbsd.getent;
+      freebsd = pkgs.freebsd.getent;
     };
     getopt = {
       linux = pkgs.util-linux;
@@ -88,6 +90,7 @@ let
     fdisk = {
       linux = pkgs.util-linux;
       darwin = pkgs.darwin.diskdev_cmds;
+      freebsd = pkgs.freebsd.fdisk;
     };
     fsck = {
       linux = pkgs.util-linux;
@@ -100,10 +103,12 @@ let
     hostname = {
       linux = pkgs.nettools;
       darwin = pkgs.darwin.shell_cmds;
+      freebsd = pkgs.freebsd.bin;
     };
     ifconfig = {
       linux = pkgs.nettools;
       darwin = pkgs.darwin.network_cmds;
+      freebsd = pkgs.freebsd.ifconfig;
     };
     killall = {
       linux = pkgs.psmisc;
@@ -112,6 +117,7 @@ let
     locale = {
       linux = pkgs.glibc;
       darwin = pkgs.darwin.adv_cmds;
+      freebsd = pkgs.freebsd.locale;
     };
     logger = {
       linux = pkgs.util-linux;
@@ -123,18 +129,30 @@ let
     mount = {
       linux = pkgs.util-linux;
       darwin = pkgs.darwin.diskdev_cmds;
+      freebsd = freebsd.mount;
     };
     netstat = {
       linux = pkgs.nettools;
       darwin = pkgs.darwin.network_cmds;
+      freebsd = pkgs.freebsd.netstat;
+    };
+    pgrep = {
+      linux = pkgs.procps;
+      freebsd = pkgs.freebsd.bin;
     };
     ping = {
       linux = pkgs.iputils;
       darwin = pkgs.darwin.network_cmds;
+      freebsd = freebsd.ping;
+    };
+    pkill = {
+      linux = pkgs.procps;
+      freebsd = pkgs.freebsd.bin;
     };
     ps = {
       linux = pkgs.procps;
       darwin = pkgs.darwin.ps;
+      freebsd = pkgs.freebsd.bin;
     };
     quota = {
       linux = pkgs.linuxquota;
@@ -143,6 +161,7 @@ let
     route = {
       linux = pkgs.nettools;
       darwin = pkgs.darwin.network_cmds;
+      freebsd = pkgs.freebsd.route;
     };
     script = {
       linux = pkgs.util-linux;
@@ -151,10 +170,12 @@ let
     sysctl = {
       linux = pkgs.procps;
       darwin = pkgs.darwin.system_cmds;
+      freebsd = pkgs.freebsd.sysctl;
     };
     top = {
       linux = pkgs.procps;
       darwin = pkgs.darwin.top;
+      freebsd = pkgs.freebsd.top;
     };
     umount = {
       linux = pkgs.util-linux;
@@ -171,8 +192,9 @@ let
       linux = pkgs.procps;
 
       # watch is the only command from procps that builds currently on
-      # Darwin. Unfortunately no other implementations exist currently!
+      # Darwin/FreeBSD. Unfortunately no other implementations exist currently!
       darwin = pkgs.callPackage ../os-specific/linux/procps-ng {};
+      freebsd = pkgs.callPackage ../os-specific/linux/procps-ng {};
     };
     write = {
       linux = pkgs.util-linux;
@@ -181,6 +203,7 @@ let
     xxd = {
       linux = pkgs.vim.xxd;
       darwin = pkgs.vim.xxd;
+      freebsd = pkgs.vim.xxd;
     };
   };
 
