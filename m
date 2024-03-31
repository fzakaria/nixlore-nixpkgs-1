From: "hcsch" <hcsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: libarchive
Date: Sun, 31 Mar 2024 17:32:00 +0000
Message-ID: <300512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300512
X-GitHub-Login: hcsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *libarchive*

### Build log

```
warning: The interpretation of store paths arguments ending in `.drv` recently changed. If this command is now failing try again with '/nix/store/qkcddjvd5c3jvf33d8w2ag6gjyc9zsw1-libarchive-3.7.2.drv^*'
@nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: unpackPhase
unpacking source archive /nix/store/2rl3h0yyv8wpggxn3faxx39s9cz4ylml-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: patchPhase
applying patch /nix/store/8bpbkqscpywc5sd8r9i2hmmylf75lln0-32-bit-tests-fix.patch
patching file libarchive/test/test_write_filter_zstd.c
substituteStream(): WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file 'Makefile.am')
@nix { "action": "setPhase", "phase": "autoreconfPhase" }
Running phase: autoreconfPhase
autoreconf: export WARNINGS=
autoreconf: Entering directory '.'
autoreconf: configure.ac: not using Gettext
autoreconf: running: aclocal --force -I build/autoconf
autoreconf: configure.ac: tracing
autoreconf: running: libtoolize --copy --force
libtoolize: putting auxiliary files in AC_CONFIG_AUX_DIR, 'build/autoconf'.
libtoolize: copying file 'build/autoconf/ltmain.sh'
libtoolize: putting macros in AC_CONFIG_MACRO_DIRS, 'build/autoconf'.
libtoolize: copying file 'build/autoconf/libtool.m4'
libtoolize: copying file 'build/autoconf/ltoptions.m4'
libtoolize: copying file 'build/autoconf/ltsugar.m4'
libtoolize: copying file 'build/autoconf/ltversion.m4'
libtoolize: copying file 'build/autoconf/lt~obsolete.m4'
autoreconf: configure.ac: not using Intltool
autoreconf: configure.ac: not using Gtkdoc
autoreconf: running: aclocal --force -I build/autoconf
autoreconf: running: /nix/store/bs6m5dr9g1ki31418v1cnixlcb0plw8l-autoconf-2.72/bin/autoconf --force
configure.ac:116: warning: The macro 'AC_LIBTOOL_WIN32_DLL' is obsolete.
configure.ac:116: You should run autoupdate.
build/autoconf/ltoptions.m4:148: AC_LIBTOOL_WIN32_DLL is expanded from...
configure.ac:116: the top level
configure.ac:116: warning: AC_LIBTOOL_WIN32_DLL: Remove this warning and the call to _LT_SET_OPTION when you
configure.ac:116: put the 'win32-dll' option into LT_INIT's first parameter.
./lib/autoconf/general.m4:2434: AC_DIAGNOSE is expanded from...
build/autoconf/ltoptions.m4:148: AC_LIBTOOL_WIN32_DLL is expanded from...
configure.ac:116: the top level
configure.ac:117: warning: The macro 'AC_PROG_LIBTOOL' is obsolete.
configure.ac:117: You should run autoupdate.
build/autoconf/libtool.m4:100: AC_PROG_LIBTOOL is expanded from...
configure.ac:117: the top level
configure.ac:732: warning: The macro 'AC_PROG_GCC_TRADITIONAL' is obsolete.
configure.ac:732: You should run autoupdate.
./lib/autoconf/c.m4:1676: AC_PROG_GCC_TRADITIONAL is expanded from...
configure.ac:732: the top level
autoreconf: running: /nix/store/bs6m5dr9g1ki31418v1cnixlcb0plw8l-autoconf-2.72/bin/autoheader --force
...skipping...
 59: test_option_xattrs                                              ok (S)
 60: test_option_xz                                                  ok
 61: test_option_z                                                   ok
 62: test_option_zstd                                                ok
 63: test_patterns                                                   ok
 64: test_print_longpath                                             ok
 65: test_stdio                                                      ok
 66: test_strip_components                                           ok
 67: test_symlink_dir                                                ok
 68: test_version                                                    ok
 69: test_windows                                                    ok (S)

Totals:
  Tests run:               70
  Tests failed:             1
  Assertions checked:   84128
  Assertions failed:        2
  Skips reported:          11

Failing tests:
  33: test_option_fflags (2 failures)

Details for failing tests: /build/bsdtar_test.2024-03-31T17.08.20-000

FAIL bsdtar_test (exit status: 1)

============================================================================
Testsuite summary for libarchive 3.7.2
============================================================================
# TOTAL: 5
# PASS:  4
# SKIP:  0
# XFAIL: 0
# FAIL:  1
# XPASS: 0
# ERROR: 0
============================================================================
See ./test-suite.log
Please report to libarchive-discuss@googlegroups.com
============================================================================
make[3]: *** [Makefile:15447: test-suite.log] Error 1
make[3]: Leaving directory '/build/source'
make[2]: *** [Makefile:15555: check-TESTS] Error 2
make[2]: Leaving directory '/build/source'
make[1]: *** [Makefile:15796: check-am] Error 2
make[1]: Leaving directory '/build/source'
make: *** [Makefile:15798: check] Error 2
```

### Additional context

Currently running an outdated version of nixos-unstable where XZ is still at 5.4.6 due to https://github.com/NixOS/nixpkgs/issues/300055 and staging-next with the fix not having been merged yet. I tried to build nixpkgs with the XZ reverts cherry-picked, but on this machine I so far have not had any luck rebuilding nixpkgs with the stdenv changed, since it always fails on `libarchive` with this exact test failing. I have not been able to successfully build libarchive ever on this machine. What might be relevant is that I'm running a NixOS with BTRFS as the filesystem with `noatime` and `nodiratime`, as per the recommendations for BTRFS usage with snapshots.

The issue occurs when just running `nix build .#libarchive` in a `nixpkgs` repo, but also when building a NixOS configuration from that nixpkgs. This issue seems to be with extended attributes. See relevant file contents from build dir below:

`/tmp/nix-build-libarchive-3.7.2.drv-0/source/test-suite.log`:
```
========================================
   libarchive 3.7.2: ./test-suite.log
========================================

# TOTAL: 5
# PASS:  4
# SKIP:  0
# XFAIL: 0
# FAIL:  1
# XPASS: 0
# ERROR: 0

.. contents:: :depth: 2

FAIL: bsdtar_test
=================


If tests fail or crash, details will be in:
   /build/bsdtar_test.2024-03-31T17.08.20-000

Reference files will be read from: /build/source/tar/test
Running tests on: "/build/source/bsdtar"
Exercising: bsdtar 3.7.2 - libarchive 3.7.2 zlib/1.3.1 liblzma/5.4.6 bz2lib/1.0.8 libzstd/1.5.5 

  0: test_0                                                          ok
  1: test_basic                                                      ok
  2: test_copy                                                       ok
  3: test_empty_mtree                                                ok
  4: test_extract_tar_Z                                              ok
  5: test_extract_tar_bz2                                            ok
  6: test_extract_tar_grz                                            ok (S)
  7: test_extract_tar_gz                                             ok
  8: test_extract_tar_lrz                                            ok (S)
  9: test_extract_tar_lz                                             ok
 10: test_extract_tar_lz4                                            ok (S)
 11: test_extract_tar_lzma                                           ok
 12: test_extract_tar_lzo                                            ok (S)
 13: test_extract_tar_xz                                             ok
 14: test_extract_tar_zstd                                           ok
 15: test_format_newc                                                ok
 16: test_help                                                       ok
 17: test_leading_slash                                              ok
 18: test_missing_file                                               ok
 19: test_option_C_mtree                                             ok
 20: test_option_C_upper                                             ok
 21: test_option_H_upper                                             ok
 22: test_option_L_upper                                             ok
 23: test_option_O_upper                                             ok
 24: test_option_T_upper                                             ok
 25: test_option_U_upper                                             ok
 26: test_option_X_upper                                             ok
 27: test_option_a                                                   ok
 28: test_option_acls                                                ok (S)
 29: test_option_b                                                   ok
 30: test_option_b64encode                                           ok
 31: test_option_exclude                                             ok
 32: test_option_exclude_vcs                                         ok
 33: test_option_fflags                                              FAIL
 34: test_option_gid_gname                                           ok
 35: test_option_grzip                                               ok (S)
 36: test_option_ignore_zeros_mode_t                                 ok
 37: test_option_ignore_zeros_mode_x                                 ok
 38: test_option_ignore_zeros_mode_c                                 ok
 39: test_option_ignore_zeros_mode_r                                 ok
 40: test_option_ignore_zeros_mode_u                                 ok
 41: test_option_j                                                   ok
 42: test_option_k                                                   ok
 43: test_option_keep_newer_files                                    ok
 44: test_option_lrzip                                               ok (S)
 45: test_option_lz4                                                 ok (S)
 46: test_option_lzma                                                ok
 47: test_option_lzop                                                ok (S)
 48: test_option_n                                                   ok
 49: test_option_newer_than                                          ok
 50: test_option_nodump                                              ok
 51: test_option_older_than                                          ok
 52: test_option_passphrase                                          ok
 53: test_option_q                                                   ok
 54: test_option_r                                                   ok
 55: test_option_s                                                   ok
 56: test_option_safe_writes                                         ok
 57: test_option_uid_uname                                           ok
 58: test_option_uuencode                                            ok
 59: test_option_xattrs                                              ok (S)
 60: test_option_xz                                                  ok
 61: test_option_z                                                   ok
 62: test_option_zstd                                                ok
 63: test_patterns                                                   ok
 64: test_print_longpath                                             ok
 65: test_stdio                                                      ok
 66: test_strip_components                                           ok
 67: test_symlink_dir                                                ok
 68: test_version                                                    ok
 69: test_windows                                                    ok (S)

Totals:
  Tests run:               70
  Tests failed:             1
  Assertions checked:   84128
  Assertions failed:        2
  Skips reported:          11

Failing tests:
  33: test_option_fflags (2 failures)

Details for failing tests: /build/bsdtar_test.2024-03-31T17.08.20-000

FAIL bsdtar_test (exit status: 1)
```

`/tmp/nix-build-libarchive-3.7.2.drv-0/bsdtar_test.2024-03-31T17.08.20-000/test_option_fflags.log`:
```
test_option_fflags

tar/test/test_option_fflags.c:94: r != 0
      r=256 (0x100, 0400)
      0=0 (0x0, 00)
tar/test/test_option_fflags.c:108: r != 0
      r=256 (0x100, 0400)
      0=0 (0x0, 00)
```

`/tmp/nix-build-libarchive-3.7.2.drv-0/bsdtar_test.2024-03-31T17.08.20-000/test_option_fflags/fflags_nofflags.err`:
```
f: Cannot restore extended attributes on this file system.: Operation not supported
lt-bsdtar: Error exit delayed from previous errors.
```

`/tmp/nix-build-libarchive-3.7.2.drv-0/bsdtar_test.2024-03-31T17.08.20-000/test_option_fflags/nofflags_nofflags.err`:
```
f: Cannot restore extended attributes on this file system.: Operation not supported
lt-bsdtar: Error exit delayed from previous errors.
```

All other `.err` / `.out` files are empty.

### Notify maintainers

@jcumming @AndersonTorres 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.1, NixOS, 24.05 (Uakari), 24.05.20240224.8db50d6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/store/2p38ssaxm01rlrpldy7v4rwm6p6dx97b-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/300512
