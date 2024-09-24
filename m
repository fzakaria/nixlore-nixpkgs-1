From: "gshpychka" <gshpychka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gmt: fix build
Date: Tue, 24 Sep 2024 10:33:39 +0000
Message-ID: <343919.c2370891937@nixpkgs.nixlore.dev>
In-Reply-To: <343919@nixpkgs.nixlore.dev>
References: <343919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343919#issuecomment-2370891937
X-GitHub-Login: gshpychka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


  Failed build output on `aarch64-darwin`
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/1ipikpnynx0448xzd6pw2cqlvhdq9j7g-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
fixing cmake files...
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/6spndpapyq3vdy7212vnikljn6fv7vl4-gmt-6.5.0/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/6spndpapyq3vdy7212vnikljn6fv7vl4-gmt-6.5.0/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/6spndpapyq3vdy7212vnikljn6fv7vl4-gmt-6.5.0/lib>
CMake Deprecation Warning at CMakeLists.txt:49 (cmake_minimum_required):
  Compatibility with CMake < 3.5 will be removed from a future version of
  CMake.

  Update the VERSION argument <min> value or use a ...<max> suffix to tell
  CMake that the project does not need compatibility with older versions.


CMake version: 3.29.6
-- The C compiler identification is Clang 16.0.6
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/8c3v3rdzvi5364x9m959ijyy6iamqf5f-clang-wrapper-16.0.6/bin/clang - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Found UnixCommands: /nix/store/iafzjk7zbkqaszqfp6n006vvxjrpn4f6-bash-5.2p32/bin/bash
-- Could NOT find Git (missing: GIT_EXECUTABLE)
CMake Warning at src/CMakeLists.txt:89 (message):
  Cannot find GraphicsMagick program gm - gmt movie will be unable to make
  animated GIFs


CMake Warning at src/CMakeLists.txt:99 (message):
  Cannot find ffmpeg - gmt movie will be unable to make movies from frames


-- Searching dependent libraries. This may take a few minutes...
-- Found NETCDF: /nix/store/hhygnrmdaigjz4h9vac18qkq3lg8lb2q-netcdf-4.9.2/lib/libnetcdf.dylib
-- Found CURL: /nix/store/dijbmwxxhizpgva2idb261ic4f0r47cq-curl-8.9.1/lib/libcurl.dylib (found version "8.9.1")
-- Found GDAL: /nix/store/8ci693dfzrilb7r2m156fmf6kc1z8p2q-gdal-3.9.2/lib/libgdal.dylib
FindGEOS.cmake: geos-config not found. Please set it manually. GEOS_CONFIG=GEOS_CONFIG-NOTFOUND
GEOS_INCLUDE_DIR=
GEOS_LIBRARY=
-- Could not find GEOS
-- Found PCRE: /nix/store/11cw63cn1p14mlyjfhalq7scc7cwrkbi-pcre-8.45/lib/libpcre.dylib
-- Could NOT find FFTW3 (missing: FFTW3F_LIBRARY FFTW3_INCLUDE_DIR FFTW3F_VERSION_RECENT)
-- Looking for sgemm_
-- Looking for sgemm_ - not found
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE
-- Looking for dgemm_
-- Looking for dgemm_ - found
-- Found BLAS: /nix/store/585nrahi4hd1ybk7xvvsi8yjcsv2sfb8-apple-framework-Accelerate-11.0.0/Library/Frameworks/Accelerate.framework
-- Looking for cheev_
-- Looking for cheev_ - found
-- Found LAPACK: /nix/store/585nrahi4hd1ybk7xvvsi8yjcsv2sfb8-apple-framework-Accelerate-11.0.0/Library/Frameworks/Accelerate.framework;-lm;-ldl
-- Must add compiler flag -DACCELERATE_NEW_LAPACK definition for macOS kernel version 24.0.0
-- Found ZLIB: /nix/store/9cpzwxa2fmkdl2da43968idffwfpcs53-zlib-1.3.1/lib/libz.dylib (found version "1.3.1")
-- Could NOT find OpenMP_C (missing: OpenMP_C_FLAGS OpenMP_C_LIB_NAMES)
-- Could NOT find OpenMP (missing: OpenMP_C_FOUND)
-- Could NOT find PkgConfig (missing: PKG_CONFIG_EXECUTABLE)
-- Could NOT find GLIB (missing: GLIB_INCLUDE_DIRS GLIB_LIBRARIES)
-- Found GSHHG: /nix/store/j8vajhvf0q66fhlz8gfc7wjfkjxjcvni-gshhg-gmt-2.3.7/share/gshhg-gmt
-- Found DCW: /nix/store/5bnjjmr7hzb5f93px2kvllzb812gv3i6-dcw-gmt-2.1.2/share/dcw-gmt
-- Performing Test HAVE_TRADITIONAL_CPP
-- Performing Test HAVE_TRADITIONAL_CPP - Failed
-- Performing Test HAVE___FUNC__
-- Performing Test HAVE___FUNC__ - Success
-- Performing Test HAVE___FUNCTION__
-- Performing Test HAVE___FUNCTION__ - Success
-- Performing Test HAVE_C_inline
-- Performing Test HAVE_C_inline - Success
-- Looking for io.h
-- Looking for io.h - not found
-- Looking for direct.h
-- Looking for direct.h - not found
-- Looking for process.h
-- Looking for process.h - not found
-- Looking for assert.h
-- Looking for assert.h - found
-- Looking for dirent.h
-- Looking for dirent.h - found
-- Looking for errno.h
-- Looking for errno.h - found
-- Looking for execinfo.h
-- Looking for execinfo.h - found
-- Looking for fcntl.h
-- Looking for fcntl.h - found
-- Looking for signal.h
-- Looking for signal.h - found
-- Looking for stdbool.h
-- Looking for stdbool.h - found
-- Looking for sys/dir.h
-- Looking for sys/dir.h - found
-- Looking for sys/resource.h
-- Looking for sys/resource.h - found
-- Looking for sys/stat.h
-- Looking for sys/stat.h - found
-- Looking for sys/time.h
-- Looking for sys/time.h - found
-- Looking for sys/ucontext.h
-- Looking for sys/ucontext.h - found
-- Looking for unistd.h
-- Looking for unistd.h - found
-- Looking for fcntl
-- Looking for fcntl - found
-- Looking for fopen64
-- Looking for fopen64 - not found
-- Looking for fseeko
-- Looking for fseeko - found
-- Looking for ftello
-- Looking for ftello - found
-- Looking for getpwuid
-- Looking for getpwuid - found
-- Looking for abs
-- Looking for abs - found
-- Looking for llabs
-- Looking for llabs - found
-- Looking for pclose
-- Looking for pclose - found
-- Looking for popen
-- Looking for popen - found
-- Looking for qsort_r
-- Looking for qsort_r - found
-- Performing Test HAVE_QSORT_R_GLIBC
-- Performing Test HAVE_QSORT_R_GLIBC - Failed
-- Looking for strcasecmp
-- Looking for strcasecmp - found
-- Looking for strncasecmp
-- Looking for strncasecmp - found
-- Looking for stricmp
-- Looking for stricmp - not found
-- Looking for strnicmp
-- Looking for strnicmp - not found
-- Looking for strdup
-- Looking for strdup - found
-- Looking for strndup
-- Looking for strndup - found
-- Looking for strsep
-- Looking for strsep - found
-- Looking for strtod
-- Looking for strtod - found
-- Looking for strtok_r
-- Looking for strtok_r - found
-- Looking for strtof
-- Looking for strtof - found
-- Looking for strsignal
-- Looking for strsignal - found
-- Looking for strdup
-- Looking for strdup - found
-- Looking for strsep
-- Looking for strsep - found
-- Looking for basename
-- Looking for basename - found
-- Looking for fileno
-- Looking for fileno - found
-- Looking for setlocale
-- Looking for setlocale - found
-- Looking for snprintf
-- Looking for snprintf - found
-- Looking for vsnprintf
-- Looking for vsnprintf - found
-- Looking for access
-- Looking for access - found
-- Looking for getpid
-- Looking for getpid - found
-- Looking for dlopen
-- Looking for dlopen - found
-- Looking for dladdr
-- Looking for dladdr - found
-- Looking for memalign
-- Looking for memalign - not found
-- Looking for posix_memalign
-- Looking for posix_memalign - found
-- Performing Test HAVE_SC_NPROCESSORS_ONLN
-- Performing Test HAVE_SC_NPROCESSORS_ONLN - Success
-- Performing Test HAVE_SC_NPROC_ONLN
-- Performing Test HAVE_SC_NPROC_ONLN - Failed
-- Performing Test HAVE_SYSCTL_HW_NCPU
-- Performing Test HAVE_SYSCTL_HW_NCPU - Success
-- Looking for ctype.h
-- Looking for ctype.h - found
-- Looking for inttypes.h
-- Looking for inttypes.h - found
-- Looking for sys/types.h
-- Looking for sys/types.h - found
-- Looking for stdint.h
-- Looking for stdint.h - found
-- Looking for stddef.h
-- Looking for stddef.h - found
-- Check size of _Bool
-- Check size of _Bool - done
-- Check size of bool
-- Check size of bool - failed
-- Check size of int
-- Check size of int - done
-- Check size of greg_t
-- Check size of greg_t - failed
-- Check size of long
-- Check size of long - done
-- Check size of long long
-- Check size of long long - done
-- Check size of long double
-- Check size of long double - done
-- Check size of mode_t
-- Check size of mode_t - done
-- Check size of off_t
-- Check size of off_t - done
-- Check size of size_t
-- Check size of size_t - done
-- Check size of wchar_t
-- Check size of wchar_t - done
-- Check size of void*
-- Check size of void* - done
-- Performing Test HAVE___BUILTIN_BSWAP16
-- Performing Test HAVE___BUILTIN_BSWAP16 - Success
-- Performing Test HAVE___BUILTIN_BSWAP32
-- Performing Test HAVE___BUILTIN_BSWAP32 - Success
-- Performing Test HAVE___BUILTIN_BSWAP64
-- Performing Test HAVE___BUILTIN_BSWAP64 - Success
-- Looking for floatingpoint.h
-- Looking for floatingpoint.h - not found
-- Looking for ieeefp.h
-- Looking for ieeefp.h - not found
-- Looking for cos
-- Looking for cos - found
-- Looking for acosh
-- Looking for acosh - found
-- Looking for asinh
-- Looking for asinh - found
-- Looking for atanh
-- Looking for atanh - found
-- Looking for copysign
-- Looking for copysign - found
-- Looking for erf
-- Looking for erf - found
-- Looking for erfc
-- Looking for erfc - found
-- Looking for hypot
-- Looking for hypot - found
-- Looking for isfinite
-- Looking for isfinite - found
-- Looking for isinf
-- Looking for isinf - found
-- Looking for isnan
-- Looking for isnan - found
-- Looking for isnand
-- Looking for isnand - not found
-- Looking for isnanf
-- Looking for isnanf - not found
-- Looking for isnormal
-- Looking for isnormal - found
-- Looking for j0
-- Looking for j0 - found
-- Looking for j1
-- Looking for j1 - found
-- Looking for jn
-- Looking for jn - found
-- Looking for lrint
-- Looking for lrint - found
-- Looking for llrint
-- Looking for llrint - found
-- Looking for log1p
-- Looking for log1p - found
-- Looking for log2
-- Looking for log2 - found
-- Looking for rint
-- Looking for rint - found
-- Looking for sincos
-- Looking for sincos - not found
-- Looking for y0
-- Looking for y0 - found
-- Looking for y1
-- Looking for y1 - found
-- Looking for yn
-- Looking for yn - found
-- Looking for acosf
-- Looking for acosf - found
-- Looking for acoshf
-- Looking for acoshf - found
-- Looking for asinf
-- Looking for asinf - found
-- Looking for asinhf
-- Looking for asinhf - found
-- Looking for atanf
-- Looking for atanf - found
-- Looking for atanhf
-- Looking for atanhf - found
-- Looking for atan2f
-- Looking for atan2f - found
-- Looking for erff
-- Looking for erff - found
-- Looking for ceilf
-- Looking for ceilf - found
-- Looking for cosf
-- Looking for cosf - found
-- Looking for coshf
-- Looking for coshf - found
-- Looking for erfcf
-- Looking for erfcf - found
-- Looking for expf
-- Looking for expf - found
-- Looking for fabsf
-- Looking for fabsf - found
-- Looking for floorf
-- Looking for floorf - found
-- Looking for fmodf
-- Looking for fmodf - found
-- Looking for hypotf
-- Looking for hypotf - found
-- Looking for logf
-- Looking for logf - found
-- Looking for log2f
-- Looking for log2f - found
-- Looking for log10f
-- Looking for log10f - found
-- Looking for log1pf
-- Looking for log1pf - found
-- Looking for lrintf
-- Looking for lrintf - found
-- Looking for llrintf
-- Looking for llrintf - found
-- Looking for powf
-- Looking for powf - found
-- Looking for rintf
-- Looking for rintf - found
-- Looking for sinf
-- Looking for sinf - found
-- Looking for sinhf
-- Looking for sinhf - found
-- Looking for sqrtf
-- Looking for sqrtf - found
-- Looking for tanf
-- Looking for tanf - found
-- Looking for tanhf
-- Looking for tanhf - found
-- Checking whether system has ANSI C header files
-- Looking for 4 include files stdlib.h, ..., float.h
-- Looking for 4 include files stdlib.h, ..., float.h - found
-- Performing Test memchrExists
-- Performing Test memchrExists - Success
-- Performing Test freeExists
-- Performing Test freeExists - Success
-- ANSI C header files - found
-- Using CFLAGS = '-std=gnu99 -O3 -DNDEBUG'
-- Could NOT find Sphinx (missing: SPHINX_EXECUTABLE)
*
*  GMT Version:               : 6.5.0
*  System:                    : Darwin (24.0.0)
*
*  Options:
*  Found GSHHG database       : /nix/store/j8vajhvf0q66fhlz8gfc7wjfkjxjcvni-gshhg-gmt-2.3.7/share/gshhg-gmt (2.3.7)
*  Found DCW-GMT database     : /nix/store/5bnjjmr7hzb5f93px2kvllzb812gv3i6-dcw-gmt-2.1.2/share/dcw-gmt (2.1.2)
*  Found GMT data server      : oceania
*  NetCDF library             : /nix/store/hhygnrmdaigjz4h9vac18qkq3lg8lb2q-netcdf-4.9.2/lib/libnetcdf.dylib
*  NetCDF include dir         : /nix/store/hhygnrmdaigjz4h9vac18qkq3lg8lb2q-netcdf-4.9.2/include
*  Curl library               : /nix/store/dijbmwxxhizpgva2idb261ic4f0r47cq-curl-8.9.1/lib/libcurl.dylib
*  Curl include dir           : /nix/store/g7iznpcciawm2alm7hn9qf2x2nz9gcld-curl-8.9.1-dev/include
*  GDAL library               : /nix/store/8ci693dfzrilb7r2m156fmf6kc1z8p2q-gdal-3.9.2/lib/libgdal.dylib
*  GDAL include dir           : /nix/store/8ci693dfzrilb7r2m156fmf6kc1z8p2q-gdal-3.9.2/include
*  GEOS library               :
*  GEOS include dir           :
*  FFTW library               : FFTW3F_LIBRARY-NOTFOUND
*  FFTW threads library       :
*  FFTW include dir           : FFTW3_INCLUDE_DIR-NOTFOUND
*  Accelerate Framework       : /nix/store/585nrahi4hd1ybk7xvvsi8yjcsv2sfb8-apple-framework-Accelerate-11.0.0/Library/Frameworks/Accelerate.framework
*  Regex support              : PCRE (/nix/store/11cw63cn1p14mlyjfhalq7scc7cwrkbi-pcre-8.45/lib/libpcre.dylib)
*  ZLIB library               : /nix/store/9cpzwxa2fmkdl2da43968idffwfpcs53-zlib-1.3.1/lib/libz.dylib
*  ZLIB include dir           : /nix/store/gyqlzy0hfw8wmh55pbgr9fb3bwvdplvg-zlib-1.3.1-dev/include
*  LAPACK library             : yes
*  BLAS library               : yes
*  License restriction        : LGPL
*  Triangulation method       : Watson
*  OpenMP support             : disabled
*  GLIB GTHREAD support       :
*  Build generator            : Unix Makefiles
*  Build GMT core             : always [libgmt.dylib]
*  Build PSL library          : always [libpostscriptlight.dylib]
*  Build GMT supplements      : yes [supplements.so]
*  Build GMT for developers   : yes
*  Build proto supplements    : none
*  Build module links         : no
*  Found Ghostscript (gs)     : yes (10.03.1)
*  Found GraphicsMagick (gm)  : no
*  Found ffmpeg               : no
*  Found open                 : yes
*  Found ogr2ogr              : yes (3.9.2)
*  Found gdal_translate       : yes (3.9.2)
*
*  Locations:
*  Installing GMT in          : /nix/store/6spndpapyq3vdy7212vnikljn6fv7vl4-gmt-6.5.0
*  GMT_DATADIR                : /nix/store/6spndpapyq3vdy7212vnikljn6fv7vl4-gmt-6.5.0/share/gmt
*  GMT_DOCDIR                 : /nix/store/6spndpapyq3vdy7212vnikljn6fv7vl4-gmt-6.5.0/share/doc/gmt
*  GMT_MANDIR                 : /nix/store/6spndpapyq3vdy7212vnikljn6fv7vl4-gmt-6.5.0/share/man
-- Configuring done (72.0s)
-- Generating done (0.4s)
CMake Warning:
  Manually-specified variables were not used by the project:

    BUILD_TESTING
    CMAKE_CXX_COMPILER
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY


-- Build files have been written to: /tmp/nix-build-gmt-6.5.0.drv-0/source/build
cmake: enabled parallel building
cmake: enabled parallel installing
configurePhase completed in 1 minutes 13 seconds
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j12 SHELL=/nix/store/iafzjk7zbkqaszqfp6n006vvxjrpn4f6-bash-5.2p32/bin/bash
[  0%] Generating gmt_core_moduleinfo.h
[  3%] Generating gmt_supplements_moduleinfo.h
[  3%] Building C object src/CMakeFiles/gshhg_version.dir/gshhg_version.c.o
[  3%] Building C object src/CMakeFiles/script2verbatim.dir/script2verbatim.c.o
[  3%] Generating gmt_keycases.h, gmt_keywords.h
warning: warning: unknown warning option '-Wno-implicit-function-declaration-D__LAPACK_int=int'; did you mean '-Wno-implicit-function-declaration'? [-Wunknown-warning-option]unknown warning option '-Wno-implicit-function-declaration-D__LAPACK_int=int'; did you mean '-Wno-implicit-function-declaration'? [-Wunknown-warning-option]

[  3%] Generating gmt_dimensions.h
1 warning generated.
1 warning generated.
[  3%] Built target gen_gmt_suppl_supplements_headers
[  3%] Linking C executable gshhg_version
[  3%] Linking C executable script2verbatim
[  3%] Built target gen_gmt_headers
[  4%] Building C object src/CMakeFiles/pslib.dir/postscriptlight.c.o
warning: unknown warning option '-Wno-implicit-function-declaration-D__LAPACK_int=int'; did you mean '-Wno-implicit-function-declaration'? [-Wunknown-warning-option]
[  4%] Built target gshhg_version
[  4%] Built target script2verbatim
1 warning generated.
[  4%] Linking C shared library libpostscriptlight.dylib
[  5%] Built target pslib
[  6%] Building C object src/CMakeFiles/psldemo.dir/psldemo.c.o
[  8%] Building C object src/CMakeFiles/gmtlib.dir/gmt_modern.c.o
[  8%] Building C object src/CMakeFiles/gmtlib.dir/clear.c.o
[  9%] Building C object src/CMakeFiles/gmtlib.dir/gmt_remote.c.o
[  9%] Building C object src/CMakeFiles/gmtlib.dir/begin.c.o
[ 10%] Building C object src/CMakeFiles/gmtlib.dir/gmt_api.c.o
[ 10%] Building C object src/CMakeFiles/gmtlib.dir/figure.c.o
[ 10%] Building C object src/CMakeFiles/gmtlib.dir/end.c.o
[ 11%] Building C object src/CMakeFiles/gmtlib.dir/gmt_calclock.c.o
[ 11%] Building C object src/CMakeFiles/gmtlib.dir/gmt_bcr.c.o
[ 11%] Building C object src/CMakeFiles/gmtlib.dir/gmt_cdf.c.o
[ 11%] Building C object src/CMakeFiles/gmtlib.dir/subplot.c.o
warning: unknown warning option '-Wno-implicit-function-declaration-D__LAPACK_int=int'; did you mean '-Wno-implicit-function-declaration'? [-Wunknown-warning-option]
warning: unknown warning option '-Wno-implicit-function-declaration-D__LAPACK_int=int'; did you mean '-Wno-implicit-function-declaration'? [-Wunknown-warning-option]
warning: unknown warning option '-Wno-implicit-function-declaration-D__LAPACK_int=int'; did you mean '-Wno-implicit-function-declaration'? [-Wunknown-warning-option]
warning: unknown warning option '-Wno-implicit-function-declaration-D__LAPACK_int=int'; did you mean '-Wno-implicit-function-declaration'? [-Wunknown-warning-option]
warning: unknown warning option '-Wno-implicit-function-declaration-D__LAPACK_int=int'; did you mean '-Wno-implicit-function-declaration'? [-Wunknown-warning-option]
warning: unknown warning option '-Wno-implicit-function-declaration-D__LAPACK_int=int'; did you mean '-Wno-implicit-function-declaration'? [-Wunknown-warning-option]
warning: unknown warning option '-Wno-implicit-function-declaration-D__LAPACK_int=int'; did you mean '-Wno-implicit-function-declaration'? [-Wunknown-warning-option]
warning: unknown warning option '-Wno-implicit-function-declaration-D__LAPACK_int=int'; did you mean '-Wno-implicit-function-declaration'? [-Wunknown-warning-option]
warning: unknown warning option '-Wno-implicit-function-declaration-D__LAPACK_int=int'; did you mean '-Wno-implicit-function-declaration'? [-Wunknown-warning-option]
warning: unknown warning option '-Wno-implicit-function-declaration-D__LAPACK_int=int'; did you mean '-Wno-implicit-function-declaration'? [-Wunknown-warning-option]
warning: unknown warning option '-Wno-implicit-function-declaration-D__LAPACK_int=int'; did you mean '-Wno-implicit-function-declaration'? [-Wunknown-warning-option]
warning: unknown warning option '-Wno-implicit-function-declaration-D__LAPACK_int=int'; did you mean '-Wno-implicit-function-declaration'? [-Wunknown-warning-option]
warning: unknown warning option '-Wno-implicit-function-declaration-D__LAPACK_int=int'; did you mean '-Wno-implicit-function-declaration'? [-Wunknown-warning-option]
1 warning generated.
[ 11%] Linking C executable psldemo
[ 11%] Built target psldemo
1 warning generated.
1 warning generated.
1 warning generated.
1 warning generated.
[ 12%] Building C object src/CMakeFiles/gmtlib.dir/gmt_customio.c.o
1 warning generated.
[ 12%] Building C object src/CMakeFiles/gmtlib.dir/gmt_dcw.c.o
[ 12%] Building C object src/CMakeFiles/gmtlib.dir/gmt_error.c.o
[ 13%] Building C object src/CMakeFiles/gmtlib.dir/gmt_fft.c.o
1 warning generated.
1 warning generated.
[ 13%] Building C object src/CMakeFiles/gmtlib.dir/gmt_grdio.c.o
[ 14%] Building C object src/CMakeFiles/gmtlib.dir/gmt_io.c.o
warning: unknown warning option '-Wno-implicit-function-declaration-D__LAPACK_int=int'; did you mean '-Wno-implicit-function-declaration'? [-Wunknown-warning-option]
[ 15%] Building C object src/CMakeFiles/gmtlib.dir/gmt_nc.c.o
[ 15%] Building C object src/CMakeFiles/gmtlib.dir/gmt_memory.c.o
1 warning generated.
warning: unknown warning option '-Wno-implicit-function-declaration-D__LAPACK_int=int'; did you mean '-Wno-implicit-function-declaration'? [-Wunknown-warning-option]
warning: unknown warning option '-Wno-implicit-function-declaration-D__LAPACK_int=int'; did you mean '-Wno-implicit-function-declaration'? [-Wunknown-warning-option]
warning: unknown warning option '-Wno-implicit-function-declaration-D__LAPACK_int=int'; did you mean '-Wno-implicit-function-declaration'? [-Wunknown-warning-option]
1 warning generated.
warning: unknown warning option '-Wno-implicit-function-declaration-D__LAPACK_int=int'; did you mean '-Wno-implicit-function-declaration'? [-Wunknown-warning-option]
warning: unknown warning option '-Wno-implicit-function-declaration-D__LAPACK_int=int'; did you mean '-Wno-implicit-function-declaration'? [-Wunknown-warning-option]
[ 15%] Building C object src/CMakeFiles/gmtlib.dir/gmt_notposix.c.o
warning: unknown warning option '-Wno-implicit-function-declaration-D__LAPACK_int=int'; did you mean '-Wno-implicit-function-declaration'? [-Wunknown-warning-option]
[ 15%] Building C object src/CMakeFiles/gmtlib.dir/gmt_shore.c.o
warning: unknown warning option '-Wno-implicit-function-declaration-D__LAPACK_int=int'; did you mean '-Wno-implicit-function-declaration'? [-Wunknown-warning-option]
1 warning generated.
warning: unknown warning option '-Wno-implicit-function-declaration-D__LAPACK_int=int'; did you mean '-Wno-implicit-function-declaration'? [-Wunknown-warning-option]
warning: unknown warning option '-Wno-implicit-function-declaration-D__LAPACK_int=int'; did you mean '-Wno-implicit-function-declaration'? [-Wunknown-warning-option]
[ 16%] Building C object src/CMakeFiles/gmtlib.dir/gmt_sph.c.o
warning: unknown warning option '-Wno-implicit-function-declaration-D__LAPACK_int=int'; did you mean '-Wno-implicit-function-declaration'? [-Wunknown-warning-option]
1 warning generated.
[ 16%] Building C object src/CMakeFiles/gmtlib.dir/gmt_stat.c.o
warning: unknown warning option '-Wno-implicit-function-declaration-D__LAPACK_int=int'; did you mean '-Wno-implicit-function-declaration'? [-Wunknown-warning-option]
1 warning generated.
[ 17%] Building C object src/CMakeFiles/gmtlib.dir/gmt_support.c.o
1 warning generated.
1 warning generated.
[ 17%] Building C object src/CMakeFiles/gmtlib.dir/gmt_regexp.c.o
warning: unknown warning option '-Wno-implicit-function-declaration-D__LAPACK_int=int'; did you mean '-Wno-implicit-function-declaration'? [-Wunknown-warning-option]
[ 18%] Building C object src/CMakeFiles/gmtlib.dir/gmt_vector.c.o
warning: unknown warning option '-Wno-implicit-function-declaration-D__LAPACK_int=int'; did you mean '-Wno-implicit-function-declaration'? [-Wunknown-warning-option]
warning: unknown warning option '-Wno-implicit-function-declaration-D__LAPACK_int=int'; did you mean '-Wno-implicit-function-declaration'? [-Wunknown-warning-option]
1 warning generated.
1 warning generated.
[ 18%] Building C object src/CMakeFiles/gmtlib.dir/gmt_parse.c.o
[ 18%] Building C object src/CMakeFiles/gmtlib.dir/inset.c.o
warning: unknown warning option '-Wno-implicit-function-declaration-D__LAPACK_int=int'; did you mean '-Wno-implicit-function-declaration'? [-Wunknown-warning-option]
warning: unknown warning option '-Wno-implicit-function-declaration-D__LAPACK_int=int'; did you mean '-Wno-implicit-function-declaration'? [-Wunknown-warning-option]
1 warning generated.
[ 19%] Building C object src/CMakeFiles/gmtlib.dir/gmt_error_codes.c.o
warning: unknown warning option '-Wno-implicit-function-declaration-D__LAPACK_int=int'; did you mean '-Wno-implicit-function-declaration'? [-Wunknown-warning-option]
1 warning generated.
[ 19%] Building C object src/CMakeFiles/gmtlib.dir/gshhg_version.c.o
1 warning generated.
warning: unknown warning option '-Wno-implicit-function-declaration-D__LAPACK_int=int'; did you mean '-Wno-implicit-function-declaration'? [-Wunknown-warning-option]
[ 20%] Building C object src/CMakeFiles/gmtlib.dir/gmtread.c.o
1 warning generated.
1 warning generated.
1 warning generated.
/tmp/nix-build-gmt-6.5.0.drv-0/source/src/gmt_vector.c:1373:2: error: call to undeclared function 'dgemm_'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
        dgemm_ ((const char * _Nonnull)"t", (const char * _Nonnull)tr,
        ^
[ 21%] Building C object src/CMakeFiles/gmtlib.dir/gmt_common_math.c.o
/tmp/nix-build-gmt-6.5.0.drv-0/source/src/gmt_vector.c:1374:20: error: unknown type name '__LAPACK_int'
            (const __LAPACK_int * _Nonnull)&na, (const __LAPACK_int * _Nonnull)&nb, (const __LAPACK_int * _Nonnull)&nc,
                   ^
[ 21%] Building C object src/CMakeFiles/gmtlib.dir/gmtwrite.c.o
/tmp/nix-build-gmt-6.5.0.drv-0/source/src/gmt_vector.c:1374:56: error: unknown type name '__LAPACK_int'
            (const __LAPACK_int * _Nonnull)&na, (const __LAPACK_int * _Nonnull)&nb, (const __LAPACK_int * _Nonnull)&nc,
                                                       ^
warning: unknown warning option '-Wno-implicit-function-declaration-D__LAPACK_int=int'; did you mean '-Wno-implicit-function-declaration'? [-Wunknown-warning-option]
/tmp/nix-build-gmt-6.5.0.drv-0/source/src/gmt_vector.c:1374:92: error: unknown type name '__LAPACK_int'
            (const __LAPACK_int * _Nonnull)&na, (const __LAPACK_int * _Nonnull)&nb, (const __LAPACK_int * _Nonnull)&nc,
                                                                                           ^
/tmp/nix-build-gmt-6.5.0.drv-0/source/src/gmt_vector.c:1375:81: error: unknown type name '__LAPACK_int'
            (const double * _Nonnull)&one, (const double * _Nullable) A, (const __LAPACK_int * _Nonnull)&nd,
                                                                                ^
/tmp/nix-build-gmt-6.5.0.drv-0/source/src/gmt_vector.c:1376:50: error: unknown type name '__LAPACK_int'
            (const double * _Nullable) B, (const __LAPACK_int * _Nonnull)&ne,
                                                 ^
/tmp/nix-build-gmt-6.5.0.drv-0/source/src/gmt_vector.c:1377:75: error: unknown type name '__LAPACK_int'
            (const double * _Nonnull)&zero, (double * _Nullable)C, (const __LAPACK_int * _Nonnull)&nf);
                                                                          ^
1 warning and 7 errors generated.
[ 21%] Building C object src/CMakeFiles/gmtlib.dir/gmt_common_runpath.c.o
make[2]: *** [src/CMakeFiles/gmtlib.dir/build.make:548: src/CMakeFiles/gmtlib.dir/gmt_vector.c.o] Error 1
make[2]: *** Waiting for unfinished jobs....
warning: unknown warning option '-Wno-implicit-function-declaration-D__LAPACK_int=int'; did you mean '-Wno-implicit-function-declaration'? [-Wunknown-warning-option]
warning: unknown warning option '-Wno-implicit-function-declaration-D__LAPACK_int=int'; did you mean '-Wno-implicit-function-declaration'? [-Wunknown-warning-option]
1 warning generated.
1 warning generated.
warning: unknown warning option '-Wno-implicit-function-declaration-D__LAPACK_int=int'; did you mean '-Wno-implicit-function-declaration'? [-Wunknown-warning-option]
1 warning generated.
1 warning generated.
1 warning generated.
1 warning generated.
1 warning generated.
1 warning generated.
1 warning generated.
1 warning generated.
1 warning generated.
make[1]: *** [CMakeFiles/Makefile2:574: src/CMakeFiles/gmtlib.dir/all] Error 2
make: *** [Makefile:156: all] Error 2
```
