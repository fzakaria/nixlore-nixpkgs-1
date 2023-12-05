From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Switch most users from abandoned `libelf` to `elfutils`
Date: Tue, 05 Dec 2023 16:41:15 +0000
Message-ID: <271473.c1841179133@nixpkgs.nixlore.dev>
In-Reply-To: <271473@nixpkgs.nixlore.dev>
References: <271473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271473#issuecomment-1841179133
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> WDYM by "require"? As a library at build time? As an executable at build time?

I'm not _totally_ sure. It's in the `buildInputs` for `pkgs/development/tools/misc/elfutils/default.nix`, and when I try to make the switch to `elfutils` in some packages, like [mgba](https://github.com/philiptaron/nixpkgs/commit/8dc67cb3305a12587545ae86493b88b426f5b2ec), the feature detection doesn't fire until `zstd` is added to the consuming package.

The [configure.ac](https://sourceware.org/git/?p=elfutils.git;a=blob;f=configure.ac;h=af5b6bf77dd2bd17fb4bb0695e83e55c6ffbbef9;hb=HEAD) from the elfutils library is pretty involved. Here's the summary from the end of the file:

```
AC_MSG_NOTICE([
=====================================================================
        elfutils: ${PACKAGE_VERSION} (eu_version: ${eu_version})
=====================================================================

    Prefix                             : ${prefix}
    Program prefix ("eu-" recommended) : ${program_prefix}
    Source code location               : ${srcdir}
    Maintainer mode                    : ${enable_maintainer_mode}
    build arch                         : ${ac_cv_build}

    CFLAGS=${CFLAGS}
    CXXFLAGS=${CXXFLAGS}

  RECOMMENDED FEATURES (should all be yes)
    gzip support                       : ${with_zlib}
    bzip2 support                      : ${with_bzlib}
    lzma/xz support                    : ${with_lzma}
    zstd support                       : ${with_zstd}
    zstd compression support           : ${with_zstd_compress}
    libstdc++ demangle support         : ${enable_demangler}
    File textrel check                 : ${enable_textrelcheck}
    Symbol versioning                  : ${enable_symbol_versioning}

  NOT RECOMMENDED FEATURES (should all be no)
    Experimental thread safety         : ${use_locks}
    install elf.h                      : ${install_elfh}

  OTHER FEATURES
    Deterministic archives by default  : ${default_ar_deterministic}
    Native language support            : ${USE_NLS}
    Extra Valgrind annotations         : ${use_vg_annotations}
    libdebuginfod client support       : ${enable_libdebuginfod}
    Debuginfod server support          : ${enable_debuginfod}
    Default DEBUGINFOD_URLS            : ${default_debuginfod_urls}

  EXTRA TEST FEATURES (used with make check)
    have bunzip2 installed (required)  : ${HAVE_BUNZIP2}
    have zstd installed                : ${HAVE_ZSTD}
    C++11                              : ${HAVE_CXX11}
    debug branch prediction            : ${use_debugpred}
    gprof support                      : ${use_gprof}
    gcov support                       : ${use_gcov}
    run all tests under valgrind       : ${use_valgrind}
    gcc undefined behaviour sanitizer  : ${use_undefined}
    gcc address sanitizer              : ${use_address}
    clang memory sanitizer             : ${use_msan}
    use rpath in tests                 : ${tests_use_rpath}
    test biarch                        : ${utrace_cv_cc_biarch}
])
```

> ius on "Exotic Nix Targets" pointed out that elfutils is marked broken on pkgsStatic (elfutils loads backends dynamically).

[Here's the change that marked it as broken](https://github.com/NixOS/nixpkgs/pull/170115), from 2022. It references [a thread](https://lists.fedorahosted.org/pipermail/elfutils-devel/2014-November/004223.html) from almost a decade ago. I wonder if that's still the case, and whether the suggested change is possible.

I note that `configure.ac`, linked above, [appears to support BUILD_STATIC](https://sourceware.org/git/?p=elfutils.git;a=blob;f=configure.ac;hb=HEAD#l417).
