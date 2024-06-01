From: "dbaynard" <dbaynard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresql: split -lib and -dev outputs cleanly
Date: Sat, 01 Jun 2024 00:51:10 +0000
Message-ID: <294504.c2143182203@nixpkgs.nixlore.dev>
In-Reply-To: <294504@nixpkgs.nixlore.dev>
References: <294504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294504#issuecomment-2143182203
X-GitHub-Login: dbaynard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin build logs — see [Logs from darwin postgres builds](https://gist.github.com/dbaynard/4bda3f829b4306169071d8b58a666804) for the full logs.

`postgresql` (truncated)
```console
nix build -L 'github:wolfgangwalther/nixpkgs/f01c0787b61f9d3852ac4386bf014107c585f2c4#postgresql' --keep-going

postgresql> Undefined symbols for architecture arm64:
postgresql>   "_check_encoding_conversion_args", referenced from:
postgresql>       _latin1_to_mic in lto.o
postgresql>       _mic_to_latin1 in lto.o
postgresql>       _latin3_to_mic in lto.o
postgresql>       _mic_to_latin3 in lto.o
postgresql>       _latin4_to_mic in lto.o
postgresql>       _mic_to_latin4 in lto.o
postgresql>   "_latin2mic", referenced from:
postgresql>       _latin1_to_mic in lto.o
postgresql>       _latin3_to_mic in lto.o
postgresql>       _latin4_to_mic in lto.o
postgresql>   "_mic2latin", referenced from:
postgresql>       _mic_to_latin1 in lto.o
postgresql>       _mic_to_latin3 in lto.o
postgresql>       _mic_to_latin4 in lto.o
postgresql> ld: symbol(s) not found for architecture arm64
postgresql> Undefined symbols for architecture arm64:
postgresql>   "_check_encoding_conversion_args", referenced from:
postgresql>       _euc_cn_to_mic in lto.o
postgresql>       _mic_to_euc_cn in lto.o
postgresql>   "_report_invalid_encoding", referenced from:
postgresql>       _euc_cn_to_mic in lto.o
postgresql>       _mic_to_euc_cn in lto.o
postgresql>   "_report_untranslatable_char", referenced from:
postgresql>       _mic_to_euc_cn in lto.o
postgresql> ld: symbol(s) not found for architecture arm64
postgresql> Undefined symbols for architecture arm64:
postgresql>   "_check_encoding_conversion_args", referenced from:
postgresql>       _latin2_to_mic in lto.o
postgresql>       _mic_to_latin2 in lto.o
postgresql>       _win1250_to_mic in lto.o
postgresql>       _mic_to_win1250 in lto.o
postgresql>       _latin2_to_win1250 in lto.o
postgresql>       _win1250_to_latin2 in lto.o
postgresql>   "_latin2mic", referenced from:
postgresql>       _latin2_to_mic in lto.o
postgresql>   "_latin2mic_with_table", referenced from:
postgresql>       _win1250_to_mic in lto.o
postgresql>   "_local2local", referenced from:
postgresql>       _latin2_to_win1250 in lto.o
postgresql>       _win1250_to_latin2 in lto.o
postgresql>   "_mic2latin", referenced from:
postgresql>       _mic_to_latin2 in lto.o
postgresql>   "_mic2latin_with_table", referenced from:
postgresql>       _mic_to_win1250 in lto.o
postgresql> ld: symbol(s) not found for architecture arm64
postgresql> clang-16: error: linker command failed with exit code 1 (use -v to see invocation)
postgresql> clang-16: error: linker command failed with exit code 1 (use -v to see invocation)
postgresql> Undefined symbols for architecture arm64:
postgresql>   "_check_encoding_conversion_args", referenced from:
postgresql>       _euc_kr_to_mic in lto.o
postgresql>       _mic_to_euc_kr in lto.o
postgresql>   "_pg_encoding_verifymbchar", referenced from:
postgresql>       _euc_kr_to_mic in lto.o
postgresql>       _mic_to_euc_kr in lto.o
postgresql>   "_report_invalid_encoding", referenced from:
postgresql>       _euc_kr_to_mic in lto.o
postgresql>       _mic_to_euc_kr in lto.o
postgresql>   "_report_untranslatable_char", referenced from:
postgresql>       _mic_to_euc_kr in lto.o
postgresql> ld: symbol(s) not found for architecture arm64
postgresql> make[3]: *** [../../../../../../src/Makefile.shlib:293: latin_and_mic.so] Error 1
postgresql> make[3]: Leaving directory '/private/tmp/nix-build-postgresql-15.7.drv-1/postgresql-15.7/src/backend/utils/mb/conversion_procs/latin_and_mic'
postgresql> make[2]: *** [Makefile:25: all-latin_and_mic-recurse] Error 2
postgresql> make[2]: *** Waiting for unfinished jobs....
postgresql> clang-16: error: linker command failed with exit code 1 (use -v to see invocation)
postgresql> clang-16: error: linker command failed with exit code 1 (use -v to see invocation)
postgresql> make[3]: *** [../../../../../../src/Makefile.shlib:293: euc_cn_and_mic.so] Error 1
postgresql> make[3]: Leaving directory '/private/tmp/nix-build-postgresql-15.7.drv-1/postgresql-15.7/src/backend/utils/mb/conversion_procs/euc_cn_and_mic'
postgresql> make[2]: *** [Makefile:25: all-euc_cn_and_mic-recurse] Error 2
postgresql> make[3]: *** [../../../../../../src/Makefile.shlib:293: euc_kr_and_mic.so] Error 1
postgresql> make[3]: Leaving directory '/private/tmp/nix-build-postgresql-15.7.drv-1/postgresql-15.7/src/backend/utils/mb/conversion_procs/euc_kr_and_mic'
postgresql> make[2]: *** [Makefile:25: all-euc_kr_and_mic-recurse] Error 2
postgresql> make[3]: *** [../../../../../../src/Makefile.shlib:293: latin2_and_win1250.so] Error 1
postgresql> make[3]: Leaving directory '/private/tmp/nix-build-postgresql-15.7.drv-1/postgresql-15.7/src/backend/utils/mb/conversion_procs/latin2_and_win1250'
postgresql> make[2]: *** [Makefile:25: all-latin2_and_win1250-recurse] Error 2
postgresql> Undefined symbols for architecture arm64:
postgresql>   "_check_encoding_conversion_args", referenced from:
postgresql>       _koi8r_to_mic in lto.o
postgresql>       _mic_to_koi8r in lto.o
postgresql>       _iso_to_mic in lto.o
postgresql>       _mic_to_iso in lto.o
postgresql>       _win1251_to_mic in lto.o
postgresql>       _mic_to_win1251 in lto.o
postgresql>       _win866_to_mic in lto.o
postgresql>       ...
postgresql>   "_latin2mic", referenced from:
postgresql>       _koi8r_to_mic in lto.o
postgresql>   "_latin2mic_with_table", referenced from:
postgresql>       _iso_to_mic in lto.o
postgresql>       _win1251_to_mic in lto.o
postgresql>       _win866_to_mic in lto.o
postgresql>   "_local2local", referenced from:
postgresql>       _koi8r_to_win1251 in lto.o
postgresql>       _win1251_to_koi8r in lto.o
postgresql>       _koi8r_to_win866 in lto.o
postgresql>       _win866_to_koi8r in lto.o
postgresql>       _win866_to_win1251 in lto.o
postgresql>       _win1251_to_win866 in lto.o
postgresql>       _iso_to_koi8r in lto.o
postgresql>       ...
postgresql>   "_mic2latin", referenced from:
postgresql>       _mic_to_koi8r in lto.o
postgresql>   "_mic2latin_with_table", referenced from:
postgresql>       _mic_to_iso in lto.o
postgresql>       _mic_to_win1251 in lto.o
postgresql>       _mic_to_win866 in lto.o
postgresql> ld: symbol(s) not found for architecture arm64
postgresql> clang-16: error: linker command failed with exit code 1 (use -v to see invocation)
postgresql> make[3]: *** [../../../../../../src/Makefile.shlib:293: cyrillic_and_mic.so] Error 1
postgresql> make[3]: Leaving directory '/private/tmp/nix-build-postgresql-15.7.drv-1/postgresql-15.7/src/backend/utils/mb/conversion_procs/cyrillic_and_mic'
postgresql> make[2]: *** [Makefile:25: all-cyrillic_and_mic-recurse] Error 2
postgresql> Undefined symbols for architecture arm64:
postgresql>   "_LocalToUtf", referenced from:
postgresql>       _big5_to_utf8 in lto.o
postgresql>   "_UtfToLocal", referenced from:
postgresql>       _utf8_to_big5 in lto.o
postgresql>   "_check_encoding_conversion_args", referenced from:
postgresql>       _big5_to_utf8 in lto.o
postgresql>       _utf8_to_big5 in lto.o
postgresql> ld: symbol(s) not found for architecture arm64
postgresql> clang-16: error: linker command failed with exit code 1 (use -v to see invocation)
postgresql> make[3]: *** [../../../../../../src/Makefile.shlib:293: utf8_and_big5.so] Error 1
postgresql> make[3]: Leaving directory '/private/tmp/nix-build-postgresql-15.7.drv-1/postgresql-15.7/src/backend/utils/mb/conversion_procs/utf8_and_big5'
postgresql> make[2]: *** [Makefile:25: all-utf8_and_big5-recurse] Error 2
postgresql> Undefined symbols for architecture arm64:
postgresql>   "_check_encoding_conversion_args", referenced from:
postgresql>       _euc_jp_to_sjis in lto.o
postgresql>       _sjis_to_euc_jp in lto.o
postgresql>       _euc_jp_to_mic in lto.o
postgresql>       _mic_to_euc_jp in lto.o
postgresql>       _sjis_to_mic in lto.o
postgresql>       _mic_to_sjis in lto.o
postgresql>   "_pg_encoding_verifymbchar", referenced from:
postgresql>       _euc_jp_to_sjis in lto.o
postgresql>       _sjis_to_euc_jp in lto.o
postgresql>       _euc_jp_to_mic in lto.o
postgresql>       _mic_to_euc_jp in lto.o
postgresql>       _mic_to_sjis in lto.o
postgresql>   "_report_invalid_encoding", referenced from:
postgresql>       _euc_jp_to_sjis in lto.o
postgresql>       _sjis_to_euc_jp in lto.o
postgresql>       _euc_jp_to_mic in lto.o
postgresql>       _mic_to_euc_jp in lto.o
postgresql>       _sjis_to_mic in lto.o
postgresql>       _mic_to_sjis in lto.o
postgresql>   "_report_untranslatable_char", referenced from:
postgresql>       _mic_to_euc_jp in lto.o
postgresql>       _mic_to_sjis in lto.o
postgresql> ld: symbol(s) not found for architecture arm64
postgresql> clang-16: error: linker command failed with exit code 1 (use -v to see invocation)
postgresql> make[3]: *** [../../../../../../src/Makefile.shlib:293: euc_jp_and_sjis.so] Error 1
postgresql> make[3]: Leaving directory '/private/tmp/nix-build-postgresql-15.7.drv-1/postgresql-15.7/src/backend/utils/mb/conversion_procs/euc_jp_and_sjis'
postgresql> make[2]: *** [Makefile:25: all-euc_jp_and_sjis-recurse] Error 2
postgresql> Undefined symbols for architecture arm64:
postgresql>   "_check_encoding_conversion_args", referenced from:
postgresql>       _euc_tw_to_big5 in lto.o
postgresql>       _big5_to_euc_tw in lto.o
postgresql>       _euc_tw_to_mic in lto.o
postgresql>       _mic_to_euc_tw in lto.o
postgresql>       _big5_to_mic in lto.o
postgresql>       _mic_to_big5 in lto.o
postgresql>   "_pg_encoding_verifymbchar", referenced from:
postgresql>       _euc_tw_to_big5 in lto.o
postgresql>       _big5_to_euc_tw in lto.o
postgresql>       _euc_tw_to_mic in lto.o
postgresql>       _mic_to_euc_tw in lto.o
postgresql>       _big5_to_mic in lto.o
postgresql>       _mic_to_big5 in lto.o
postgresql>   "_report_invalid_encoding", referenced from:
postgresql>       _euc_tw_to_big5 in lto.o
postgresql>       _big5_to_euc_tw in lto.o
postgresql>       _euc_tw_to_mic in lto.o
postgresql>       _mic_to_euc_tw in lto.o
postgresql>       _big5_to_mic in lto.o
postgresql>       _mic_to_big5 in lto.o
postgresql>   "_report_untranslatable_char", referenced from:
postgresql>       _euc_tw_to_big5 in lto.o
postgresql>       _big5_to_euc_tw in lto.o
postgresql>       _mic_to_euc_tw in lto.o
postgresql>       _big5_to_mic in lto.o
postgresql>       _mic_to_big5 in lto.o
postgresql> ld: symbol(s) not found for architecture arm64
postgresql> clang-16: error: linker command failed with exit code 1 (use -v to see invocation)
postgresql> make[3]: *** [../../../../../../src/Makefile.shlib:293: euc_tw_and_big5.so] Error 1
postgresql> make[3]: Leaving directory '/private/tmp/nix-build-postgresql-15.7.drv-1/postgresql-15.7/src/backend/utils/mb/conversion_procs/euc_tw_and_big5'
postgresql> make[2]: *** [Makefile:25: all-euc_tw_and_big5-recurse] Error 2
postgresql> make[2]: Leaving directory '/private/tmp/nix-build-postgresql-15.7.drv-1/postgresql-15.7/src/backend/utils/mb/conversion_procs'
postgresql> make[1]: *** [Makefile:42: all-backend/utils/mb/conversion_procs-recurse] Error 2
postgresql> make[1]: Leaving directory '/private/tmp/nix-build-postgresql-15.7.drv-1/postgresql-15.7/src'
postgresql> make: *** [GNUmakefile:16: world-src-recurse] Error 2
error: builder for '/nix/store/l0gj33hczkhvw2bbsif7yr2jghgkyahm-postgresql-15.7.drv' failed with exit code 2;
       last 10 log lines:
       >       _mic_to_big5 in lto.o
       > ld: symbol(s) not found for architecture arm64
       > clang-16: error: linker command failed with exit code 1 (use -v to see invocation)
       > make[3]: *** [../../../../../../src/Makefile.shlib:293: euc_tw_and_big5.so] Error 1
       > make[3]: Leaving directory '/private/tmp/nix-build-postgresql-15.7.drv-1/postgresql-15.7/src/backend/utils/mb/conversion_procs/euc_tw_and_big5'
       > make[2]: *** [Makefile:25: all-euc_tw_and_big5-recurse] Error 2
       > make[2]: Leaving directory '/private/tmp/nix-build-postgresql-15.7.drv-1/postgresql-15.7/src/backend/utils/mb/conversion_procs'
       > make[1]: *** [Makefile:42: all-backend/utils/mb/conversion_procs-recurse] Error 2
       > make[1]: Leaving directory '/private/tmp/nix-build-postgresql-15.7.drv-1/postgresql-15.7/src'
       > make: *** [GNUmakefile:16: world-src-recurse] Error 2
       For full logs, run 'nix log /nix/store/l0gj33hczkhvw2bbsif7yr2jghgkyahm-postgresql-15.7.drv'.
      157.32 real         0.14 user         0.07 sys
```
`postgresql_jit`
```console
nix build -L 'github:wolfgangwalther/nixpkgs/f01c0787b61f9d3852ac4386bf014107c585f2c4#postgresql_jit' --keep-going

postgresql-jit> structuredAttrs is enabled
postgresql-jit> Running phase: unpackPhase
postgresql-jit> unpacking source archive /nix/store/s08nwkldf7fjwfd5ja9fi34mkb0cpmv9-postgresql-15.7.tar.bz2
postgresql-jit> source root is postgresql-15.7
postgresql-jit> setting SOURCE_DATE_EPOCH to timestamp 1715027735 of file postgresql-15.7/INSTALL
postgresql-jit> Running phase: patchPhase
postgresql-jit> applying patch /nix/store/7xbzbzj2aw9712llkwpngkzdbx8c18wn-relative-to-symlinks.patch
postgresql-jit> patching file src/common/exec.c
postgresql-jit> Hunk #1 succeeded at 242 (offset 24 lines).
postgresql-jit> applying patch /nix/store/dzx9iq7nnh3r66kn76cwjq49kzgvvssf-less-is-more.patch
postgresql-jit> patching file src/include/fe_utils/print.h
postgresql-jit> Hunk #1 succeeded at 20 (offset 2 lines).
postgresql-jit> applying patch /nix/store/046vri33dmh9z8sl1l77mbyh2rc9wjis-paths-for-split-outputs.patch
postgresql-jit> patching file src/common/config_info.c
postgresql-jit> Hunk #1 succeeded at 117 (offset -1 lines).
postgresql-jit> patching file src/Makefile.global.in
postgresql-jit> applying patch /nix/store/zp3wdx74ahiqyx97djx285im92sg881q-paths-with-postgresql-suffix.patch
postgresql-jit> patching file src/Makefile.global.in
postgresql-jit> Hunk #1 succeeded at 101 (offset -1 lines).
postgresql-jit> Hunk #2 succeeded at 135 (offset -1 lines).
postgresql-jit> applying patch /nix/store/gmhm8cy4pn6j01hb1nr89mf64f8g8sh0-locale-binary-path.patch
postgresql-jit> patching file src/backend/commands/collationcmds.c
postgresql-jit> Running phase: updateAutotoolsGnuConfigScriptsPhase
postgresql-jit> Updating Autotools / GNU config script to a newer upstream version: ./config/config.sub
postgresql-jit> Updating Autotools / GNU config script to a newer upstream version: ./config/config.guess
postgresql-jit> Running phase: configurePhase
postgresql-jit> patching script interpreter paths in ./configure
postgresql-jit> ./configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/mwlr7ypilzn122hcr51dss3aswca984a-bash-5.2p26/bin/sh"
postgresql-jit> configure flags: --prefix=/nix/store/66gb5nq9lv9zyr7bmwxpgmmyz6ahhi5l-postgresql-jit-15.7 --bindir=/nix/store/66gb5nq9lv9zyr7bmwxpgmmyz6ahhi5l-postgresql-jit-15.7/bin --sbindir=/nix/store/66gb5nq9lv9zyr7bmwxpgmmyz6ahhi5l-postgresql-jit-15.7/sbin --includedir=/nix/store/kfw9jsyipkrzqbpx7i02n5vjg65pvc2l-postgresql-jit-15.7-dev/include --oldincludedir=/nix/store/kfw9jsyipkrzqbpx7i02n5vjg65pvc2l-postgresql-jit-15.7-dev/include --mandir=/nix/store/rha9dhfxjrzrd1zgk9jrshsvyyzk2f7h-postgresql-jit-15.7-man/share/man --infodir=/nix/store/66gb5nq9lv9zyr7bmwxpgmmyz6ahhi5l-postgresql-jit-15.7/share/info --docdir=/nix/store/h9kjrl21bizhp5k7j6m0a1f6pgskjvmp-postgresql-jit-15.7-doc/share/doc/postgresql --libdir=/nix/store/8lml8i909afkzrfsm5awdqbaz0gjpias-postgresql-jit-15.7-lib/lib --libexecdir=/nix/store/8lml8i909afkzrfsm5awdqbaz0gjpias-postgresql-jit-15.7-lib/libexec --localedir=/nix/store/8lml8i909afkzrfsm5awdqbaz0gjpias-postgresql-jit-15.7-lib/share/locale --with-openssl --with-libxml --with-icu --sysconfdir=/etc --with-system-tzdata=/nix/store/gl3q40mvvayfdrh7c2jnhcbal8a70s9s-tzdata-2024a/share/zoneinfo --enable-debug '' --with-uuid=e2fs --with-lz4 --with-zstd --with-gssapi --with-llvm
postgresql-jit> configure: WARNING: you should use --build, --host, --target
postgresql-jit> checking build system type... aarch64-apple-darwin23.1.0
postgresql-jit> checking host system type... aarch64-apple-darwin23.1.0
postgresql-jit> checking which template to use... darwin
postgresql-jit> checking whether NLS is wanted... no
postgresql-jit> checking for default port number... 5432
postgresql-jit> checking for block size... 8kB
postgresql-jit> checking for segment size... 1GB
postgresql-jit> checking for WAL block size... 8kB
postgresql-jit> checking whether the C compiler works... no
postgresql-jit> configure: error: in `/private/tmp/nix-build-postgresql-jit-15.7.drv-0/postgresql-15.7':
postgresql-jit> configure: error: C compiler cannot create executables
postgresql-jit> See `config.log' for more details
error: builder for '/nix/store/yaqnc8sr8n11n1s27n9878sghvfznfbv-postgresql-jit-15.7.drv' failed with exit code 77;
       last 10 log lines:
       > checking which template to use... darwin
       > checking whether NLS is wanted... no
       > checking for default port number... 5432
       > checking for block size... 8kB
       > checking for segment size... 1GB
       > checking for WAL block size... 8kB
       > checking whether the C compiler works... no
       > configure: error: in `/private/tmp/nix-build-postgresql-jit-15.7.drv-0/postgresql-15.7':
       > configure: error: C compiler cannot create executables
       > See `config.log' for more details
       For full logs, run 'nix log /nix/store/yaqnc8sr8n11n1s27n9878sghvfznfbv-postgresql-jit-15.7.drv'.
```
