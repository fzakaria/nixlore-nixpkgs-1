From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 070/100] darwin.libiconv: move back to darwin attrset and use mkAppleDerivation
Date: Thu, 10 Oct 2024 22:38:20 +0000
Message-ID: <347814.patch.ca4dd2430694@nixpkgs.nixlore.dev>
In-Reply-To: <347814@nixpkgs.nixlore.dev>
References: <347814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347814/commits/ca4dd24306946b5357036b96f2c323b4e2ffcfde
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../0001-Support-static-module-loading.patch  |  72 ----
 ...-of-bounds-write-with-encoded-charac.patch |  43 ---
 pkgs/by-name/li/libiconv-darwin/meson.build   | 347 ------------------
 pkgs/by-name/li/libiconv-darwin/meson.options |   1 -
 .../by-name/li/libiconv-darwin/nixpkgs_test.c | 116 ------
 pkgs/by-name/li/libiconv-darwin/package.nix   | 119 ------
 .../li/libiconv-darwin/static-modules.gperf   |  73 ----
 .../li/libiconv-darwin/static-setup-hook.sh   |   5 -
 .../darwin/apple-source-releases/default.nix  |   1 +
 .../libiconv/meson.build.in                   | 347 ++++++++++++++++++
 .../libiconv/meson.options                    |   1 +
 .../libiconv/nixpkgs_test.c                   | 116 ++++++
 .../libiconv/package.nix                      |  96 +++++
 .../0001-Support-static-module-loading.patch  |  72 ++++
 ...-of-bounds-write-with-encoded-charac.patch |  43 +++
 .../libiconv/static-modules.gperf             |  73 ++++
 .../libiconv/static-setup-hook.sh             |   5 +
 .../apple-source-releases/versions.json       |   4 +
 pkgs/top-level/aliases.nix                    |   1 +
 pkgs/top-level/all-packages.nix               |   2 +-
 20 files changed, 760 insertions(+), 777 deletions(-)
 delete mode 100644 pkgs/by-name/li/libiconv-darwin/0001-Support-static-module-loading.patch
 delete mode 100644 pkgs/by-name/li/libiconv-darwin/0002-Fix-ISO-2022-out-of-bounds-write-with-encoded-charac.patch
 delete mode 100644 pkgs/by-name/li/libiconv-darwin/meson.build
 delete mode 100644 pkgs/by-name/li/libiconv-darwin/meson.options
 delete mode 100644 pkgs/by-name/li/libiconv-darwin/nixpkgs_test.c
 delete mode 100644 pkgs/by-name/li/libiconv-darwin/package.nix
 delete mode 100644 pkgs/by-name/li/libiconv-darwin/static-modules.gperf
 delete mode 100644 pkgs/by-name/li/libiconv-darwin/static-setup-hook.sh
 create mode 100644 pkgs/os-specific/darwin/apple-source-releases/libiconv/meson.build.in
 create mode 100644 pkgs/os-specific/darwin/apple-source-releases/libiconv/meson.options
 create mode 100644 pkgs/os-specific/darwin/apple-source-releases/libiconv/nixpkgs_test.c
 create mode 100644 pkgs/os-specific/darwin/apple-source-releases/libiconv/package.nix
 create mode 100644 pkgs/os-specific/darwin/apple-source-releases/libiconv/patches/0001-Support-static-module-loading.patch
 create mode 100644 pkgs/os-specific/darwin/apple-source-releases/libiconv/patches/0002-Fix-ISO-2022-out-of-bounds-write-with-encoded-charac.patch
 create mode 100644 pkgs/os-specific/darwin/apple-source-releases/libiconv/static-modules.gperf
 create mode 100644 pkgs/os-specific/darwin/apple-source-releases/libiconv/static-setup-hook.sh

diff --git a/pkgs/by-name/li/libiconv-darwin/0001-Support-static-module-loading.patch b/pkgs/by-name/li/libiconv-darwin/0001-Support-static-module-loading.patch
deleted file mode 100644
index 691b483b27ef..000000000000
--- a/pkgs/by-name/li/libiconv-darwin/0001-Support-static-module-loading.patch
+++ /dev/null
@@ -1,72 +0,0 @@
-From a3e945c630180e9aa182603207238302e58fe8fe Mon Sep 17 00:00:00 2001
-From: Randy Eckenrode <randy@largeandhighquality.com>
-Date: Sat, 25 May 2024 19:03:58 -0400
-Subject: [PATCH 1/2] Support static module loading
-
----
- citrus/citrus_module.c | 21 ++++++++++++++++++---
- 1 file changed, 18 insertions(+), 3 deletions(-)
-
-diff --git a/citrus/citrus_module.c b/citrus/citrus_module.c
-index 5103d30..c22c9da 100644
---- a/citrus/citrus_module.c
-+++ b/citrus/citrus_module.c
-@@ -324,22 +324,36 @@ out:
- 	return (path[0] ? path : NULL);
- }
- 
-+#if defined(ENABLE_STATIC)
-+#include "static-modules.h"
-+#endif
-+
- void *
- _citrus_find_getops(_citrus_module_t handle, const char *modname,
-     const char *ifname)
- {
- 	char name[PATH_MAX];
- 	void *p;
--
-+#if defined(ENABLE_STATIC)
-+	const struct getops_pair* res = lookup_getops(modname, strlen(modname));
-+	p = res ? res->opsfn : NULL;
-+#else
- 	snprintf(name, sizeof(name), "_citrus_%s_%s_getops",
- 	    modname, ifname);
- 	p = dlsym((void *)handle, name);
-+#endif
- 	return (p);
- }
- 
- int
- _citrus_load_module(_citrus_module_t *rhandle, const char *encname)
- {
-+#if defined(ENABLE_STATIC)
-+	if (is_known_encoding(encname, strnlen(encname, MAX_WORD_LENGTH)) > MAX_HASH_VALUE) {
-+		return (EINVAL);
-+	}
-+	*rhandle = (_citrus_module_t)encodings;
-+#else
- 	const char *p;
- 	char path[PATH_MAX];
- 	void *handle;
-@@ -368,14 +382,15 @@ _citrus_load_module(_citrus_module_t *rhandle, const char *encname)
- 	}
- 
- 	*rhandle = (_citrus_module_t)handle;
--
-+#endif
- 	return (0);
- }
- 
- void
- _citrus_unload_module(_citrus_module_t handle)
- {
--
-+#if !defined(ENABLE_STATIC)
- 	if (handle)
- 		dlclose((void *)handle);
-+#endif
- }
--- 
-2.44.1
-
diff --git a/pkgs/by-name/li/libiconv-darwin/0002-Fix-ISO-2022-out-of-bounds-write-with-encoded-charac.patch b/pkgs/by-name/li/libiconv-darwin/0002-Fix-ISO-2022-out-of-bounds-write-with-encoded-charac.patch
deleted file mode 100644
index e6bce71abd93..000000000000
--- a/pkgs/by-name/li/libiconv-darwin/0002-Fix-ISO-2022-out-of-bounds-write-with-encoded-charac.patch
+++ /dev/null
@@ -1,43 +0,0 @@
-From 6a2c81d23558d19a68d5494f8f8618bd55c89405 Mon Sep 17 00:00:00 2001
-From: Randy Eckenrode <randy@largeandhighquality.com>
-Date: Mon, 27 May 2024 13:43:43 -0400
-Subject: [PATCH 2/2] Fix ISO-2022 out-of-bounds write with encoded characters
-
----
- libiconv_modules/ISO2022/citrus_iso2022.c | 6 +++---
- 1 file changed, 3 insertions(+), 3 deletions(-)
-
-diff --git a/libiconv_modules/ISO2022/citrus_iso2022.c b/libiconv_modules/ISO2022/citrus_iso2022.c
-index 46da1d6..c2eeaa8 100644
---- a/libiconv_modules/ISO2022/citrus_iso2022.c
-+++ b/libiconv_modules/ISO2022/citrus_iso2022.c
-@@ -1031,7 +1031,7 @@ _ISO2022_sputwchar(_ISO2022EncodingInfo * __restrict ei, wchar_t wc,
- {
- 	_ISO2022Charset cs;
- 	char *p;
--	char tmp[MB_LEN_MAX];
-+	char tmp[MB_LEN_MAX + 4];
- 	size_t len;
- 	int bit8, i = 0, target;
- 	unsigned char mask;
-@@ -1196,7 +1196,7 @@ _citrus_ISO2022_put_state_reset(_ISO2022EncodingInfo * __restrict ei,
-     size_t * __restrict nresult)
- {
- 	char *result;
--	char buf[MB_LEN_MAX];
-+	char buf[MB_LEN_MAX + 4];
- 	size_t len;
- 	int ret;
- 
-@@ -1225,7 +1225,7 @@ _citrus_ISO2022_wcrtomb_priv(_ISO2022EncodingInfo * __restrict ei,
-     _ISO2022State * __restrict psenc, size_t * __restrict nresult)
- {
- 	char *result;
--	char buf[MB_LEN_MAX];
-+	char buf[MB_LEN_MAX + 4];
- 	size_t len;
- 	int ret;
- 
--- 
-2.44.1
-
diff --git a/pkgs/by-name/li/libiconv-darwin/meson.build b/pkgs/by-name/li/libiconv-darwin/meson.build
deleted file mode 100644
index 9473cb891142..000000000000
--- a/pkgs/by-name/li/libiconv-darwin/meson.build
+++ /dev/null
@@ -1,347 +0,0 @@
-# Build settings based on the upstream Xcode project.
-# See: https://github.com/apple-oss-distributions/libiconv/blob/main/libiconv.xcodeproj/project.pbxproj
-
-# Project settings
-project('libiconv', 'c', version : '@version@')
-
-fs = import('fs')
-
-
-# Dependencies
-cc = meson.get_compiler('c')
-
-
-# Definitions
-prefix_libdir = get_option('prefix') / get_option('libdir')
-prefix_datadir = get_option('prefix') / get_option('datadir')
-
-i18nmoduledir = prefix_libdir / 'i18n'
-esdbdir = prefix_datadir / 'i18n/esdb'
-csmapperdir = prefix_datadir / 'i18n/csmapper'
-
-is_static = get_option('default_library') == 'static'
-static_suffix = is_static ? '_static' : ''
-
-# Generators
-if is_static
-    gperf_bin = find_program('gperf', required : true)
-    gperf = generator(
-        gperf_bin,
-        arguments : ['@INPUT@', '--output-file=@OUTPUT@'],
-        output : '@BASENAME@.h'
-    )
-endif
-
-
-# Libraries
-libcharset = library(
-    'charset',
-    darwin_versions : '1',
-    install : true,
-    include_directories : ['libcharset'],
-    sources : [
-        'libcharset/libcharset.c'
-    ],
-    soversion : '1'
-)
-install_headers(
-    'libcharset/libcharset.h',
-    'libcharset/localcharset.h'
-)
-
-libiconv = library(
-    'iconv' + static_suffix,
-    build_rpath : fs.parent(libcharset.full_path()),
-    c_args : [
-        f'-D_PATH_I18NMODULE="@i18nmoduledir@"',
-        f'-D_PATH_ESDB="@esdbdir@"',
-        f'-D_PATH_CSMAPPER="@csmapperdir@"',
-        is_static ? '-DENABLE_STATIC=1' : [ ]
-    ],
-    darwin_versions : '7',
-    install : not is_static,
-    include_directories : ['citrus', 'libcharset'],
-    link_args : ['-Wl,-reexport_library', fs.name(libcharset.full_path())],
-    link_depends : [libcharset],
-    override_options : {'b_asneeded' : false}, # Make sure the libcharset reexport is not stripped
-    sources : [
-        'citrus/__iconv_get_list.c',
-        'citrus/__iconv_free_list.c',
-        'citrus/__iconv.c',
-        'citrus/bsd_iconv.c',
-        'citrus/citrus_bcs_strtol.c',
-        'citrus/citrus_bcs_strtoul.c',
-        'citrus/citrus_bcs.c',
-        'citrus/citrus_csmapper.c',
-        'citrus/citrus_db.c',
-        'citrus/citrus_db_factory.c',
-        'citrus/citrus_db_hash.c',
-        'citrus/citrus_esdb.c',
-        'citrus/citrus_hash.c',
-        'citrus/citrus_iconv.c',
-        'citrus/citrus_lookup_factory.c',
-        'citrus/citrus_lookup.c',
-        'citrus/citrus_mapper.c',
-        'citrus/citrus_memstream.c',
-        'citrus/citrus_mmap.c',
-        'citrus/citrus_module.c',
-        'citrus/citrus_none.c',
-        'citrus/citrus_pivot_factory.c',
-        'citrus/citrus_prop.c',
-        'citrus/citrus_stdenc.c',
-        'citrus/iconv_canonicalize.c',
-        'citrus/iconv_close.c',
-        'citrus/iconv_compat.c',
-        'citrus/iconv_open_into.c',
-        'citrus/iconv_open.c',
-        'citrus/iconv_set_relocation_prefix.c',
-        'citrus/iconvctl.c',
-        'citrus/iconvlist.c',
-        'citrus/iconv.c',
-        is_static ? gperf.process('static-modules.gperf') : [ ]
-    ],
-    soversion : '2'
-)
-install_headers(
-    'citrus/iconv.h'
-)
-install_man(
-    'citrus/__iconv_get_list.3',
-    'citrus/iconv_canonicalize.3',
-    'citrus/iconv.3',
-    'citrus/iconvctl.3',
-    'citrus/iconvlist.3',
-)
-
-
-# Data
-## csmapper
-csmapper_modules = [
-    'APPLE',
-    'AST',
-    'BIG5',
-    'CNS',
-    'CP',
-    'EBCDIC',
-    'GB',
-    'GEORGIAN',
-    'ISO-8859',
-    'ISO646',
-    'JIS',
-    'KAZAKH',
-    'KOI',
-    'KS',
-    'MISC',
-    'TCVN'
-]
-
-foreach module : csmapper_modules
-    mps_files = run_command(
-        'find', 'i18n/csmapper' / module, '-regex', '.*\\.\\(mps\\|646\\)',
-        check : true
-    ).stdout().strip().split('\n')
-    install_data(mps_files, install_dir : csmapperdir / module)
-endforeach
-
-install_data(
-    'i18n/csmapper/charset.pivot',
-    'i18n/csmapper/charset.pivot.pvdb',
-    'i18n/csmapper/mapper.dir',
-    'i18n/csmapper/mapper.dir.db',
-    install_dir : csmapperdir
-)
-
-## esdb
-esdb_modules = [
-    'APPLE',
-    'AST',
-    'BIG5',
-    'CP',
-    'DEC',
-    'EBCDIC',
-    'EUC',
-    'GB',
-    'GEORGIAN',
-    'ISO-2022',
-    'ISO-8859',
-    'ISO646',
-    'KAZAKH',
-    'KOI',
-    'MISC',
-    'TCVN',
-    'UTF'
-]
-
-foreach module : esdb_modules
-    esdb_files = run_command(
-        'find', 'i18n/esdb' / module, '-name', '*.esdb',
-        check : true
-    ).stdout().strip().split('\n')
-    install_data(esdb_files, install_dir : esdbdir / module)
-endforeach
-
-install_data(
-    'i18n/esdb/esdb.alias',
-    'i18n/esdb/esdb.alias.db',
-    'i18n/esdb/esdb.dir',
-    'i18n/esdb/esdb.dir.db',
-    install_dir : esdbdir
-)
-
-
-# Modules
-libiconv_modules = [
-    'BIG5',
-    'DECHanyu',
-    'DECKanji',
-    'EUC',
-    'EUCTW',
-    'GBK2K',
-    'HZ',
-    'ISO2022',
-    'JOHAB',
-    'MSKanji',
-    'UES',
-    'UTF1632',
-    'UTF7',
-    'UTF8',
-    'UTF8MAC',
-    'VIQR',
-    'ZW',
-    'iconv_none',
-    'iconv_std',
-    'mapper_646',
-    'mapper_none',
-    'mapper_serial',
-    'mapper_parallel',
-    'mapper_std',
-    'mapper_zone'
-]
-
-modules = [ ]
-foreach module : libiconv_modules
-    module_source = module.to_lower()
-    module_path = 'libiconv_modules' / module
-
-    if module == 'UTF8MAC'
-        extra_headers = 'libiconv_modules/UTF8'
-    else
-        extra_headers = [ ]
-    endif
-
-    # Upstream builds this module under both names.
-    # See: https://github.com/apple-oss-distributions/libiconv/blob/81be60a93521c931a01aab9c747dd2b078bc0679/libiconv.xcodeproj/project.pbxproj#L2549-L2556
-    # See also: https://cgit.freebsd.org/src/tree/lib/libiconv_modules/mapper_parallel/Makefile?id=9241ebc796c11cf133c550f188f324bd2c12d89a
-    if module == 'mapper_parallel'
-        # Skip including mapper_parallel since it’s the same as mapper_serial, which would result in duplicate symbols.
-        if is_static
-            continue
-        endif
-
-        module_source = 'mapper_serial'
-        module_path = 'libiconv_modules/mapper_serial'
-    endif
-
-    modules += library(
-        module,
-        darwin_versions : '1',
-        install : not is_static,
-        install_dir : i18nmoduledir,
-        include_directories : [module_path, 'citrus', 'libcharset'] + extra_headers,
-        link_with : [libiconv],
-        override_options : {'b_asneeded' : false}, # Upstream always links libiconv
-        sources : [
-            module_path / f'citrus_@module_source@.c'
-        ]
-    )
-endforeach
-
-
-# Bundle the modules into libiconv.a
-if is_static
-    objects = [libiconv.extract_all_objects(recursive : true)]
-    foreach module : modules
-        objects += module.extract_all_objects(recursive : true)
-    endforeach
-
-    libiconv = static_library(
-        'iconv',
-        install : true,
-        objects : objects
-    )
-endif
-
-
-# Binaries
-executable(
-    'iconv',
-    install : true,
-    include_directories : ['citrus', 'libcharset'],
-    link_with : [
-        libiconv,
-        # Darwin’s system `iconv` relies on the reexported symbols from libiconv
-        is_static ? libcharset : [ ]
-    ],
-    sources : [
-        'iconv/iconv.c'
-    ]
-)
-install_man('iconv/iconv.1')
-
-
-# Tests
-if get_option('tests') == true
-## Only required for running the tests
-    atf = dependency('atf-c')
-    foreach suite : ['libiconv_test', 'mbopt_test', 'nixpkgs_test']
-        test_src = f'tests/libiconv/@suite@.c'
-        test_exe = executable(
-            suite,
-            dependencies : [atf],
-            include_directories : ['citrus', 'libcharset'],
-            link_with : [
-                libiconv,
-                # Make sure the libcharset reexport is working by relying on libiconv to provide its symbols.
-                is_static ? libcharset : [ ]
-            ],
-            sources : [test_src]
-        )
-
-        # Extract the tests to run from the test source code.
-        tests = run_command(
-            'sed', '-n', '-E', 's|.*ATF_TP_ADD_TC\\([^,]*, ([^)]*).*$|\\1|p', test_src,
-            check : true
-        ).stdout().strip().split('\n')
-
-        foreach test : tests
-            test(test, test_exe, args : [test], suite : suite, timeout : 300)
-        endforeach
-    endforeach
-
-# These tests depend on `os_variant_has_internal_content`, which is stubbed out.
-#     atf_sh = find_program('atf-sh')
-#     print_charset = executable(
-#         'print_charset',
-#         include_directories : ['citrus', 'libcharset'],
-#         link_with : [libiconv],
-#         sources : 'tests/libcharset/print_charset.c'
-#     )
-#
-#     test_charset = custom_target(
-#         'test_charset.sh',
-#         command : ['cp', '@INPUT@', '@OUTPUT@'],
-#         depends : print_charset,
-#         input : 'tests/libcharset/test_charset.sh',
-#         output : 'test_charset.sh'
-#     )
-#
-#     # Extract the tests to run from the test source code.
-#     tests = run_command(
-#         'sed', '-n', '-E', 's|.*atf_add_test_case (.*$)|\\1|p', 'tests/libcharset/test_charset.sh',
-#         check : true
-#     ).stdout().strip().split('\n')
-#
-#     foreach test : tests
-#         test(test, atf_sh, args : [test_charset, test], suite : 'libcharset', timeout : 300)
-#     endforeach
-endif
diff --git a/pkgs/by-name/li/libiconv-darwin/meson.options b/pkgs/by-name/li/libiconv-darwin/meson.options
deleted file mode 100644
index c75832a377a5..000000000000
--- a/pkgs/by-name/li/libiconv-darwin/meson.options
+++ /dev/null
@@ -1 +0,0 @@
-option('tests', type : 'boolean')
diff --git a/pkgs/by-name/li/libiconv-darwin/nixpkgs_test.c b/pkgs/by-name/li/libiconv-darwin/nixpkgs_test.c
deleted file mode 100644
index 90981c5820f3..000000000000
--- a/pkgs/by-name/li/libiconv-darwin/nixpkgs_test.c
+++ /dev/null
@@ -1,116 +0,0 @@
-#include <atf-c.h>
-#include <iconv.h>
-#include <stdint.h>
-
-// The following tests were failing in libarchive due to libiconv issues.
-//   218: test_read_format_cab_filename (4 failures)
-//   415: test_read_format_zip_filename_CP932_eucJP (4 failures)
-//   426: test_read_format_zip_filename_CP932_CP932 (2 failures)
-
-ATF_TC(test_cp932_eucjp);
-ATF_TC_HEAD(test_cp932_eucjp, tc)
-{
-    atf_tc_set_md_var(tc, "descr", "regression test for CP932 to EUC-JP conversion");
-}
-ATF_TC_BODY(test_cp932_eucjp, tc)
-{
-    char expected[] = "\xc9\xbd\xa4\xc0\xa4\xe8\x5c\xb4\xc1\xbb\xfa\x2e\x74\x78\x74";
-    size_t expected_length = sizeof(expected) - 1;
-
-    char input[] = "\x95\x5c\x82\xbe\x82\xe6\x5c\x8a\xbf\x8e\x9a\x2e\x74\x78\x74";
-    size_t input_length = sizeof(input) - 1;
-
-    size_t output_available = sizeof(expected) - 1 ;
-    char output[sizeof(expected)] = { 0 };
-
-    iconv_t cd = iconv_open("eucJP", "CP932");
-    ATF_REQUIRE((size_t)cd != -1);
-
-    char* input_buf = input;
-    char* output_buf = output;
-
-    size_t res = iconv(cd, &input_buf, &input_length, &output_buf, &output_available);
-    iconv_close(cd);
-
-    ATF_CHECK(res != -1);
-
-    size_t output_length = sizeof(output) - output_available - 1;
-
-    ATF_CHECK_INTEQ(expected_length, output_length);
-    ATF_CHECK_STREQ(expected, output);
-}
-
-ATF_TC(test_cp932_cp932);
-ATF_TC_HEAD(test_cp932_cp932, tc)
-{
-    atf_tc_set_md_var(tc, "descr", "regression test for CP932 to CP932 conversion");
-}
-ATF_TC_BODY(test_cp932_cp932, tc)
-{
-    char expected[] = "\x95\x5c\x82\xbe\x82\xe6\x5c\x8a\xbf\x8e\x9a\x2e\x74\x78\x74";
-    size_t expected_length = sizeof(expected) - 1;
-
-    char input[] = "\x95\x5c\x82\xbe\x82\xe6\x5c\x8a\xbf\x8e\x9a\x2e\x74\x78\x74";
-    size_t input_length = sizeof(input) - 1;
-
-    size_t output_available = sizeof(expected) - 1 ;
-    char output[sizeof(expected)] = { 0 };
-
-    iconv_t cd = iconv_open("CP932", "CP932");
-    ATF_REQUIRE((size_t)cd != -1);
-
-    char* input_buf = input;
-    char* output_buf = output;
-
-    size_t res = iconv(cd, &input_buf, &input_length, &output_buf, &output_available);
-    iconv_close(cd);
-
-    ATF_CHECK(res != -1);
-
-    size_t output_length = sizeof(output) - output_available - 1;
-
-    ATF_CHECK_INTEQ(expected_length, output_length);
-    ATF_CHECK_STREQ(expected, output);
-}
-
-ATF_TC(test_iso2022_crash);
-ATF_TC_HEAD(test_iso2022_crash, tc)
-{
-    atf_tc_set_md_var(tc, "descr", "regression test for converting to ISO-2022 with escape sequences");
-}
-ATF_TC_BODY(test_iso2022_crash, tc)
-{
-    char expected[] = "";
-    size_t expected_length = sizeof(expected) - 1;
-
-    char input[] = "\x41\x41\x41\x41\x41\xe5\x8a\x84";
-    size_t input_length = sizeof(input) - 1;
-
-    size_t output_available = sizeof(expected) - 1 ;
-    char output[sizeof(expected)] = { 0 };
-
-    iconv_t cd = iconv_open("ISO-2022-CN-EXT", "UTF-8");
-    ATF_REQUIRE((size_t)cd != -1);
-
-    char* input_buf = input;
-    char* output_buf = output;
-
-    size_t res = iconv(cd, &input_buf, &input_length, &output_buf, &output_available);
-    iconv_close(cd);
-
-    ATF_CHECK(res == -1);
-
-    size_t output_length = sizeof(output) - output_available - 1;
-
-    ATF_CHECK_INTEQ(expected_length, output_length);
-    ATF_CHECK_STREQ(expected, output);
-}
-
-ATF_TP_ADD_TCS(tp)
-{
-    ATF_TP_ADD_TC(tp, test_cp932_eucjp);
-    ATF_TP_ADD_TC(tp, test_cp932_cp932);
-    ATF_TP_ADD_TC(tp, test_iso2022_crash);
-
-    return atf_no_error();
-}
diff --git a/pkgs/by-name/li/libiconv-darwin/package.nix b/pkgs/by-name/li/libiconv-darwin/package.nix
deleted file mode 100644
index e928cd999165..000000000000
--- a/pkgs/by-name/li/libiconv-darwin/package.nix
+++ /dev/null
@@ -1,119 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  atf,
-  gperf,
-  libiconvReal,
-  meson,
-  ninja,
-  pkg-config,
-  gitUpdater,
-}:
-
-let
-  inherit (stdenv) hostPlatform;
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "libiconv";
-  version = "99";
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  # Propagate `out` only when there are dylibs to link (i.e., don’t propagate when doing a static build).
-  propagatedBuildOutputs = lib.optionalString (!hostPlatform.isStatic) "out";
-
-  src = fetchFromGitHub {
-    owner = "apple-oss-distributions";
-    repo = "libiconv";
-    rev = "libiconv-${finalAttrs.version}";
-    hash = "sha256-TGt6rsU52ztfW2rCqwnhMAExLbexI/59IoDOGY+XGu0=";
-  };
-
-  setupHooks =
-    libiconvReal.setupHooks
-    ++ lib.optionals hostPlatform.isStatic [ ./static-setup-hook.sh ];
-
-  patches = lib.optionals hostPlatform.isStatic [ ./0001-Support-static-module-loading.patch ] ++ [
-    ./0002-Fix-ISO-2022-out-of-bounds-write-with-encoded-charac.patch
-  ];
-
-  postPatch =
-    ''
-      substitute ${./meson.build} meson.build --subst-var version
-      cp ${./meson.options} meson.options
-
-      # Work around unnecessary private API usage in libcharset
-      mkdir -p libcharset/os && cat <<-header > libcharset/os/variant_private.h
-        #pragma once
-        #include <stdbool.h>
-        static inline bool os_variant_has_internal_content(const char*) { return false; }
-      header
-
-      cp ${./nixpkgs_test.c} tests/libiconv/nixpkgs_test.c
-    ''
-    + lib.optionalString hostPlatform.isStatic ''
-      cp ${./static-modules.gperf} static-modules.gperf
-    '';
-
-  strictDeps = true;
-
-  nativeBuildInputs =
-    [
-      meson
-      ninja
-    ]
-    # Dynamic builds use `dlopen` to load modules, but static builds have to link them all.
-    # `gperf` is used to generate a lookup table from module to ops functions.
-    ++ lib.optionals hostPlatform.isStatic [ gperf ];
-
-  mesonBuildType = "release";
-
-  mesonFlags = [ (lib.mesonBool "tests" finalAttrs.doInstallCheck) ];
-
-  postInstall =
-    lib.optionalString (stdenv.hostPlatform.isDarwin && !hostPlatform.isStatic) ''
-      ${stdenv.cc.targetPrefix}install_name_tool "$out/lib/libiconv.2.dylib" \
-        -change '@rpath/libcharset.1.dylib' "$out/lib/libcharset.1.dylib"
-    ''
-    # Move the static library to the `dev` output
-    + lib.optionalString hostPlatform.isStatic ''
-      moveToOutput lib "$dev"
-    '';
-
-  # Tests have to be run in `installCheckPhase` because libiconv expects to `dlopen`
-  # modules from `$out/lib/i18n`.
-  nativeInstallCheckInputs = [ pkg-config ];
-  installCheckInputs = [ atf ];
-
-  doInstallCheck = stdenv.buildPlatform.canExecute hostPlatform;
-
-  # Can’t use `mesonCheckPhase` because it runs the wrong hooks for `installCheckPhase`.
-  installCheckPhase = ''
-    runHook preInstallCheck
-    meson test --no-rebuild
-    runHook postInstallCheck
-  '';
-
-  passthru.updateScript = gitUpdater { rev-prefix = "libiconv-"; };
-
-  __structuredAttrs = true;
-
-  meta = {
-    description = "Iconv(3) implementation";
-    homepage = "https://opensource.apple.com/releases/";
-    license =
-      with lib.licenses;
-      [
-        bsd2
-        bsd3
-      ]
-      ++ lib.optional finalAttrs.doInstallCheck apsl10;
-    mainProgram = "iconv";
-    maintainers = with lib.maintainers; [ reckenrode ];
-    platforms = lib.platforms.darwin;
-  };
-})
diff --git a/pkgs/by-name/li/libiconv-darwin/static-modules.gperf b/pkgs/by-name/li/libiconv-darwin/static-modules.gperf
deleted file mode 100644
index be916fb257ec..000000000000
--- a/pkgs/by-name/li/libiconv-darwin/static-modules.gperf
+++ /dev/null
@@ -1,73 +0,0 @@
-%language=ANSI-C
-%compare-strncmp
-%pic
-%readonly-tables
-%{
-#include "citrus_namespace.h"
-#include "citrus_types.h"
-#include "citrus_module.h"
-#include "citrus_hash.h"
-
-#include "citrus_iconv.h"
-#include "citrus_mapper.h"
-#include "citrus_stdenc.h"
-
-extern _CITRUS_STDENC_GETOPS_FUNC(BIG5);
-extern _CITRUS_STDENC_GETOPS_FUNC(DECHanyu);
-extern _CITRUS_STDENC_GETOPS_FUNC(DECKanji);
-extern _CITRUS_STDENC_GETOPS_FUNC(EUC);
-extern _CITRUS_STDENC_GETOPS_FUNC(EUCTW);
-extern _CITRUS_STDENC_GETOPS_FUNC(GBK2K);
-extern _CITRUS_STDENC_GETOPS_FUNC(HZ);
-extern _CITRUS_STDENC_GETOPS_FUNC(ISO2022);
-extern _CITRUS_STDENC_GETOPS_FUNC(JOHAB);
-extern _CITRUS_STDENC_GETOPS_FUNC(MSKanji);
-extern _CITRUS_STDENC_GETOPS_FUNC(UES);
-extern _CITRUS_STDENC_GETOPS_FUNC(UTF1632);
-extern _CITRUS_STDENC_GETOPS_FUNC(UTF7);
-extern _CITRUS_STDENC_GETOPS_FUNC(UTF8);
-extern _CITRUS_STDENC_GETOPS_FUNC(UTF8MAC);
-extern _CITRUS_STDENC_GETOPS_FUNC(VIQR);
-extern _CITRUS_STDENC_GETOPS_FUNC(ZW);
-
-extern _CITRUS_ICONV_GETOPS_FUNC(iconv_none);
-extern _CITRUS_ICONV_GETOPS_FUNC(iconv_std);
-
-extern _CITRUS_MAPPER_GETOPS_FUNC(mapper_646);
-extern _CITRUS_MAPPER_GETOPS_FUNC(mapper_none);
-extern _CITRUS_MAPPER_GETOPS_FUNC(mapper_parallel);
-extern _CITRUS_MAPPER_GETOPS_FUNC(mapper_serial);
-extern _CITRUS_MAPPER_GETOPS_FUNC(mapper_std);
-extern _CITRUS_MAPPER_GETOPS_FUNC(mapper_zone);
-%}
-%define lookup-function-name lookup_getops
-%define hash-function-name is_known_encoding
-%define string-pool-name encodings
-%struct-type
-struct getops_pair { int name; void* opsfn; };
-%%
-BIG5, _citrus_BIG5_stdenc_getops
-DECHanyu, _citrus_DECHanyu_stdenc_getops
-DECKanji, _citrus_DECKanji_stdenc_getops
-EUC, _citrus_EUC_stdenc_getops
-EUCTW, _citrus_EUCTW_stdenc_getops
-GBK2K, _citrus_GBK2K_stdenc_getops
-HZ, _citrus_HZ_stdenc_getops
-ISO2022, _citrus_ISO2022_stdenc_getops
-JOHAB, _citrus_JOHAB_stdenc_getops
-MSKanji, _citrus_MSKanji_stdenc_getops
-UES, _citrus_UES_stdenc_getops
-UTF1632, _citrus_UTF1632_stdenc_getops
-UTF7, _citrus_UTF7_stdenc_getops
-UTF8, _citrus_UTF8_stdenc_getops
-UTF8MAC, _citrus_UTF8MAC_stdenc_getops
-VIQR, _citrus_VIQR_stdenc_getops
-ZW, _citrus_ZW_stdenc_getops
-iconv_none, _citrus_iconv_none_iconv_getops
-iconv_std, _citrus_iconv_std_iconv_getops
-mapper_646, _citrus_mapper_646_mapper_getops
-mapper_none, _citrus_mapper_none_mapper_getops
-mapper_serial, _citrus_mapper_serial_mapper_getops
-mapper_parallel, _citrus_mapper_parallel_mapper_getops
-mapper_std, _citrus_mapper_std_mapper_getops
-mapper_zone, _citrus_mapper_zone_mapper_getops
diff --git a/pkgs/by-name/li/libiconv-darwin/static-setup-hook.sh b/pkgs/by-name/li/libiconv-darwin/static-setup-hook.sh
deleted file mode 100644
index 2ad108b82f1d..000000000000
--- a/pkgs/by-name/li/libiconv-darwin/static-setup-hook.sh
+++ /dev/null
@@ -1,5 +0,0 @@
-# Darwin’s dynamic libiconv reexports libcharset, so reproduce that in static builds.
-if [ -z "${dontAddExtraLibs-}" ]; then
-    getHostRole
-    export NIX_LDFLAGS${role_post}+=" -lcharset"
-fi
diff --git a/pkgs/os-specific/darwin/apple-source-releases/default.nix b/pkgs/os-specific/darwin/apple-source-releases/default.nix
index 002e2b291698..4d5978abdfde 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/default.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/default.nix
@@ -336,5 +336,6 @@ developerToolsPackages_11_3_1 // macosPackages_11_0_1 // {
     # To be removed, once I figure out how to build a newer Security version.
     Security        = applePackage "Security/boot.nix" "osx-10.9.5"      "sha256-7qr0IamjCXCobIJ6V9KtvbMBkJDfRCy4C5eqpHJlQLI=" {};
 
+    libiconv = callPackage ./libiconv/package.nix { };
     libsbuf = callPackage ./libsbuf/package.nix { };
 }
diff --git a/pkgs/os-specific/darwin/apple-source-releases/libiconv/meson.build.in b/pkgs/os-specific/darwin/apple-source-releases/libiconv/meson.build.in
new file mode 100644
index 000000000000..9473cb891142
--- /dev/null
+++ b/pkgs/os-specific/darwin/apple-source-releases/libiconv/meson.build.in
@@ -0,0 +1,347 @@
+# Build settings based on the upstream Xcode project.
+# See: https://github.com/apple-oss-distributions/libiconv/blob/main/libiconv.xcodeproj/project.pbxproj
+
+# Project settings
+project('libiconv', 'c', version : '@version@')
+
+fs = import('fs')
+
+
+# Dependencies
+cc = meson.get_compiler('c')
+
+
+# Definitions
+prefix_libdir = get_option('prefix') / get_option('libdir')
+prefix_datadir = get_option('prefix') / get_option('datadir')
+
+i18nmoduledir = prefix_libdir / 'i18n'
+esdbdir = prefix_datadir / 'i18n/esdb'
+csmapperdir = prefix_datadir / 'i18n/csmapper'
+
+is_static = get_option('default_library') == 'static'
+static_suffix = is_static ? '_static' : ''
+
+# Generators
+if is_static
+    gperf_bin = find_program('gperf', required : true)
+    gperf = generator(
+        gperf_bin,
+        arguments : ['@INPUT@', '--output-file=@OUTPUT@'],
+        output : '@BASENAME@.h'
+    )
+endif
+
+
+# Libraries
+libcharset = library(
+    'charset',
+    darwin_versions : '1',
+    install : true,
+    include_directories : ['libcharset'],
+    sources : [
+        'libcharset/libcharset.c'
+    ],
+    soversion : '1'
+)
+install_headers(
+    'libcharset/libcharset.h',
+    'libcharset/localcharset.h'
+)
+
+libiconv = library(
+    'iconv' + static_suffix,
+    build_rpath : fs.parent(libcharset.full_path()),
+    c_args : [
+        f'-D_PATH_I18NMODULE="@i18nmoduledir@"',
+        f'-D_PATH_ESDB="@esdbdir@"',
+        f'-D_PATH_CSMAPPER="@csmapperdir@"',
+        is_static ? '-DENABLE_STATIC=1' : [ ]
+    ],
+    darwin_versions : '7',
+    install : not is_static,
+    include_directories : ['citrus', 'libcharset'],
+    link_args : ['-Wl,-reexport_library', fs.name(libcharset.full_path())],
+    link_depends : [libcharset],
+    override_options : {'b_asneeded' : false}, # Make sure the libcharset reexport is not stripped
+    sources : [
+        'citrus/__iconv_get_list.c',
+        'citrus/__iconv_free_list.c',
+        'citrus/__iconv.c',
+        'citrus/bsd_iconv.c',
+        'citrus/citrus_bcs_strtol.c',
+        'citrus/citrus_bcs_strtoul.c',
+        'citrus/citrus_bcs.c',
+        'citrus/citrus_csmapper.c',
+        'citrus/citrus_db.c',
+        'citrus/citrus_db_factory.c',
+        'citrus/citrus_db_hash.c',
+        'citrus/citrus_esdb.c',
+        'citrus/citrus_hash.c',
+        'citrus/citrus_iconv.c',
+        'citrus/citrus_lookup_factory.c',
+        'citrus/citrus_lookup.c',
+        'citrus/citrus_mapper.c',
+        'citrus/citrus_memstream.c',
+        'citrus/citrus_mmap.c',
+        'citrus/citrus_module.c',
+        'citrus/citrus_none.c',
+        'citrus/citrus_pivot_factory.c',
+        'citrus/citrus_prop.c',
+        'citrus/citrus_stdenc.c',
+        'citrus/iconv_canonicalize.c',
+        'citrus/iconv_close.c',
+        'citrus/iconv_compat.c',
+        'citrus/iconv_open_into.c',
+        'citrus/iconv_open.c',
+        'citrus/iconv_set_relocation_prefix.c',
+        'citrus/iconvctl.c',
+        'citrus/iconvlist.c',
+        'citrus/iconv.c',
+        is_static ? gperf.process('static-modules.gperf') : [ ]
+    ],
+    soversion : '2'
+)
+install_headers(
+    'citrus/iconv.h'
+)
+install_man(
+    'citrus/__iconv_get_list.3',
+    'citrus/iconv_canonicalize.3',
+    'citrus/iconv.3',
+    'citrus/iconvctl.3',
+    'citrus/iconvlist.3',
+)
+
+
+# Data
+## csmapper
+csmapper_modules = [
+    'APPLE',
+    'AST',
+    'BIG5',
+    'CNS',
+    'CP',
+    'EBCDIC',
+    'GB',
+    'GEORGIAN',
+    'ISO-8859',
+    'ISO646',
+    'JIS',
+    'KAZAKH',
+    'KOI',
+    'KS',
+    'MISC',
+    'TCVN'
+]
+
+foreach module : csmapper_modules
+    mps_files = run_command(
+        'find', 'i18n/csmapper' / module, '-regex', '.*\\.\\(mps\\|646\\)',
+        check : true
+    ).stdout().strip().split('\n')
+    install_data(mps_files, install_dir : csmapperdir / module)
+endforeach
+
+install_data(
+    'i18n/csmapper/charset.pivot',
+    'i18n/csmapper/charset.pivot.pvdb',
+    'i18n/csmapper/mapper.dir',
+    'i18n/csmapper/mapper.dir.db',
+    install_dir : csmapperdir
+)
+
+## esdb
+esdb_modules = [
+    'APPLE',
+    'AST',
+    'BIG5',
+    'CP',
+    'DEC',
+    'EBCDIC',
+    'EUC',
+    'GB',
+    'GEORGIAN',
+    'ISO-2022',
+    'ISO-8859',
+    'ISO646',
+    'KAZAKH',
+    'KOI',
+    'MISC',
+    'TCVN',
+    'UTF'
+]
+
+foreach module : esdb_modules
+    esdb_files = run_command(
+        'find', 'i18n/esdb' / module, '-name', '*.esdb',
+        check : true
+    ).stdout().strip().split('\n')
+    install_data(esdb_files, install_dir : esdbdir / module)
+endforeach
+
+install_data(
+    'i18n/esdb/esdb.alias',
+    'i18n/esdb/esdb.alias.db',
+    'i18n/esdb/esdb.dir',
+    'i18n/esdb/esdb.dir.db',
+    install_dir : esdbdir
+)
+
+
+# Modules
+libiconv_modules = [
+    'BIG5',
+    'DECHanyu',
+    'DECKanji',
+    'EUC',
+    'EUCTW',
+    'GBK2K',
+    'HZ',
+    'ISO2022',
+    'JOHAB',
+    'MSKanji',
+    'UES',
+    'UTF1632',
+    'UTF7',
+    'UTF8',
+    'UTF8MAC',
+    'VIQR',
+    'ZW',
+    'iconv_none',
+    'iconv_std',
+    'mapper_646',
+    'mapper_none',
+    'mapper_serial',
+    'mapper_parallel',
+    'mapper_std',
+    'mapper_zone'
+]
+
+modules = [ ]
+foreach module : libiconv_modules
+    module_source = module.to_lower()
+    module_path = 'libiconv_modules' / module
+
+    if module == 'UTF8MAC'
+        extra_headers = 'libiconv_modules/UTF8'
+    else
+        extra_headers = [ ]
+    endif
+
+    # Upstream builds this module under both names.
+    # See: https://github.com/apple-oss-distributions/libiconv/blob/81be60a93521c931a01aab9c747dd2b078bc0679/libiconv.xcodeproj/project.pbxproj#L2549-L2556
+    # See also: https://cgit.freebsd.org/src/tree/lib/libiconv_modules/mapper_parallel/Makefile?id=9241ebc796c11cf133c550f188f324bd2c12d89a
+    if module == 'mapper_parallel'
+        # Skip including mapper_parallel since it’s the same as mapper_serial, which would result in duplicate symbols.
+        if is_static
+            continue
+        endif
+
+        module_source = 'mapper_serial'
+        module_path = 'libiconv_modules/mapper_serial'
+    endif
+
+    modules += library(
+        module,
+        darwin_versions : '1',
+        install : not is_static,
+        install_dir : i18nmoduledir,
+        include_directories : [module_path, 'citrus', 'libcharset'] + extra_headers,
+        link_with : [libiconv],
+        override_options : {'b_asneeded' : false}, # Upstream always links libiconv
+        sources : [
+            module_path / f'citrus_@module_source@.c'
+        ]
+    )
+endforeach
+
+
+# Bundle the modules into libiconv.a
+if is_static
+    objects = [libiconv.extract_all_objects(recursive : true)]
+    foreach module : modules
+        objects += module.extract_all_objects(recursive : true)
+    endforeach
+
+    libiconv = static_library(
+        'iconv',
+        install : true,
+        objects : objects
+    )
+endif
+
+
+# Binaries
+executable(
+    'iconv',
+    install : true,
+    include_directories : ['citrus', 'libcharset'],
+    link_with : [
+        libiconv,
+        # Darwin’s system `iconv` relies on the reexported symbols from libiconv
+        is_static ? libcharset : [ ]
+    ],
+    sources : [
+        'iconv/iconv.c'
+    ]
+)
+install_man('iconv/iconv.1')
+
+
+# Tests
+if get_option('tests') == true
+## Only required for running the tests
+    atf = dependency('atf-c')
+    foreach suite : ['libiconv_test', 'mbopt_test', 'nixpkgs_test']
+        test_src = f'tests/libiconv/@suite@.c'
+        test_exe = executable(
+            suite,
+            dependencies : [atf],
+            include_directories : ['citrus', 'libcharset'],
+            link_with : [
+                libiconv,
+                # Make sure the libcharset reexport is working by relying on libiconv to provide its symbols.
+                is_static ? libcharset : [ ]
+            ],
+            sources : [test_src]
+        )
+
+        # Extract the tests to run from the test source code.
+        tests = run_command(
+            'sed', '-n', '-E', 's|.*ATF_TP_ADD_TC\\([^,]*, ([^)]*).*$|\\1|p', test_src,
+            check : true
+        ).stdout().strip().split('\n')
+
+        foreach test : tests
+            test(test, test_exe, args : [test], suite : suite, timeout : 300)
+        endforeach
+    endforeach
+
+# These tests depend on `os_variant_has_internal_content`, which is stubbed out.
+#     atf_sh = find_program('atf-sh')
+#     print_charset = executable(
+#         'print_charset',
+#         include_directories : ['citrus', 'libcharset'],
+#         link_with : [libiconv],
+#         sources : 'tests/libcharset/print_charset.c'
+#     )
+#
+#     test_charset = custom_target(
+#         'test_charset.sh',
+#         command : ['cp', '@INPUT@', '@OUTPUT@'],
+#         depends : print_charset,
+#         input : 'tests/libcharset/test_charset.sh',
+#         output : 'test_charset.sh'
+#     )
+#
+#     # Extract the tests to run from the test source code.
+#     tests = run_command(
+#         'sed', '-n', '-E', 's|.*atf_add_test_case (.*$)|\\1|p', 'tests/libcharset/test_charset.sh',
+#         check : true
+#     ).stdout().strip().split('\n')
+#
+#     foreach test : tests
+#         test(test, atf_sh, args : [test_charset, test], suite : 'libcharset', timeout : 300)
+#     endforeach
+endif
diff --git a/pkgs/os-specific/darwin/apple-source-releases/libiconv/meson.options b/pkgs/os-specific/darwin/apple-source-releases/libiconv/meson.options
new file mode 100644
index 000000000000..c75832a377a5
--- /dev/null
+++ b/pkgs/os-specific/darwin/apple-source-releases/libiconv/meson.options
@@ -0,0 +1 @@
+option('tests', type : 'boolean')
diff --git a/pkgs/os-specific/darwin/apple-source-releases/libiconv/nixpkgs_test.c b/pkgs/os-specific/darwin/apple-source-releases/libiconv/nixpkgs_test.c
new file mode 100644
index 000000000000..90981c5820f3
--- /dev/null
+++ b/pkgs/os-specific/darwin/apple-source-releases/libiconv/nixpkgs_test.c
@@ -0,0 +1,116 @@
+#include <atf-c.h>
+#include <iconv.h>
+#include <stdint.h>
+
+// The following tests were failing in libarchive due to libiconv issues.
+//   218: test_read_format_cab_filename (4 failures)
+//   415: test_read_format_zip_filename_CP932_eucJP (4 failures)
+//   426: test_read_format_zip_filename_CP932_CP932 (2 failures)
+
+ATF_TC(test_cp932_eucjp);
+ATF_TC_HEAD(test_cp932_eucjp, tc)
+{
+    atf_tc_set_md_var(tc, "descr", "regression test for CP932 to EUC-JP conversion");
+}
+ATF_TC_BODY(test_cp932_eucjp, tc)
+{
+    char expected[] = "\xc9\xbd\xa4\xc0\xa4\xe8\x5c\xb4\xc1\xbb\xfa\x2e\x74\x78\x74";
+    size_t expected_length = sizeof(expected) - 1;
+
+    char input[] = "\x95\x5c\x82\xbe\x82\xe6\x5c\x8a\xbf\x8e\x9a\x2e\x74\x78\x74";
+    size_t input_length = sizeof(input) - 1;
+
+    size_t output_available = sizeof(expected) - 1 ;
+    char output[sizeof(expected)] = { 0 };
+
+    iconv_t cd = iconv_open("eucJP", "CP932");
+    ATF_REQUIRE((size_t)cd != -1);
+
+    char* input_buf = input;
+    char* output_buf = output;
+
+    size_t res = iconv(cd, &input_buf, &input_length, &output_buf, &output_available);
+    iconv_close(cd);
+
+    ATF_CHECK(res != -1);
+
+    size_t output_length = sizeof(output) - output_available - 1;
+
+    ATF_CHECK_INTEQ(expected_length, output_length);
+    ATF_CHECK_STREQ(expected, output);
+}
+
+ATF_TC(test_cp932_cp932);
+ATF_TC_HEAD(test_cp932_cp932, tc)
+{
+    atf_tc_set_md_var(tc, "descr", "regression test for CP932 to CP932 conversion");
+}
+ATF_TC_BODY(test_cp932_cp932, tc)
+{
+    char expected[] = "\x95\x5c\x82\xbe\x82\xe6\x5c\x8a\xbf\x8e\x9a\x2e\x74\x78\x74";
+    size_t expected_length = sizeof(expected) - 1;
+
+    char input[] = "\x95\x5c\x82\xbe\x82\xe6\x5c\x8a\xbf\x8e\x9a\x2e\x74\x78\x74";
+    size_t input_length = sizeof(input) - 1;
+
+    size_t output_available = sizeof(expected) - 1 ;
+    char output[sizeof(expected)] = { 0 };
+
+    iconv_t cd = iconv_open("CP932", "CP932");
+    ATF_REQUIRE((size_t)cd != -1);
+
+    char* input_buf = input;
+    char* output_buf = output;
+
+    size_t res = iconv(cd, &input_buf, &input_length, &output_buf, &output_available);
+    iconv_close(cd);
+
+    ATF_CHECK(res != -1);
+
+    size_t output_length = sizeof(output) - output_available - 1;
+
+    ATF_CHECK_INTEQ(expected_length, output_length);
+    ATF_CHECK_STREQ(expected, output);
+}
+
+ATF_TC(test_iso2022_crash);
+ATF_TC_HEAD(test_iso2022_crash, tc)
+{
+    atf_tc_set_md_var(tc, "descr", "regression test for converting to ISO-2022 with escape sequences");
+}
+ATF_TC_BODY(test_iso2022_crash, tc)
+{
+    char expected[] = "";
+    size_t expected_length = sizeof(expected) - 1;
+
+    char input[] = "\x41\x41\x41\x41\x41\xe5\x8a\x84";
+    size_t input_length = sizeof(input) - 1;
+
+    size_t output_available = sizeof(expected) - 1 ;
+    char output[sizeof(expected)] = { 0 };
+
+    iconv_t cd = iconv_open("ISO-2022-CN-EXT", "UTF-8");
+    ATF_REQUIRE((size_t)cd != -1);
+
+    char* input_buf = input;
+    char* output_buf = output;
+
+    size_t res = iconv(cd, &input_buf, &input_length, &output_buf, &output_available);
+    iconv_close(cd);
+
+    ATF_CHECK(res == -1);
+
+    size_t output_length = sizeof(output) - output_available - 1;
+
+    ATF_CHECK_INTEQ(expected_length, output_length);
+    ATF_CHECK_STREQ(expected, output);
+}
+
+ATF_TP_ADD_TCS(tp)
+{
+    ATF_TP_ADD_TC(tp, test_cp932_eucjp);
+    ATF_TP_ADD_TC(tp, test_cp932_cp932);
+    ATF_TP_ADD_TC(tp, test_iso2022_crash);
+
+    return atf_no_error();
+}
diff --git a/pkgs/os-specific/darwin/apple-source-releases/libiconv/package.nix b/pkgs/os-specific/darwin/apple-source-releases/libiconv/package.nix
new file mode 100644
index 000000000000..add64547cce9
--- /dev/null
+++ b/pkgs/os-specific/darwin/apple-source-releases/libiconv/package.nix
@@ -0,0 +1,96 @@
+{
+  lib,
+  atf,
+  gperf,
+  mkAppleDerivation,
+  pkg-config,
+  stdenv,
+}:
+
+let
+  inherit (stdenv) hostPlatform;
+in
+mkAppleDerivation (finalAttrs: {
+  releaseName = "libiconv";
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  xcodeHash = "sha256-wTKaRMqKC6T/nxJIEr6IlRGgsPwObgi/spw5gk2lACg=";
+
+  patches =
+    lib.optionals hostPlatform.isStatic [
+      # Use gperf to implement module loading statically by looking up the module functions in the static binary.
+      ./patches/0001-Support-static-module-loading.patch
+    ]
+    ++ [
+      # Avoid out of bounds write with ISO-2022
+      ./patches/0002-Fix-ISO-2022-out-of-bounds-write-with-encoded-charac.patch
+    ];
+
+  # Propagate `out` only when there are dylibs to link (i.e., don’t propagate when doing a static build).
+  propagatedBuildOutputs = lib.optionalString (!hostPlatform.isStatic) "out";
+
+  postPatch =
+    ''
+      # Work around unnecessary private API usage in libcharset.
+      mkdir -p libcharset/os && cat <<-header > libcharset/os/variant_private.h
+        #pragma once
+        #include <stdbool.h>
+        static inline bool os_variant_has_internal_content(const char*) { return false; }
+      header
+
+      # Add additional test cases found while working on packaging libiconv in nixpkgs.
+      cp ${./nixpkgs_test.c} tests/libiconv/nixpkgs_test.c
+    ''
+    + lib.optionalString hostPlatform.isStatic ''
+      cp ${./static-modules.gperf} static-modules.gperf
+    '';
+
+  # Dynamic builds use `dlopen` to load modules, but static builds have to link them all.
+  # `gperf` is used to generate a lookup table from module to ops functions.
+  nativeBuildInputs = lib.optionals hostPlatform.isStatic [ gperf ];
+
+  mesonFlags = [ (lib.mesonBool "tests" finalAttrs.doInstallCheck) ];
+
+  postBuild =
+    # Add `libcharset.a` contents to `libiconv.a` to duplicate the reexport from `libiconv.dylib`.
+    lib.optionalString hostPlatform.isStatic ''
+      ${stdenv.cc.targetPrefix}ar qL libiconv.a libcharset.a
+    '';
+
+  postInstall =
+    lib.optionalString (hostPlatform.isDarwin && !hostPlatform.isStatic) ''
+      ${stdenv.cc.targetPrefix}install_name_tool "$out/lib/libiconv.2.dylib" \
+        -change '@rpath/libcharset.1.dylib' "$out/lib/libcharset.1.dylib"
+    ''
+    # Move the static library to the `dev` output
+    + lib.optionalString hostPlatform.isStatic ''
+      moveToOutput lib "$dev"
+    '';
+
+  # Tests have to be run in `installCheckPhase` because libiconv expects to `dlopen`
+  # modules from `$out/lib/i18n`.
+  nativeInstallCheckInputs = [ pkg-config ];
+  installCheckInputs = [ atf ];
+
+  doInstallCheck = stdenv.buildPlatform.canExecute hostPlatform;
+
+  # Can’t use `mesonCheckPhase` because it runs the wrong hooks for `installCheckPhase`.
+  installCheckPhase = ''
+    runHook preInstallCheck
+    meson test --no-rebuild
+    runHook postInstallCheck
+  '';
+
+  meta = {
+    description = "Iconv(3) implementation";
+    license = [
+      lib.licenses.bsd2
+      lib.licenses.bsd3
+    ] ++ lib.optional finalAttrs.doInstallCheck lib.licenses.apple-psl10;
+    mainProgram = "iconv";
+  };
+})
diff --git a/pkgs/os-specific/darwin/apple-source-releases/libiconv/patches/0001-Support-static-module-loading.patch b/pkgs/os-specific/darwin/apple-source-releases/libiconv/patches/0001-Support-static-module-loading.patch
new file mode 100644
index 000000000000..691b483b27ef
--- /dev/null
+++ b/pkgs/os-specific/darwin/apple-source-releases/libiconv/patches/0001-Support-static-module-loading.patch
@@ -0,0 +1,72 @@
+From a3e945c630180e9aa182603207238302e58fe8fe Mon Sep 17 00:00:00 2001
+From: Randy Eckenrode <randy@largeandhighquality.com>
+Date: Sat, 25 May 2024 19:03:58 -0400
+Subject: [PATCH 1/2] Support static module loading
+
+---
+ citrus/citrus_module.c | 21 ++++++++++++++++++---
+ 1 file changed, 18 insertions(+), 3 deletions(-)
+
+diff --git a/citrus/citrus_module.c b/citrus/citrus_module.c
+index 5103d30..c22c9da 100644
+--- a/citrus/citrus_module.c
++++ b/citrus/citrus_module.c
+@@ -324,22 +324,36 @@ out:
+ 	return (path[0] ? path : NULL);
+ }
+ 
++#if defined(ENABLE_STATIC)
++#include "static-modules.h"
++#endif
++
+ void *
+ _citrus_find_getops(_citrus_module_t handle, const char *modname,
+     const char *ifname)
+ {
+ 	char name[PATH_MAX];
+ 	void *p;
+-
++#if defined(ENABLE_STATIC)
++	const struct getops_pair* res = lookup_getops(modname, strlen(modname));
++	p = res ? res->opsfn : NULL;
++#else
+ 	snprintf(name, sizeof(name), "_citrus_%s_%s_getops",
+ 	    modname, ifname);
+ 	p = dlsym((void *)handle, name);
++#endif
+ 	return (p);
+ }
+ 
+ int
+ _citrus_load_module(_citrus_module_t *rhandle, const char *encname)
+ {
++#if defined(ENABLE_STATIC)
++	if (is_known_encoding(encname, strnlen(encname, MAX_WORD_LENGTH)) > MAX_HASH_VALUE) {
++		return (EINVAL);
++	}
++	*rhandle = (_citrus_module_t)encodings;
++#else
+ 	const char *p;
+ 	char path[PATH_MAX];
+ 	void *handle;
+@@ -368,14 +382,15 @@ _citrus_load_module(_citrus_module_t *rhandle, const char *encname)
+ 	}
+ 
+ 	*rhandle = (_citrus_module_t)handle;
+-
++#endif
+ 	return (0);
+ }
+ 
+ void
+ _citrus_unload_module(_citrus_module_t handle)
+ {
+-
++#if !defined(ENABLE_STATIC)
+ 	if (handle)
+ 		dlclose((void *)handle);
++#endif
+ }
+-- 
+2.44.1
+
diff --git a/pkgs/os-specific/darwin/apple-source-releases/libiconv/patches/0002-Fix-ISO-2022-out-of-bounds-write-with-encoded-charac.patch b/pkgs/os-specific/darwin/apple-source-releases/libiconv/patches/0002-Fix-ISO-2022-out-of-bounds-write-with-encoded-charac.patch
new file mode 100644
index 000000000000..e6bce71abd93
--- /dev/null
+++ b/pkgs/os-specific/darwin/apple-source-releases/libiconv/patches/0002-Fix-ISO-2022-out-of-bounds-write-with-encoded-charac.patch
@@ -0,0 +1,43 @@
+From 6a2c81d23558d19a68d5494f8f8618bd55c89405 Mon Sep 17 00:00:00 2001
+From: Randy Eckenrode <randy@largeandhighquality.com>
+Date: Mon, 27 May 2024 13:43:43 -0400
+Subject: [PATCH 2/2] Fix ISO-2022 out-of-bounds write with encoded characters
+
+---
+ libiconv_modules/ISO2022/citrus_iso2022.c | 6 +++---
+ 1 file changed, 3 insertions(+), 3 deletions(-)
+
+diff --git a/libiconv_modules/ISO2022/citrus_iso2022.c b/libiconv_modules/ISO2022/citrus_iso2022.c
+index 46da1d6..c2eeaa8 100644
+--- a/libiconv_modules/ISO2022/citrus_iso2022.c
++++ b/libiconv_modules/ISO2022/citrus_iso2022.c
+@@ -1031,7 +1031,7 @@ _ISO2022_sputwchar(_ISO2022EncodingInfo * __restrict ei, wchar_t wc,
+ {
+ 	_ISO2022Charset cs;
+ 	char *p;
+-	char tmp[MB_LEN_MAX];
++	char tmp[MB_LEN_MAX + 4];
+ 	size_t len;
+ 	int bit8, i = 0, target;
+ 	unsigned char mask;
+@@ -1196,7 +1196,7 @@ _citrus_ISO2022_put_state_reset(_ISO2022EncodingInfo * __restrict ei,
+     size_t * __restrict nresult)
+ {
+ 	char *result;
+-	char buf[MB_LEN_MAX];
++	char buf[MB_LEN_MAX + 4];
+ 	size_t len;
+ 	int ret;
+ 
+@@ -1225,7 +1225,7 @@ _citrus_ISO2022_wcrtomb_priv(_ISO2022EncodingInfo * __restrict ei,
+     _ISO2022State * __restrict psenc, size_t * __restrict nresult)
+ {
+ 	char *result;
+-	char buf[MB_LEN_MAX];
++	char buf[MB_LEN_MAX + 4];
+ 	size_t len;
+ 	int ret;
+ 
+-- 
+2.44.1
+
diff --git a/pkgs/os-specific/darwin/apple-source-releases/libiconv/static-modules.gperf b/pkgs/os-specific/darwin/apple-source-releases/libiconv/static-modules.gperf
new file mode 100644
index 000000000000..be916fb257ec
--- /dev/null
+++ b/pkgs/os-specific/darwin/apple-source-releases/libiconv/static-modules.gperf
@@ -0,0 +1,73 @@
+%language=ANSI-C
+%compare-strncmp
+%pic
+%readonly-tables
+%{
+#include "citrus_namespace.h"
+#include "citrus_types.h"
+#include "citrus_module.h"
+#include "citrus_hash.h"
+
+#include "citrus_iconv.h"
+#include "citrus_mapper.h"
+#include "citrus_stdenc.h"
+
+extern _CITRUS_STDENC_GETOPS_FUNC(BIG5);
+extern _CITRUS_STDENC_GETOPS_FUNC(DECHanyu);
+extern _CITRUS_STDENC_GETOPS_FUNC(DECKanji);
+extern _CITRUS_STDENC_GETOPS_FUNC(EUC);
+extern _CITRUS_STDENC_GETOPS_FUNC(EUCTW);
+extern _CITRUS_STDENC_GETOPS_FUNC(GBK2K);
+extern _CITRUS_STDENC_GETOPS_FUNC(HZ);
+extern _CITRUS_STDENC_GETOPS_FUNC(ISO2022);
+extern _CITRUS_STDENC_GETOPS_FUNC(JOHAB);
+extern _CITRUS_STDENC_GETOPS_FUNC(MSKanji);
+extern _CITRUS_STDENC_GETOPS_FUNC(UES);
+extern _CITRUS_STDENC_GETOPS_FUNC(UTF1632);
+extern _CITRUS_STDENC_GETOPS_FUNC(UTF7);
+extern _CITRUS_STDENC_GETOPS_FUNC(UTF8);
+extern _CITRUS_STDENC_GETOPS_FUNC(UTF8MAC);
+extern _CITRUS_STDENC_GETOPS_FUNC(VIQR);
+extern _CITRUS_STDENC_GETOPS_FUNC(ZW);
+
+extern _CITRUS_ICONV_GETOPS_FUNC(iconv_none);
+extern _CITRUS_ICONV_GETOPS_FUNC(iconv_std);
+
+extern _CITRUS_MAPPER_GETOPS_FUNC(mapper_646);
+extern _CITRUS_MAPPER_GETOPS_FUNC(mapper_none);
+extern _CITRUS_MAPPER_GETOPS_FUNC(mapper_parallel);
+extern _CITRUS_MAPPER_GETOPS_FUNC(mapper_serial);
+extern _CITRUS_MAPPER_GETOPS_FUNC(mapper_std);
+extern _CITRUS_MAPPER_GETOPS_FUNC(mapper_zone);
+%}
+%define lookup-function-name lookup_getops
+%define hash-function-name is_known_encoding
+%define string-pool-name encodings
+%struct-type
+struct getops_pair { int name; void* opsfn; };
+%%
+BIG5, _citrus_BIG5_stdenc_getops
+DECHanyu, _citrus_DECHanyu_stdenc_getops
+DECKanji, _citrus_DECKanji_stdenc_getops
+EUC, _citrus_EUC_stdenc_getops
+EUCTW, _citrus_EUCTW_stdenc_getops
+GBK2K, _citrus_GBK2K_stdenc_getops
+HZ, _citrus_HZ_stdenc_getops
+ISO2022, _citrus_ISO2022_stdenc_getops
+JOHAB, _citrus_JOHAB_stdenc_getops
+MSKanji, _citrus_MSKanji_stdenc_getops
+UES, _citrus_UES_stdenc_getops
+UTF1632, _citrus_UTF1632_stdenc_getops
+UTF7, _citrus_UTF7_stdenc_getops
+UTF8, _citrus_UTF8_stdenc_getops
+UTF8MAC, _citrus_UTF8MAC_stdenc_getops
+VIQR, _citrus_VIQR_stdenc_getops
+ZW, _citrus_ZW_stdenc_getops
+iconv_none, _citrus_iconv_none_iconv_getops
+iconv_std, _citrus_iconv_std_iconv_getops
+mapper_646, _citrus_mapper_646_mapper_getops
+mapper_none, _citrus_mapper_none_mapper_getops
+mapper_serial, _citrus_mapper_serial_mapper_getops
+mapper_parallel, _citrus_mapper_parallel_mapper_getops
+mapper_std, _citrus_mapper_std_mapper_getops
+mapper_zone, _citrus_mapper_zone_mapper_getops
diff --git a/pkgs/os-specific/darwin/apple-source-releases/libiconv/static-setup-hook.sh b/pkgs/os-specific/darwin/apple-source-releases/libiconv/static-setup-hook.sh
new file mode 100644
index 000000000000..2ad108b82f1d
--- /dev/null
+++ b/pkgs/os-specific/darwin/apple-source-releases/libiconv/static-setup-hook.sh
@@ -0,0 +1,5 @@
+# Darwin’s dynamic libiconv reexports libcharset, so reproduce that in static builds.
+if [ -z "${dontAddExtraLibs-}" ]; then
+    getHostRole
+    export NIX_LDFLAGS${role_post}+=" -lcharset"
+fi
diff --git a/pkgs/os-specific/darwin/apple-source-releases/versions.json b/pkgs/os-specific/darwin/apple-source-releases/versions.json
index 3768e24dcbc7..2e8d6d49694d 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/versions.json
+++ b/pkgs/os-specific/darwin/apple-source-releases/versions.json
@@ -38,5 +38,9 @@
   "file_cmds": {
     "hash": "sha256-JYy6HwmultKeZtLfaysbsyLoWg+OaTh7eJu54JkJC0Q=",
     "version": "264.1.1"
+  },
+  "libiconv": {
+    "hash": "sha256-TGt6rsU52ztfW2rCqwnhMAExLbexI/59IoDOGY+XGu0=",
+    "version": "99"
   }
 }
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 11027789c5be..a2cd087a5729 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -836,6 +836,7 @@ mapAliases {
   libgnome-keyring3 = libgnome-keyring; # Added 2024-06-22
   libgpgerror = libgpg-error; # Added 2021-09-04
   libheimdal = heimdal; # Added 2022-11-18
+  libiconv-darwin = darwin.libiconv;
   libintlOrEmpty = throw "'libintlOrEmpty' has been replaced by gettext"; # Converted to throw 2023-09-10
   libixp_hg = libixp;
   libjpeg_drop = libjpeg_original; # Added 2020-06-05
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 17fa21ed1130..f37c8959b2c5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21241,7 +21241,7 @@ with pkgs;
         then libcCross
         else stdenv.cc.libc)
     else if stdenv.hostPlatform.isDarwin
-      then libiconv-darwin
+      then darwin.libiconv
     else libiconvReal;
 
   libcIconv = libc: let
