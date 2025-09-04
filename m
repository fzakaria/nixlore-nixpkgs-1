From: "semi710" <semi710@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libarchive
Date: Thu, 04 Sep 2025 04:34:25 +0000
Message-ID: <300512.c3251800797@nixpkgs.nixlore.dev>
In-Reply-To: <300512@nixpkgs.nixlore.dev>
References: <300512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300512#issuecomment-3251800797
X-GitHub-Login: semi710
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting similar failure on `arm darwin`: `nixos-unstable` d0fc30899600b9b3466ddb260fd83deb486c32f1 on which I am seeing this right now.
```sh
󰘧 nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.6.0, macOS 15.6.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/c39q7pww80997lz0fyqxpvsr29q6f7ld-source`
```
```logs
 nix log /nix/store/sijplz3garwk7jb3hdw75xxjwcnnisic-libarchive-3.8.1.drv
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/pqcg6dnas4c4x3bgxx0iykyy7aw1i92q-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/db3awkwz1flnsbnnkkgd9c3was60rhga-489d0b8e2f1fafd3b7ebf98f389ca67462c34651.patch?full_index=1
patching file libarchive/archive_write_disk_posix.c
applying patch /nix/store/c4ghhrl2ad1znacqmll3zvh8xc17415g-fix-darwin-tmpdir-handling.patch
patching file libarchive/archive_read_disk_entry_from_file.c
Running phase: autoreconfPhase
@nix { "action": "setPhase", "phase": "autoreconfPhase" }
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
autoreconf: running: /nix/store/0yn78br8c3jvszjh6j3mfs620k9h5fjf-autoconf-2.72/bin/autoconf --force
autoreconf: running: /nix/store/0yn78br8c3jvszjh6j3mfs620k9h5fjf-autoconf-2.72/bin/autoheader --force
autoreconf: running: automake --add-missing --copy --force-missing
configure.ac:117: installing 'build/autoconf/compile'
configure.ac:92: installing 'build/autoconf/config.guess'
configure.ac:92: installing 'build/autoconf/config.sub'
configure.ac:30: installing 'build/autoconf/install-sh'
configure.ac:30: installing 'build/autoconf/missing'
Makefile.am: installing 'build/autoconf/depcomp'
parallel-tests: installing 'build/autoconf/test-driver'
autoreconf: Leaving directory '.'
autoreconfPhase completed in 38 seconds
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Updating Autotools / GNU config script to a newer upstream version: ./build/autoconf/config.sub
Updating Autotools / GNU config script to a newer upstream version: ./build/autoconf/config.guess
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
fixing libtool script ./build/autoconf/ltmain.sh
./configure
patching script interpreter paths in ./configure
./configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/ci7c85cl7x7lqlv0irwa91qddr1bwbwl-bash-5.3p3/bin/sh"
configure flags: --disable-static --disable-dependency-tracking --prefix=/nix/store/zc822vla4x68szrfpvr9w9ckzvn238f8-libarchive-3.8.1 --bindir=/nix/store/zc822vla4x68szr>
checking for a BSD-compatible install... /nix/store/8k39f3i625qsl1923z6k9zxx7zykjypm-coreutils-9.7/bin/install -c
checking whether sleep supports fractional seconds... yes
checking filesystem timestamp resolution... 0.01
checking whether build environment is sane... yes
checking for a race-free mkdir -p... /nix/store/8k39f3i625qsl1923z6k9zxx7zykjypm-coreutils-9.7/bin/mkdir -p
checking for gawk... gawk
checking whether make sets $(MAKE)... yes
checking whether make supports nested variables... yes
checking xargs -n works... yes
checking whether UID '351' is supported by ustar format... yes
checking whether GID '350' is supported by ustar format... yes
checking how to create a ustar tar archive... gnutar
checking whether to enable maintainer-specific portions of Makefiles... yes
...skipping...
600: test_write_format_iso9660_boot                                  ok
601: test_write_format_iso9660_empty                                 ok
602: test_write_format_iso9660_filename                              ok
603: test_write_format_iso9660_zisofs                                ok
604: test_write_format_mtree                                         ok
605: test_write_format_mtree_no_leading_dotslash                     ok
606: test_write_format_mtree_absolute_path                           ok
607: test_write_format_mtree_classic                                 ok
608: test_write_format_mtree_classic_indent                          ok
609: test_write_format_mtree_fflags                                  ok
610: test_write_format_mtree_no_separator                            ok
611: test_write_format_mtree_digests_no_digests_set_no_data          ok
612: test_write_format_mtree_digests_no_digests_set_empty_data       ok
613: test_write_format_mtree_digests_no_digests_set_non_empty_data   ok
614: test_write_format_mtree_digests_md5_digest_set_no_data          ok
615: test_write_format_mtree_digests_md5_digest_set_empty_data       ok
616: test_write_format_mtree_digests_md5_digest_set_non_empty_data   ok
617: test_write_format_mtree_digests_rmd160_digest_set_no_data       skipped
618: test_write_format_mtree_digests_rmd160_digest_set_empty_data    skipped
619: test_write_format_mtree_digests_rmd160_digest_set_non_empty_dataskipped
620: test_write_format_mtree_digests_sha1_digest_set_no_data         ok
621: test_write_format_mtree_digests_sha1_digest_set_empty_data      ok
622: test_write_format_mtree_digests_sha1_digest_set_non_empty_data  ok
623: test_write_format_mtree_digests_sha256_digest_set_no_data       ok
624: test_write_format_mtree_digests_sha256_digest_set_empty_data    ok
625: test_write_format_mtree_digests_sha256_digest_set_non_empty_dataok
626: test_write_format_mtree_digests_sha384_digest_set_no_data       ok
627: test_write_format_mtree_digests_sha384_digest_set_empty_data    ok
628: test_write_format_mtree_digests_sha384_digest_set_non_empty_dataok
629: test_write_format_mtree_digests_sha512_digest_set_no_data       ok
630: test_write_format_mtree_digests_sha512_digest_set_empty_data    ok
631: test_write_format_mtree_digests_sha512_digest_set_non_empty_dataok
632: test_write_format_mtree_quoted_filename                         ok
633: test_write_format_pax                                           ok
634: test_write_format_raw                                           ok
635: test_write_format_raw_b64                                       ok
636: test_write_format_shar_empty                                    ok
637: test_write_format_tar                                           ok
638: test_write_format_tar_empty                                     ok
639: test_write_format_tar_sparse                                    ok
640: test_write_format_tar_ustar                                     ok
641: test_write_format_tar_v7tar                                     ok
642: test_write_format_warc                                          ok
643: test_write_format_warc_empty                                    ok
644: test_write_format_xar                                           ok
645: test_write_format_xar_empty                                     ok
646: test_write_format_zip                                           ok
647: test_write_format_zip64                                         ok
648: test_write_format_zip_traditional_pkware_encryption             ok
649: test_write_format_zip_winzip_aes128_encryption                  ok
650: test_write_format_zip_winzip_aes256_encryption                  ok
651: test_write_format_zip64_stream                                  ok
652: test_write_format_zip_compression_bzip2                         ok
653: test_write_format_zip_compression_lzmaxz                        ok
654: test_write_format_zip_compression_store                         ok
655: test_write_format_zip_compression_zstd                          ok
656: test_write_format_zip_empty                                     ok
657: test_write_format_zip_empty_zip64                               ok
658: test_write_format_zip_size_unset                                ok
659: test_write_format_zip_file                                      ok
660: test_write_format_zip_file_zip64                                ok
661: test_write_format_zip_large                                     ok
662: test_write_format_zip_stream                                    ok
663: test_write_format_zip_windows_path                              ok
664: test_write_format_zip_zip64_oversize                            ok
665: test_write_open_memory                                          ok
666: test_write_read_format_zip                                      ok
667: test_write_read_format_zip_improved_streaming                   ok
668: test_write_read_format_zip64                                    ok
669: test_write_read_format_zip64_improved_streaming                 ok
670: test_xattr_platform                                             ok
671: test_zip_filename_encoding_UTF8                                 ok
672: test_zip_filename_encoding_KOI8R                                ok
673: test_zip_filename_encoding_ru_RU_CP1251                         ok
674: test_zip_filename_encoding_Russian_Russia                       skipped
675: test_zip_filename_encoding_EUCJP                                ok
676: test_zip_filename_encoding_CP932                                ok
677: test_zip_filename_encoding_UTF16_win                            skipped

Totals:
  Tests run:              678
  Tests failed:             2
  Assertions checked:30868558
  Assertions failed:        4
  Skips reported:          60

Failing tests:
  537: test_write_disk_appledouble (2 failures)
  543: test_write_disk_mac_metadata (2 failures)

Details for failing tests: /private/tmp/nix-build-libarchive-3.8.1.drv-0/libarchive_test.2025-09-03T20.47.57-000

FAIL libarchive_test (exit status: 1)

============================================================================
Testsuite summary for libarchive 3.8.1
============================================================================
# TOTAL: 5
# PASS:  4
# SKIP:  0
# XFAIL: 0
# FAIL:  1
# XPASS: 0
# ERROR: 0
============================================================================
See ./test-suite.log for debugging.
Some test(s) failed.  Please report this to libarchive-discuss@googlegroups.com,
together with the test-suite.log file (gzipped) and your system
information.  Thanks.
============================================================================
make[3]: *** [Makefile:16177: test-suite.log] Error 1
make[3]: Leaving directory '/private/tmp/nix-build-libarchive-3.8.1.drv-0/source'
make[2]: *** [Makefile:16312: check-TESTS] Error 2
make[2]: Leaving directory '/private/tmp/nix-build-libarchive-3.8.1.drv-0/source'
make[1]: *** [Makefile:16559: check-am] Error 2
make[1]: Leaving directory '/private/tmp/nix-build-libarchive-3.8.1.drv-0/source'
make: *** [Makefile:16561: check] Error 2
```
