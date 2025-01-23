From: "ruro" <ruro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: xar
Date: Thu, 23 Jan 2025 17:38:40 +0000
Message-ID: <376178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376178
X-GitHub-Login: ruro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce
```sh
nix build 'github:nixos/nixpkgs/9e4d5190a9482a1fb9d18adf0bdb83c6e506eaab#xar' --print-out-paths --no-link
```
where `9e4d5190a9482a1fb9d18adf0bdb83c6e506eaab` is the current `nixos-unstable`.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/286033344

### Relevant log output
```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/m0rn4sy7h605c3zmmyrqb9hkq7p618vy-source
source root is source/xar
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/p8b1z6n9qcgy4x6q3cmsdzx60yad9d1v-0001-Update-tests-for-Python-3-and-Nix-sandbox.patch
patching file test/attr.py
patching file test/buffer.c
patching file test/checksums.py
patching file test/compression.py
patching file test/data.py
patching file test/hardlink.py
patching file test/heap.py
patching file test/integrity.py
patching file test/run-all.py
patching file test/util.py
patching file test/validate.c
applying patch /nix/store/gim3gxx5jkkwk05r355cs023qra55pj1-0002-Update-for-modern-liblzma5-versions.patch
patching file lib/lzmaxar.c
applying patch /nix/store/dnl7k0izh4w3jpw09hf46snlfw114gih-0003-Fix-undefined-EXT2_ECOMPR_FL-for-e2fsprogs.patch
patching file lib/ext2.c
applying patch /nix/store/wys5hz3ivnir7q9mzdgrhyi7rhyinr2b-0004-Fix-compatibility-with-openssl-1.0.patch
patching file lib/hash.c
applying patch /nix/store/ins9k4dw0gs9iqi2gd2dhj1g4y9dcycw-0005-Fix-configure.ac-for-Linux-headers.patch
patching file configure.ac
patching file include/config.h.in
patching file lib/util.c
applying patch /nix/store/39ipvg8shb5qgxkrd6w9x4vbfqqz24pp-0006-Fix-more-non-Darwin-stuff.patch
patching file include/xar.h.in
patching file lib/linuxattr.c
applying patch /nix/store/fwgifqz2mqs1wx4drppja4girqd8c3sc-0007-replace-initialized-constant-with-define-statement.patch
patching file lib/filetree.c
applying patch /nix/store/73qy0kda2d5qmnczfh7qqyq1acp62vbq-0008-Fix-configure.ac-not-finding-AR-with-target-prefix.patch
patching file configure.ac
applying patch /nix/store/kpkc0p7nm2x5iiy0km4pq4wwq1l0p8zy-0009-Add-useless-descriptions-to-AC_DEFINE.patch
patching file configure.ac
applying patch /nix/store/s8q2xzixrsps9h64dpvpajv6pjy65kfl-0010-Update-configure.ac-for-openssl-libxml2-liblzma-and-.patch
patching file configure.ac
applying patch /nix/store/pf7919pkd4r4rvngp1pwbgb5jvk4ag11-0011-Fix-missing-includes-and-silence-string-format-warni.patch
patching file lib/Makefile.inc.in
patching file lib/darwinattr.c
patching file lib/ea.c
patching file lib/ext2.c
patching file lib/util.c
patching file src/xar_internal.h
applying patch /nix/store/x8cdwcfr5a8kws371n2lgkhisgqc7l31-0012-Fix-char-signedness-for-ARM-and-PowerPC.patch
patching file lib/b64.c
patching file src/xar.c
applying patch /nix/store/lrs8wfi7jl06d1dxpcdpqvhbzz17cfk5-0013-Enable-extended-attributes-for-btrfs.patch
patching file lib/linuxattr.c
applying patch /nix/store/a99kyj8cm1g9pw0d1fdidrf5nd9yva8z-0014-Fix-segfault-when-copying-xattr-buffers.patch
patching file lib/linuxattr.c
applying patch /nix/store/yp52g0wbhcr26dfwbbn0663qml3hfwfd-0015-Fix-segfault-in-xar_attrcopy_from_heap.patch
patching file lib/data.c
patching file lib/io.c
Hunk #1 succeeded at 527 (offset -2 lines).
applying patch /nix/store/gl2vqsbjakiw3gypqkpc8z8m5n7v705f-0016-Do-not-set-property-for-empty-ACL.patch
patching file configure.ac
patching file include/config.h.in
patching file lib/stat.c
applying patch /nix/store/q14n7xivsfrsfvpkvf2id38cs4aj58yb-0017-Fix-time-format-for-musl.patch
patching file lib/stat.c
applying patch /nix/store/wjhzc9ql2bqw954pffvfhm3ljbxnli9n-0018-Replace-memcpy-with-memmove-for-musl.patch
patching file lib/io.c
Hunk #1 succeeded at 648 (offset -2 lines).
applying patch /nix/store/jqhyhhgkcsfd665y7a4sk2f9iq77m2fh-0019-Prefer-OpenSSL-over-CommonCrypto-if-available.patch
patching file configure.ac
patching file include/config.h.in
patching file lib/archive.h
patching file lib/hash.c
applying patch /nix/store/7nrds3i4r641bjxya8x661b1sb5n3x9v-0020-Fall-back-to-readlink-on-Linux.patch
patching file lib/archive.c
Running phase: autoreconfPhase
@nix { "action": "setPhase", "phase": "autoreconfPhase" }
autoreconf: export WARNINGS=
autoreconf: Entering directory '.'
autoreconf: configure.ac: not using Gettext
autoreconf: running: aclocal --force 
autoreconf: configure.ac: tracing
autoreconf: configure.ac: not using Libtool
autoreconf: configure.ac: not using Intltool
autoreconf: configure.ac: not using Gtkdoc
autoreconf: running: /nix/store/n4v3lpx257h8njmrz51rvv0128ydwisx-autoconf-2.72/bin/autoconf --force
configure.ac:96: warning: The macro 'AC_HELP_STRING' is obsolete.
configure.ac:96: You should run autoupdate.
./lib/autoconf/general.m4:204: AC_HELP_STRING is expanded from...
./lib/autoconf/general.m4:1534: AC_ARG_ENABLE is expanded from...
configure.ac:96: the top level
configure.ac:104: warning: The macro 'AC_HELP_STRING' is obsolete.
configure.ac:104: You should run autoupdate.
./lib/autoconf/general.m4:204: AC_HELP_STRING is expanded from...
./lib/autoconf/general.m4:1534: AC_ARG_ENABLE is expanded from...
configure.ac:104: the top level
configure.ac:227: warning: The macro 'AC_ERROR' is obsolete.
configure.ac:227: You should run autoupdate.
./lib/autoconf/oldnames.m4:34: AC_ERROR is expanded from...
configure.ac:227: the top level
configure.ac:238: warning: The macro 'AC_ERROR' is obsolete.
configure.ac:238: You should run autoupdate.
./lib/autoconf/oldnames.m4:34: AC_ERROR is expanded from...
configure.ac:238: the top level
configure.ac:251: warning: The macro 'AC_ERROR' is obsolete.
configure.ac:251: You should run autoupdate.
./lib/autoconf/oldnames.m4:34: AC_ERROR is expanded from...
configure.ac:251: the top level
configure.ac:264: warning: The macro 'AC_ERROR' is obsolete.
configure.ac:264: You should run autoupdate.
./lib/autoconf/oldnames.m4:34: AC_ERROR is expanded from...
configure.ac:264: the top level
configure.ac:349: warning: The macro 'AC_CONFIG_HEADER' is obsolete.
configure.ac:349: You should run autoupdate.
./lib/autoconf/status.m4:719: AC_CONFIG_HEADER is expanded from...
configure.ac:349: the top level
autoreconf: running: /nix/store/n4v3lpx257h8njmrz51rvv0128ydwisx-autoconf-2.72/bin/autoheader --force
autoreconf: configure.ac: not using Automake
autoreconf: './install-sh' is updated
autoreconf: './config.sub' is updated
autoreconf: './config.guess' is updated
autoreconf: Leaving directory '.'
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Updating Autotools / GNU config script to a newer upstream version: ./config.sub
Updating Autotools / GNU config script to a newer upstream version: ./config.guess
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
patching script interpreter paths in ./configure
./configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/4fvc5fm8bszmkydng1ivrvr5cbvr1g60-bash-5.2p37/bin/sh"
configure flags: --disable-static --prefix=/nix/store/phrqyy5lll5z92jkggvzv6q4q3fh7b85-xar-501 --bindir=/nix/store/phrqyy5lll5z92jkggvzv6q4q3fh7b85-xar-501/bin --sbindir=/nix/store/phrqyy5lll5z92jkggvzv6q4q3fh7b85-xar-501/sbin --includedir=/nix/store/226v1gxd0rkczcrplmzgxp1jz1xz6xc5-xar-501-dev/include --oldincludedir=/nix/store/226v1gxd0rkczcrplmzgxp1jz1xz6xc5-xar-501-dev/include --mandir=/nix/store/phrqyy5lll5z92jkggvzv6q4q3fh7b85-xar-501/share/man --infodir=/nix/store/phrqyy5lll5z92jkggvzv6q4q3fh7b85-xar-501/share/info --docdir=/nix/store/phrqyy5lll5z92jkggvzv6q4q3fh7b85-xar-501/share/doc/xar --libdir=/nix/store/6caxy1y72wdkavks51hhsdwqnhpyj563-xar-501-lib/lib --libexecdir=/nix/store/6caxy1y72wdkavks51hhsdwqnhpyj563-xar-501-lib/libexec --localedir=/nix/store/6caxy1y72wdkavks51hhsdwqnhpyj563-xar-501-lib/share/locale
checking for gcc... gcc
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables... 
checking whether we are cross compiling... no
checking for suffix of object files... o
checking whether the compiler supports GNU C... yes
checking whether gcc accepts -g... yes
checking for gcc option to enable C11 features... none needed
checking for gcc option to enable large file support... none needed
checking how to run the C preprocessor... gcc -E
checking for a BSD-compatible install... /nix/store/pw26z7msfmv291jq1qpp8bbaprs5hkfk-coreutils-9.5/bin/install -c
checking for ar... ar
checking for ranlib... ranlib
checking for autoconf... /nix/store/n4v3lpx257h8njmrz51rvv0128ydwisx-autoconf-2.72/bin/autoconf
checking whether to build shared libraries... yes
checking whether to build static libraries... no
checking build system type... x86_64-pc-linux-gnu
checking host system type... x86_64-pc-linux-gnu
checking for stdio.h... yes
checking for stdlib.h... yes
checking for string.h... yes
checking for inttypes.h... yes
checking for stdint.h... yes
checking for strings.h... yes
checking for sys/stat.h... yes
checking for sys/types.h... yes
checking for unistd.h... yes
checking for sys/acl.h... yes
checking for acl/libacl.h... yes
checking for ext2fs/ext2_fs.h... yes
checking for sys/statfs.h... yes
checking for sys/vfs.h... yes
checking for sys/xattr.h... yes
checking for sys/param.h... yes
checking for sys/extattr.h... no
checking for libutil.h... no
checking for gcc options needed to detect all undeclared functions... none needed
checking whether acl_extended_file is declared... yes
checking for lgetxattr... yes
checking for lsetxattr... yes
checking for getxattr... yes
checking for setxattr... yes
checking for getattrlist... no
checking for setattrlist... no
checking for lchmod... yes
checking for lchown... yes
checking for chflags... no
checking for statvfs... yes
checking for statfs... yes
checking for strmode... no
checking for struct statfs.f_fstypename... no
checking for struct statfs.f_iosize... no
checking for struct statfs.f_bsize... yes
checking for struct statvfs.f_fstypename... no
checking for struct stat.st_flags... no
checking size of uid_t... 4
checking size of gid_t... 4
checking size of ino_t... 8
checking size of dev_t... 8
checking for acl_get_file in -lacl... yes
checking for asprintf... yes
checking for library containing fts_close... none required
checking for libxml/xmlwriter.h... yes
checking for xmlInitParser in -lxml2... yes
checking for zlib.h... yes
checking for deflate in -lz... yes
checking for openssl/evp.h... yes
checking for OPENSSL_config in -lcrypto... yes
checking for bzlib.h... yes
checking for BZ2_bzCompress in -lbz2... yes
checking for lzma.h... yes
checking for lzma_stream_decoder in -llzma... yes
checking for pthread.h... yes
checking for pthread_mutex_lock in -lpthread... yes
configure: creating ./config.status
config.status: creating cfgoutputs.stamp
config.status: creating Makefile
config.status: creating include/xar.h
config.status: creating lib/Makefile.inc
config.status: creating lib/libxar.la.in
config.status: creating src/Makefile.inc
config.status: creating xar.spec
config.status: creating cfghdrs.stamp
config.status: creating include/config.h
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: SHELL=/nix/store/4fvc5fm8bszmkydng1ivrvr5cbvr1g60-bash-5.2p37/bin/bash
gcc -Wall -g  -fPIC -DPIC -Ilib -Iinclude -Iinclude -D_GNU_SOURCE -c lib/archive.c -o lib/archive.o
In file included from lib/archive.h:47,
                 from lib/archive.c:64:
lib/hash.h:43: warning: ignoring '#pragma mark Hash' [-Wunknown-pragmas]
   43 | #pragma mark Hash Wrapper Object
lib/hash.h:53: warning: ignoring '#pragma mark datamod' [-Wunknown-pragmas]
   53 | #pragma mark datamod
In file included from lib/archive.c:67:
lib/io.h:91: warning: ignoring '#pragma mark internal' [-Wunknown-pragmas]
   91 | #pragma mark internal
lib/archive.c: In function 'xar_open':
lib/archive.c:211: warning: ignoring '#pragma clang diagnostic' [-Wunknown-pragmas]
  211 | #pragma clang diagnostic push
lib/archive.c:212: warning: ignoring '#pragma clang diagnostic' [-Wunknown-pragmas]
  212 | #pragma clang diagnostic ignored "-Wunguarded-availability-new"
lib/archive.c:214: warning: ignoring '#pragma clang diagnostic' [-Wunknown-pragmas]
  214 | #pragma clang diagnostic pop
lib/archive.c: In function 'xar_fdopen_digest_verify':
lib/archive.c:522:33: error: passing argument 2 of 'readlink' from incompatible pointer type [-Wincompatible-pointer-types]
  522 |         if (readlink(proc_buff, &path_buff, PATH_MAX) < 0) {
      |                                 ^~~~~~~~~~
      |                                 |
      |                                 char (*)[4096]
In file included from /nix/store/hn4s3cq7368jkb2db02gzxhdzfa3g9zp-glibc-2.40-36-dev/include/features.h:511,
                 from /nix/store/hn4s3cq7368jkb2db02gzxhdzfa3g9zp-glibc-2.40-36-dev/include/bits/libc-header-start.h:33,
                 from /nix/store/hn4s3cq7368jkb2db02gzxhdzfa3g9zp-glibc-2.40-36-dev/include/stdlib.h:26,
                 from lib/archive.c:41:
/nix/store/hn4s3cq7368jkb2db02gzxhdzfa3g9zp-glibc-2.40-36-dev/include/bits/unistd.h:82:18: note: expected 'char * restrict' but argument is of type 'char (*)[4096]'
   82 |                  __fortify_clang_overload_arg0 (char *, __restrict, __buf),
      |                  ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
lib/archive.c: In function 'xar_close':
lib/archive.c:641:41: warning: unused variable 'rbytes' [-Wunused-variable]
  641 |                 int fd, r, off, wbytes, rbytes;
      |                                         ^~~~~~
lib/archive.c:635:13: warning: variable 'ret' set but not used [-Wunused-but-set-variable]
  635 |         int ret, retval = 0;
      |             ^~~
lib/archive.c: In function 'xar_opt_set':
lib/archive.c:984:20: warning: unused variable 'currentAttr' [-Wunused-variable]
  984 |         xar_attr_t currentAttr, a;
      |                    ^~~~~~~~~~~
lib/archive.c: In function 'xar_unserialize':
lib/archive.c:1741:19: warning: variable 'noattr' set but not used [-Wunused-but-set-variable]
 1741 |         int type, noattr, ret;
      |                   ^~~~~~
lib/archive.c:1740:40: warning: variable 'uri' set but not used [-Wunused-but-set-variable]
 1740 |         const xmlChar *name, *prefix, *uri;
      |                                        ^~~
lib/archive.c:1740:31: warning: variable 'prefix' set but not used [-Wunused-but-set-variable]
 1740 |         const xmlChar *name, *prefix, *uri;
      |                               ^~~~~~
lib/archive.c: In function '_xar_open_digest_verify_impl':
lib/archive.c:238:17: warning: ignoring return value of 'asprintf' declared with attribute 'warn_unused_result' [-Wunused-result]
  238 |                 asprintf(&tmp4, "%s/xar.heap.XXXXXX", XAR(ret)->dirname);
      |                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
lib/archive.c: In function 'xar_close':
lib/archive.c:695:17: warning: ignoring return value of 'asprintf' declared with attribute 'warn_unused_result' [-Wunused-result]
  695 |                 asprintf(&tmpser, "%s/xar.toc.XXXXXX", XAR(x)->dirname);
      |                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
lib/archive.c:700:17: warning: ignoring return value of 'asprintf' declared with attribute 'warn_unused_result' [-Wunused-result]
  700 |                 asprintf(&tmpser, "%s/xar.toc.XXXXXX", XAR(x)->dirname);
      |                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
lib/archive.c:805:17: warning: ignoring return value of 'write' declared with attribute 'warn_unused_result' [-Wunused-result]
  805 |                 write(XAR(x)->fd, &XAR(x)->header, sizeof(xar_header_t));
      |                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
lib/archive.c:838:25: warning: ignoring return value of 'write' declared with attribute 'warn_unused_result' [-Wunused-result]
  838 |                         write(XAR(x)->fd, chkstr, chklen);
      |                         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
lib/archive.c:870:41: warning: ignoring return value of 'write' declared with attribute 'warn_unused_result' [-Wunused-result]
  870 |                                         write(XAR(x)->fd, signed_data,XAR_SIGNATURE(sig)->len);
      |                                         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
lib/archive.c: In function 'xar_add_r':
lib/archive.c:1241:17: warning: ignoring return value of 'asprintf' declared with attribute 'warn_unused_result' [-Wunused-result]
 1241 |                 asprintf(&prefixstr, "%s../", prefix);
      |                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
lib/archive.c: In function 'xar_add_pseudodir':
lib/archive.c:1151:25: warning: ignoring return value of 'asprintf' declared with attribute 'warn_unused_result' [-Wunused-result]
 1151 |                         asprintf(&tmp, "%s", realpath);
      |                         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
lib/archive.c:1153:25: warning: ignoring return value of 'asprintf' declared with attribute 'warn_unused_result' [-Wunused-result]
 1153 |                         asprintf(&tmp, "%s%s%s", XAR(x)->path_prefix, prefix, name);
      |                         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
lib/archive.c:1187:25: warning: ignoring return value of 'asprintf' declared with attribute 'warn_unused_result' [-Wunused-result]
 1187 |                         asprintf(&tmp, "%s", realpath);
      |                         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
lib/archive.c:1189:25: warning: ignoring return value of 'asprintf' declared with attribute 'warn_unused_result' [-Wunused-result]
 1189 |                         asprintf(&tmp, "%s/%s%s", path, prefix, name);
      |                         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
lib/archive.c: In function 'xar_add_node':
lib/archive.c:1062:25: warning: ignoring return value of 'asprintf' declared with attribute 'warn_unused_result' [-Wunused-result]
 1062 |                         asprintf(&tmp, "%s", realpath);
      |                         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
lib/archive.c:1064:25: warning: ignoring return value of 'asprintf' declared with attribute 'warn_unused_result' [-Wunused-result]
 1064 |                         asprintf(&tmp, "%s%s%s", XAR(x)->path_prefix, prefix, name);
      |                         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
lib/archive.c:1098:25: warning: ignoring return value of 'asprintf' declared with attribute 'warn_unused_result' [-Wunused-result]
 1098 |                         asprintf(&tmp, "%s", realpath);
      |                         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
lib/archive.c:1100:25: warning: ignoring return value of 'asprintf' declared with attribute 'warn_unused_result' [-Wunused-result]
 1100 |                         asprintf(&tmp, "%s/%s%s", path, prefix, name);
      |                         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
make: *** [lib/Makefile.inc:200: lib/archive.o] Error 1
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.69, NixOS, 25.05 (Warbler), 25.05.20250107.bbcf085`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.25.3`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`

### Notify maintainers

@emilazy @reckenrode @toonn @copumpkin @tie

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/376178
