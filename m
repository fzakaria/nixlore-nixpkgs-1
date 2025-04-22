From: "wlcx" <wlcx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.linien-common: fix build
Date: Tue, 22 Apr 2025 10:09:29 +0000
Message-ID: <397157.rc2053800337@nixpkgs.nixlore.dev>
In-Reply-To: <397157.rc2051780287@nixpkgs.nixlore.dev>
References: <397157@nixpkgs.nixlore.dev> <397157.rc2051780287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397157#discussion_r2053800337
X-GitHub-Login: wlcx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/linien-common/default.nix b/pkgs/development/python-modules/linien-common/default.nix
> @@ -35,9 +35,9 @@ buildPythonPackage rec {
>  
>    dependencies = [
>      importlib-metadata
> -    numpy
> +    numpy_1
>      rpyc
> -    scipy
> +    (scipy.override { runtimeNumpy = numpy_1; })

Hm, this doesn't seem to build for me on aarch64-darwin
Failed build
```
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing pypa-build-hook
Using pypaBuildPhase
Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing pytest-check-hook
/nix/store/l3797z8ybpgk14ara7z0ld4hsnrpnvyv-pytest-check-hook/nix-support/setup-hook: line 41: warning: command substitution: 1 unterminated here-document
Using pytestCheckPhase
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/b7lsnyq6m83288bb5gbydc61g7ia5hr5-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/tools/write_release_and_log.py"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/r66m6nx7yc293xjmqah8bvlfwmb7yc6n-dd50ac9d98dbb70625333a23e3a90e493228e3be.patch
patching file scipy/__config__.py.in
Hunk #1 succeeded at 106 (offset 14 lines).
patching file scipy/meson.build
Hunk #1 succeeded at 130 (offset -15 lines).
Hunk #2 succeeded at 601 (offset 154 lines).
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel -Csetup-args=-Dblas=blas -Csetup-args=-Dlapack=lapack -Csetup-args=--cross-file=/nix/store/iw1bi3wncps1vf13wqqvs6y9pwh9jcqc-cross-file-scipy.conf
* Getting build dependencies for wheel...
* Building wheel...
+ meson setup /private/tmp/nix-build-python3.12-scipy-1.15.2.drv-0/source /private/tmp/nix-build-python3.12-scipy-1.15.2.drv-0/source/.mesonpy-hllt405r -Dbuildtype=release -Db_ndebug=if-release -Db_vscrt=md -Dblas=blas -Dlapack=lapack --cross-file=/nix/store/iw1bi3wncps1vf13wqqvs6y9pwh9jcqc-cross-file-scipy.conf --native-file=/private/tmp/nix-build-python3.12-scipy-1.15.2.drv-0/source/.mesonpy-hllt405r/meson-python-native-file.ini
The Meson build system
Version: 1.7.0
Source dir: /private/tmp/nix-build-python3.12-scipy-1.15.2.drv-0/source
Build dir: /private/tmp/nix-build-python3.12-scipy-1.15.2.drv-0/source/.mesonpy-hllt405r
Build type: cross build
Project name: scipy
Project version: 1.15.2
C compiler for the host machine: clang (clang 19.1.7 "clang version 19.1.7")
C linker for the host machine: clang ld64 954.16
C++ compiler for the host machine: clang++ (clang 19.1.7 "clang version 19.1.7")
C++ linker for the host machine: clang++ ld64 954.16
Cython compiler for the host machine: cython (cython 3.0.12)
C compiler for the build machine: cc (gcc 14.2.1 "gcc (GCC) 14.2.1 20250322")
C linker for the build machine: cc ld64 954.16
C++ compiler for the build machine: c++ (gcc 14.2.1 "g++ (GCC) 14.2.1 20250322")
C++ linker for the build machine: c++ ld64 954.16
Cython compiler for the build machine: cython (cython 3.0.12)
Build machine cpu family: aarch64
Build machine cpu: aarch64
Host machine cpu family: aarch64
Host machine cpu: aarch64
Target machine cpu family: aarch64
Target machine cpu: aarch64
Program python3 found: YES (/nix/store/xzjghvsg4fhr2vv6h4scihsdrgk4i76w-python3-3.12.9/bin/python3.12)
Found pkg-config: YES (/nix/store/hj7iydwvhkslzsvw82iilv8say0xv5n7-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
Run-time dependency python found: YES 3.12
Program cython found: YES (/nix/store/vnppx8kaawvjghg57cynyxr3nhr4glmk-python3.12-cython-3.0.12/bin/cython)
Compiler for C supports arguments -Wno-unused-but-set-variable: YES 
Compiler for C supports arguments -Wno-unused-function: YES 
Compiler for C supports arguments -Wno-conversion: YES 
Compiler for C supports arguments -Wno-misleading-indentation: YES 
Library m found: YES
Fortran compiler for the host machine: gfortran (gcc 14.2.1 "GNU Fortran (GCC) 14.2.1 20250322")
Fortran linker for the host machine: gfortran ld64 954.16
../meson.build:86: WARNING: Consider using the built-in option for language standard version instead of using "-std=legacy".
Compiler for Fortran supports arguments -Wno-conversion: YES 
Compiler for C supports link arguments -Wl,-dead_strip: YES 
Checking if "-Wl,--version-script" links: NO 
Program tools/generate_f2pymod.py found: YES (/nix/store/xzjghvsg4fhr2vv6h4scihsdrgk4i76w-python3-3.12.9/bin/python3.12 /private/tmp/nix-build-python3.12-scipy-1.15.2.drv-0/source/tools/generate_f2pymod.py)
Program scipy/_build_utils/tempita.py found: YES (/nix/store/xzjghvsg4fhr2vv6h4scihsdrgk4i76w-python3-3.12.9/bin/python3.12 /private/tmp/nix-build-python3.12-scipy-1.15.2.drv-0/source/scipy/_build_utils/tempita.py)
Program pythran found: YES 0.17.0 0.17.0 (/nix/store/l4r9f1ka8190km4sh0hsnlplm896x46d-python3.12-pythran-0.17.0/bin/pythran)
Run-time dependency xsimd found: YES 13.0.0
Run-time dependency threads found: YES
numpy-config found: NO
Run-time dependency numpy found: NO (tried pkgconfig and config-tool)
Library npymath found: YES
Run-time dependency pybind11 found: YES 2.13.6
Checking if "thread_local" compiles: NO 
Checking if "_Thread_local" compiles: YES 
Checking if "__thread" compiles: YES 
Configuring scipy_config.h using configuration
Program f2py found: YES (/nix/store/a9a3a7gpvf3c2rsyvmdpfq9xdygb0rc6-python3.12-numpy-2.2.4/bin/f2py)
Run-time dependency blas found: YES 3
Run-time dependency cblas found: YES 3
Run-time dependency lapack found: YES 3
Compiler for C supports arguments -Wno-maybe-uninitialized: NO 
Compiler for C supports arguments -Wno-discarded-qualifiers: NO 
Compiler for C supports arguments -Wno-empty-body: YES 
Compiler for C supports arguments -Wno-implicit-function-declaration: YES 
Compiler for C supports arguments -Wno-parentheses: YES 
Compiler for C supports arguments -Wno-switch: YES 
Compiler for C supports arguments -Wno-unused-label: YES 
Compiler for C supports arguments -Wno-unused-result: YES 
Compiler for C supports arguments -Wno-unused-variable: YES 
Compiler for C supports arguments -Wno-unused-but-set-variable: YES (cached)
Compiler for C++ supports arguments -Wno-bitwise-instead-of-logical: YES 
Compiler for C++ supports arguments -Wno-cpp: YES 
Compiler for C++ supports arguments -Wno-class-memaccess: NO 
Compiler for C++ supports arguments -Wno-deprecated-declarations: YES 
Compiler for C++ supports arguments -Wno-deprecated-builtins: YES 
Compiler for C++ supports arguments -Wno-format-truncation: YES 
Compiler for C++ supports arguments -Wno-non-virtual-dtor: YES 
Compiler for C++ supports arguments -Wno-sign-compare: YES 
Compiler for C++ supports arguments -Wno-switch: YES 
Compiler for C++ supports arguments -Wno-terminate: NO 
Compiler for C++ supports arguments -Wno-unused-but-set-variable: YES 
Compiler for C++ supports arguments -Wno-unused-function: YES 
Compiler for C++ supports arguments -Wno-unused-local-typedefs: YES 
Compiler for C++ supports arguments -Wno-unused-variable: YES 
Compiler for C++ supports arguments -Wno-int-in-bool-context: YES 
Compiler for Fortran supports arguments -Wno-argument-mismatch: YES 
Compiler for Fortran supports arguments -Wno-conversion: YES (cached)
Compiler for Fortran supports arguments -Wno-intrinsic-shadow: YES 
Compiler for Fortran supports arguments -Wno-maybe-uninitialized: YES 
Compiler for Fortran supports arguments -Wno-surprising: YES 
Compiler for Fortran supports arguments -Wno-uninitialized: YES 
Compiler for Fortran supports arguments -Wno-unused-dummy-argument: YES 
Compiler for Fortran supports arguments -Wno-unused-label: YES 
Compiler for Fortran supports arguments -Wno-unused-variable: YES 
Compiler for Fortran supports arguments -Wno-tabs: YES 
Compiler for Fortran supports arguments -Wno-argument-mismatch: YES (cached)
Compiler for Fortran supports arguments -Wno-conversion: YES (cached)
Compiler for Fortran supports arguments -Wno-maybe-uninitialized: YES (cached)
Compiler for Fortran supports arguments -Wno-unused-dummy-argument: YES (cached)
Compiler for Fortran supports arguments -Wno-unused-label: YES (cached)
Compiler for Fortran supports arguments -Wno-unused-variable: YES (cached)
Compiler for Fortran supports arguments -Wno-tabs: YES (cached)
Checking if "Check atomic builtins without -latomic" links: YES 
Configuring __config__.py using configuration
Checking for function "open_memstream" : YES 
Configuring messagestream_config.h using configuration
Program _generate_pyx.py found: YES (/nix/store/xzjghvsg4fhr2vv6h4scihsdrgk4i76w-python3-3.12.9/bin/python3.12 /private/tmp/nix-build-python3.12-scipy-1.15.2.drv-0/source/scipy/special/_generate_pyx.py)
Program _generate_pyx.py found: YES (/nix/store/xzjghvsg4fhr2vv6h4scihsdrgk4i76w-python3-3.12.9/bin/python3.12 /private/tmp/nix-build-python3.12-scipy-1.15.2.drv-0/source/scipy/linalg/_generate_pyx.py)
Program ../_generate_sparsetools.py found: YES (/nix/store/xzjghvsg4fhr2vv6h4scihsdrgk4i76w-python3-3.12.9/bin/python3.12 /private/tmp/nix-build-python3.12-scipy-1.15.2.drv-0/source/scipy/sparse/sparsetools/../_generate_sparsetools.py)
Checking for size of "void*" : 8 
Compiler for Fortran supports arguments -w: YES 
Checking for size of "void*" : 8 

Executing subproject highs 

highs| Project name: highs
highs| Project version: 1.8.0
highs| C compiler for the host machine: clang (clang 19.1.7 "clang version 19.1.7")
highs| C linker for the host machine: clang ld64 954.16
highs| C++ compiler for the host machine: clang++ (clang 19.1.7 "clang version 19.1.7")
highs| C++ linker for the host machine: clang++ ld64 954.16
highs| C compiler for the build machine: cc (gcc 14.2.1 "gcc (GCC) 14.2.1 20250322")
highs| C linker for the build machine: cc ld64 954.16
highs| C++ compiler for the build machine: c++ (gcc 14.2.1 "g++ (GCC) 14.2.1 20250322")
highs| C++ linker for the build machine: c++ ld64 954.16
highs| Compiler for C++ supports arguments -Wno-invalid-offsetof: YES
highs| Compiler for C++ supports arguments -Wno-maybe-uninitialized: NO
highs| Compiler for C++ supports arguments -Wno-reorder: YES
highs| Compiler for C++ supports arguments -Wno-reorder-ctor: YES
highs| Compiler for C++ supports arguments -Wno-sometimes-uninitialized: YES
highs| Compiler for C++ supports arguments -Wno-unused-but-set-variable: YES (cached)
highs| Compiler for C++ supports arguments -Wno-unused-variable: YES (cached)
highs| Compiler for C++ supports arguments -Wno-use-after-free: NO
highs| Compiler for C++ supports arguments -Wno-comment: YES
highs| Compiler for C supports arguments -Wno-comment: YES
highs| Compiler for C supports arguments -Wno-invalid-offsetof: YES
highs| Compiler for C supports arguments -Wno-maybe-uninitialized: NO (cached)
highs| Compiler for C supports arguments -Wno-sometimes-uninitialized: YES
highs| Compiler for C supports arguments -Wno-unused-label: YES (cached)
highs| Compiler for C supports arguments -Wno-use-after-free: NO
highs| Compiler for C supports arguments -Wno-unused-but-set-variable: YES (cached)
highs| Compiler for C supports arguments -Wno-unused-variable: YES (cached)
highs| Compiler for C supports arguments -Wno-use-after-free: NO (cached)
highs| Dependency threads found: YES unknown (cached)
highs| Checking if "Check atomic builtins without -latomic" links: YES (cached)
highs| Dependency zlib skipped: feature use_zlib disabled
highs| Checking if "mm_pause check" compiles: NO
highs| Checking if "builtin_clz check" compiles: YES
highs| Configuring HConfig.h.meson.interim using configuration
highs| Build targets in project: 146
highs| Subproject highs finished.

Build targets in project: 196

scipy 1.15.2

  Subprojects
    highs       : YES

  User defined options
    Cross files : /nix/store/iw1bi3wncps1vf13wqqvs6y9pwh9jcqc-cross-file-scipy.conf
    Native files: /private/tmp/nix-build-python3.12-scipy-1.15.2.drv-0/source/.mesonpy-hllt405r/meson-python-native-file.ini
    b_ndebug    : if-release
    b_vscrt     : md
    blas        : blas
    buildtype   : release
    lapack      : lapack

Found ninja-1.12.1 at /nix/store/1mqiaq9bbflpyckiqj5714f6qxg8fbbx-ninja-1.12.1/bin/ninja
+ /nix/store/1mqiaq9bbflpyckiqj5714f6qxg8fbbx-ninja-1.12.1/bin/ninja

[0/1466] Scanning modules
[0/1466] Scanning modules
[0/1466] Scanning modules
[0/1466] Scanning modules
[0/1466] Scanning modules
[0/1466] Copying file scipy/optimize/cython_optimize/__init__.py
[0/1466] Scanning modules
[0/1466] Scanning modules
[0/1466] Scanning modules
[0/1466] Scanning modules
[1/1466] Copying file scipy/optimize/cython_optimize/__init__.py
[1/1466] Scanning modules
[2/1466] Scanning modules
[2/1466] Compiling C object scipy/lib_fortranobject.a.p/92cec5ff14c69566f69ac14407d9c1ca99676e27_.._.._f2py_src_fortranobject.c.o
[3/1466] Scanning modules
[3/1466] Compiling C object scipy/libdummy_g77_abi_wrappers.a.p/_build_utils_src_wrap_dummy_g77_abi.c.o
[4/1466] Scanning modules
[4/1466] Copying file scipy/__init__.py
[5/1466] Scanning modules
[5/1466] Copying file scipy/_lib/__init__.py
[6/1466] Scanning modules
[6/1466] Copying file scipy/_lib/_ccallback_c.pxd
[7/1466] Scanning modules
[7/1466] Copying file scipy/_lib/ccallback.pxd
[8/1466] Scanning modules
[8/1466] Copying file scipy/_lib/messagestream.pxd
[9/1466] Scanning modules
[9/1466] Copying file scipy/special/__init__.py
[10/1466] Copying file scipy/__init__.py
[10/1466] Copying file scipy/special/_agm.pxd
[11/1466] Copying file scipy/_lib/__init__.py
[11/1466] Copying file scipy/special/_boxcox.pxd
[12/1466] Copying file scipy/_lib/ccallback.pxd
[12/1466] Copying file scipy/special/_cdflib_wrappers.pxd
[13/1466] Copying file scipy/_lib/_ccallback_c.pxd
[13/1466] Copying file scipy/special/_complexstuff.pxd
[14/1466] Copying file scipy/_lib/messagestream.pxd
[14/1466] Copying file scipy/special/_convex_analysis.pxd
[15/1466] Copying file scipy/special/__init__.py
[15/1466] Copying file scipy/special/_cunity.pxd
[16/1466] Scanning modules
[16/1466] Copying file scipy/special/_ellip_harm.pxd
[17/1466] Copying file scipy/special/_agm.pxd
[17/1466] Copying file scipy/special/_ellip_harm_2.pxd
[18/1466] Scanning modules
[18/1466] Copying file scipy/special/_ellipk.pxd
[19/1466] Copying file scipy/special/_convex_analysis.pxd
[19/1466] Copying file scipy/special/_factorial.pxd
[20/1466] Copying file scipy/special/_cdflib_wrappers.pxd
[20/1466] Copying file scipy/special/_hyp0f1.pxd
[21/1466] Copying file scipy/special/_complexstuff.pxd
[21/1466] Copying file scipy/special/_hypergeometric.pxd
[22/1466] Copying file scipy/special/_boxcox.pxd
[22/1466] Copying file scipy/special/_legacy.pxd
[23/1466] Copying file scipy/special/_ellip_harm_2.pxd
[23/1466] Copying file scipy/special/_ndtri_exp.pxd
[24/1466] Copying file scipy/special/_cunity.pxd
[24/1466] Copying file scipy/special/_sici.pxd
[25/1466] Copying file scipy/special/_ellip_harm.pxd
[25/1466] Copying file scipy/special/_spence.pxd
[26/1466] Copying file scipy/special/_ellipk.pxd
[26/1466] Copying file scipy/special/_xlogy.pxd
[27/1466] Copying file scipy/special/_factorial.pxd
[27/1466] Copying file scipy/special/orthogonal_eval.pxd
[28/1466] Copying file scipy/special/_hyp0f1.pxd
[28/1466] Copying file scipy/special/sf_error.pxd
[29/1466] Copying file scipy/special/_hypergeometric.pxd
[29/1466] Copying file scipy/special/_ufuncs_extra_code.pxi
[30/1466] Copying file scipy/special/_legacy.pxd
[30/1466] Copying file scipy/special/_ufuncs_extra_code_common.pxi
[31/1466] Copying file scipy/special/_ndtri_exp.pxd
[31/1466] Compiling C object scipy/special/libsf_error_state.dylib.p/sf_error_state.c.o
[32/1466] Copying file scipy/special/_sici.pxd
[32/1466] Generating scipy/special/cython_special with a custom command
[33/1466] Copying file scipy/special/_spence.pxd
[33/1466] Copying file scipy/special/cython_special.pxd
[34/1466] Copying file scipy/special/_xlogy.pxd
[34/1466] Copying file scipy/special/__init__.pxd
[35/1466] Copying file scipy/special/orthogonal_eval.pxd
[35/1466] Copying file scipy/linalg/__init__.py
[36/1466] Copying file scipy/special/sf_error.pxd
[36/1466] Copying file scipy/linalg/_cythonized_array_utils.pxd
[37/1466] Copying file scipy/special/_ufuncs_extra_code.pxi
[37/1466] Copying file scipy/linalg/__init__.pxd
[38/1466] Copying file scipy/special/_ufuncs_extra_code_common.pxi
[38/1466] Generating scipy/linalg/cython_linalg with a custom command
[39/1466] Copying file scipy/special/cython_special.pxd
[39/1466] Generating scipy/linalg/_decomp_update with a custom command
[40/1466] Compiling C object scipy/special/libsf_error_state.dylib.p/sf_error_state.c.o
[40/1466] Generating scipy/sparse/_csparsetools_pyx with a custom command
[41/1466] Generating scipy/special/cython_special with a custom command
[41/1466] Copying file scipy/sparse/csgraph/parameters.pxi
[42/1466] Compiling C object scipy/libdummy_g77_abi_wrappers.a.p/_build_utils_src_wrap_dummy_g77_abi.c.o
[42/1466] Compiling Fortran object scipy/sparse/linalg/_propack/liblib__spropack.a.p/PROPACK_single_printstat.F.o
[43/1466] Copying file scipy/special/__init__.pxd
[43/1466] Compiling Fortran object scipy/sparse/linalg/_propack/liblib__spropack.a.p/PROPACK_single_sblasext.F.o
[44/1466] Copying file scipy/linalg/__init__.py
[44/1466] Compiling Fortran object scipy/sparse/linalg/_propack/liblib__spropack.a.p/PROPACK_single_sbsvd.F.o
[45/1466] Copying file scipy/linalg/_cythonized_array_utils.pxd
[45/1466] Compiling Fortran object scipy/sparse/linalg/_propack/liblib__spropack.a.p/PROPACK_single_sgemm_ovwr.F.o
[46/1466] Generating scipy/sparse/_csparsetools_pyx with a custom command
[46/1466] Compiling Fortran object scipy/sparse/linalg/_propack/liblib__spropack.a.p/PROPACK_single_sgetu0.F.o
[47/1466] Copying file scipy/linalg/__init__.pxd
[47/1466] Compiling Fortran object scipy/sparse/linalg/_propack/liblib__spropack.a.p/PROPACK_single_slanbpro.F.o
[48/1466] Generating scipy/linalg/_decomp_update with a custom command
[48/1466] Compiling Fortran object scipy/sparse/linalg/_propack/liblib__spropack.a.p/PROPACK_single_slansvd.F.o
[49/1466] Generating scipy/linalg/cython_linalg with a custom command
[49/1466] Compiling Fortran object scipy/sparse/linalg/_propack/liblib__spropack.a.p/PROPACK_single_slansvd_irl.F.o
[50/1466] Copying file scipy/sparse/csgraph/parameters.pxi
[50/1466] Compiling Fortran object scipy/sparse/linalg/_propack/liblib__spropack.a.p/PROPACK_single_sreorth.F.o
[51/1466] Compiling Fortran object scipy/sparse/linalg/_propack/liblib__spropack.a.p/PROPACK_single_printstat.F.o
[51/1466] Compiling Fortran object scipy/sparse/linalg/_propack/liblib__spropack.a.p/PROPACK_single_sritzvec.F.o
[52/1466] Compiling Fortran object scipy/sparse/linalg/_propack/liblib__spropack.a.p/PROPACK_single_sgetu0.F.o
[52/1466] Compiling Fortran object scipy/sparse/linalg/_propack/liblib__spropack.a.p/PROPACK_single_ssafescal.F.o
[53/1466] Compiling Fortran object scipy/sparse/linalg/_propack/liblib__spropack.a.p/PROPACK_single_sbsvd.F.o
[53/1466] Compiling Fortran object scipy/sparse/linalg/_propack/liblib__spropack.a.p/PROPACK_single_smgs.risc.F.o
[54/1466] Compiling Fortran object scipy/sparse/linalg/_propack/liblib__spropack.a.p/PROPACK_single_sgemm_ovwr.F.o
[54/1466] Generating from 'spropack.pyf'
[55/1466] Compiling C object scipy/lib_fortranobject.a.p/92cec5ff14c69566f69ac14407d9c1ca99676e27_.._.._f2py_src_fortranobject.c.o
[55/1466] Compiling Fortran object scipy/sparse/linalg/_propack/liblib__dpropack.a.p/PROPACK_double_dblasext.F.o
[56/1466] Compiling Fortran object scipy/sparse/linalg/_propack/liblib__spropack.a.p/PROPACK_single_ssafescal.F.o
[56/1466] Compiling Fortran object scipy/sparse/linalg/_propack/liblib__dpropack.a.p/PROPACK_double_dbsvd.F.o
[57/1466] Compiling Fortran object scipy/sparse/linalg/_propack/liblib__spropack.a.p/PROPACK_single_sritzvec.F.o
[57/1466] Compiling Fortran object scipy/sparse/linalg/_propack/liblib__dpropack.a.p/PROPACK_double_dgemm_ovwr.F.o
[58/1466] Compiling Fortran object scipy/sparse/linalg/_propack/liblib__spropack.a.p/PROPACK_single_sreorth.F.o
[58/1466] Compiling Fortran object scipy/sparse/linalg/_propack/liblib__dpropack.a.p/PROPACK_double_dgetu0.F.o
[59/1466] Compiling Fortran object scipy/sparse/linalg/_propack/liblib__spropack.a.p/PROPACK_single_sblasext.F.o
[59/1466] Compiling Fortran object scipy/sparse/linalg/_propack/liblib__dpropack.a.p/PROPACK_double_dlanbpro.F.o
[60/1466] Compiling Fortran object scipy/sparse/linalg/_propack/liblib__dpropack.a.p/PROPACK_double_dgetu0.F.o
[60/1466] Compiling Fortran object scipy/sparse/linalg/_propack/liblib__dpropack.a.p/PROPACK_double_dlansvd.F.o
[61/1466] Compiling Fortran object scipy/sparse/linalg/_propack/liblib__spropack.a.p/PROPACK_single_slansvd.F.o
[61/1466] Compiling Fortran object scipy/sparse/linalg/_propack/liblib__dpropack.a.p/PROPACK_double_dlansvd_irl.F.o
[62/1466] Compiling Fortran object scipy/sparse/linalg/_propack/liblib__dpropack.a.p/PROPACK_double_dgemm_ovwr.F.o
[62/1466] Compiling Fortran object scipy/sparse/linalg/_propack/liblib__dpropack.a.p/PROPACK_double_dreorth.F.o
[63/1466] Compiling Fortran object scipy/sparse/linalg/_propack/liblib__spropack.a.p/PROPACK_single_slansvd_irl.F.o
[63/1466] Compiling Fortran object scipy/sparse/linalg/_propack/liblib__dpropack.a.p/PROPACK_double_dritzvec.F.o
[64/1466] Compiling Fortran object scipy/sparse/linalg/_propack/liblib__spropack.a.p/PROPACK_single_smgs.risc.F.o
[64/1466] Compiling Fortran object scipy/sparse/linalg/_propack/liblib__dpropack.a.p/PROPACK_double_dsafescal.F.o
[65/1466] Compiling Fortran object scipy/sparse/linalg/_propack/liblib__dpropack.a.p/PROPACK_double_dbsvd.F.o
[65/1466] Compiling Fortran object scipy/sparse/linalg/_propack/liblib__dpropack.a.p/PROPACK_double_printstat.F.o
[66/1466] Compiling Fortran object scipy/sparse/linalg/_propack/liblib__dpropack.a.p/PROPACK_double_dlansvd.F.o
[66/1466] Compiling Fortran object scipy/sparse/linalg/_propack/liblib__dpropack.a.p/PROPACK_double_dmgs.risc.F.o
[67/1466] Compiling Fortran object scipy/sparse/linalg/_propack/liblib__dpropack.a.p/PROPACK_double_dreorth.F.o
[67/1466] Generating from 'dpropack.pyf'
[68/1466] Compiling Fortran object scipy/sparse/linalg/_propack/liblib__dpropack.a.p/PROPACK_double_dlansvd_irl.F.o
[68/1466] Compiling Fortran object scipy/sparse/linalg/_propack/liblib__cpropack.a.p/PROPACK_complex8_ccdotc.F.o
[69/1466] Compiling Fortran object scipy/sparse/linalg/_propack/liblib__dpropack.a.p/PROPACK_double_dritzvec.F.o
[69/1466] Compiling Fortran object scipy/sparse/linalg/_propack/liblib__cpropack.a.p/PROPACK_complex8_cblasext.F.o
[70/1466] Compiling Fortran object scipy/sparse/linalg/_propack/liblib__spropack.a.p/PROPACK_single_slanbpro.F.o
[70/1466] Compiling Fortran object scipy/sparse/linalg/_propack/liblib__cpropack.a.p/PROPACK_complex8_cgemm_ovwr.F.o
[71/1466] Compiling Fortran object scipy/sparse/linalg/_propack/liblib__dpropack.a.p/PROPACK_double_dblasext.F.o
[71/1466] Compiling Fortran object scipy/sparse/linalg/_propack/liblib__cpropack.a.p/PROPACK_complex8_cgetu0.F.o
[72/1466] Compiling Fortran object scipy/sparse/linalg/_propack/liblib__dpropack.a.p/PROPACK_double_dsafescal.F.o
[72/1466] Compiling Fortran object scipy/sparse/linalg/_propack/liblib__cpropack.a.p/PROPACK_complex8_clanbpro.F.o
[73/1466] Compiling Fortran object scipy/sparse/linalg/_propack/liblib__cpropack.a.p/PROPACK_complex8_ccdotc.F.o
[73/1466] Compiling Fortran object scipy/sparse/linalg/_propack/liblib__cpropack.a.p/PROPACK_complex8_clansvd.F.o
[74/1466] Compiling Fortran object scipy/sparse/linalg/_propack/liblib__cpropack.a.p/PROPACK_complex8_cgetu0.F.o
[74/1466] Compiling Fortran object scipy/sparse/linalg/_propack/liblib__cpropack.a.p/PROPACK_complex8_clansvd_irl.F.o
[75/1466] Compiling Fortran object scipy/sparse/linalg/_propack/liblib__dpropack.a.p/PROPACK_double_printstat.F.o
[75/1466] Compiling Fortran object scipy/sparse/linalg/_propack/liblib__cpropack.a.p/PROPACK_complex8_creorth.F.o
[76/1466] Compiling Fortran object scipy/sparse/linalg/_propack/liblib__dpropack.a.p/PROPACK_double_dmgs.risc.F.o
[76/1466] Compiling Fortran object scipy/sparse/linalg/_propack/liblib__cpropack.a.p/PROPACK_complex8_critzvec.F.o
[77/1466] Compiling Fortran object scipy/sparse/linalg/_propack/liblib__dpropack.a.p/PROPACK_double_dlanbpro.F.o
[77/1466] Compiling Fortran object scipy/sparse/linalg/_propack/liblib__cpropack.a.p/PROPACK_complex8_csafescal.F.o
[78/1466] Compiling Fortran object scipy/sparse/linalg/_propack/liblib__cpropack.a.p/PROPACK_complex8_clansvd.F.o
[78/1466] Compiling Fortran object scipy/sparse/linalg/_propack/liblib__cpropack.a.p/PROPACK_complex8_printstat.F.o
[79/1466] Compiling Fortran object scipy/sparse/linalg/_propack/liblib__cpropack.a.p/PROPACK_complex8_csafescal.F.o
[79/1466] Compiling Fortran object scipy/sparse/linalg/_propack/liblib__cpropack.a.p/PROPACK_complex8_sblasext.F.o
[80/1466] Compiling Fortran object scipy/sparse/linalg/_propack/liblib__cpropack.a.p/PROPACK_complex8_critzvec.F.o
[80/1466] Compiling Fortran object scipy/sparse/linalg/_propack/liblib__cpropack.a.p/PROPACK_complex8_sbsvd.F.o
[81/1466] Compiling Fortran object scipy/sparse/linalg/_propack/liblib__cpropack.a.p/PROPACK_complex8_creorth.F.o
[81/1466] Compiling Fortran object scipy/sparse/linalg/_propack/liblib__cpropack.a.p/PROPACK_complex8_sgemm_ovwr.F.o
[82/1466] Generating from 'spropack.pyf'
[82/1466] Compiling Fortran object scipy/sparse/linalg/_propack/liblib__cpropack.a.p/PROPACK_complex8_cmgs.risc.F.o
[83/1466] Compiling Fortran object scipy/sparse/linalg/_propack/liblib__cpropack.a.p/PROPACK_complex8_clansvd_irl.F.o
[83/1466] Generating from 'cpropack.pyf'
[84/1466] Compiling Fortran object scipy/sparse/linalg/_propack/liblib__cpropack.a.p/PROPACK_complex8_printstat.F.o
[84/1466] Compiling Fortran object scipy/sparse/linalg/_propack/liblib__zpropack.a.p/PROPACK_complex16_dblasext.F.o
[85/1466] Compiling Fortran object scipy/sparse/linalg/_propack/liblib__cpropack.a.p/PROPACK_complex8_sgemm_ovwr.F.o
[85/1466] Compiling Fortran object scipy/sparse/linalg/_propack/liblib__zpropack.a.p/PROPACK_complex16_dbsvd.F.o
[86/1466] Compiling Fortran object scipy/sparse/linalg/_propack/liblib__cpropack.a.p/PROPACK_complex8_cmgs.risc.F.o
[86/1466] Compiling Fortran object scipy/sparse/linalg/_propack/liblib__zpropack.a.p/PROPACK_complex16_dgemm_ovwr.F.o
[87/1466] Compiling Fortran object scipy/sparse/linalg/_propack/liblib__cpropack.a.p/PROPACK_complex8_clanbpro.F.o
[87/1466] Compiling Fortran object scipy/sparse/linalg/_propack/liblib__zpropack.a.p/PROPACK_complex16_printstat.F.o
[88/1466] Compiling Fortran object scipy/sparse/linalg/_propack/liblib__cpropack.a.p/PROPACK_complex8_sbsvd.F.o
[88/1466] Compiling Fortran object scipy/sparse/linalg/_propack/liblib__zpropack.a.p/PROPACK_complex16_zzdotc.f.o
[89/1466] Compiling Fortran object scipy/sparse/linalg/_propack/liblib__cpropack.a.p/PROPACK_complex8_sblasext.F.o
[89/1466] Compiling Fortran object scipy/sparse/linalg/_propack/liblib__zpropack.a.p/PROPACK_complex16_zblasext.F.o
[90/1466] Compiling Fortran object scipy/sparse/linalg/_propack/liblib__zpropack.a.p/PROPACK_complex16_dbsvd.F.o
[90/1466] Compiling Fortran object scipy/sparse/linalg/_propack/liblib__zpropack.a.p/PROPACK_complex16_zgemm_ovwr.F.o
[91/1466] Compiling Fortran object scipy/sparse/linalg/_propack/liblib__zpropack.a.p/PROPACK_complex16_zzdotc.f.o
[91/1466] Compiling Fortran object scipy/sparse/linalg/_propack/liblib__zpropack.a.p/PROPACK_complex16_zgetu0.F.o
[92/1466] Generating from 'dpropack.pyf'
[92/1466] Compiling Fortran object scipy/sparse/linalg/_propack/liblib__zpropack.a.p/PROPACK_complex16_zlanbpro.F.o
[93/1466] Compiling Fortran object scipy/sparse/linalg/_propack/liblib__cpropack.a.p/PROPACK_complex8_cblasext.F.o
[93/1466] Compiling Fortran object scipy/sparse/linalg/_propack/liblib__zpropack.a.p/PROPACK_complex16_zlansvd.F.o
[94/1466] Compiling Fortran object scipy/sparse/linalg/_propack/liblib__zpropack.a.p/PROPACK_complex16_printstat.F.o
[94/1466] Compiling Fortran object scipy/sparse/linalg/_propack/liblib__zpropack.a.p/PROPACK_complex16_zlansvd_irl.F.o
[95/1466] Compiling Fortran object scipy/sparse/linalg/_propack/liblib__zpropack.a.p/PROPACK_complex16_dgemm_ovwr.F.o
[95/1466] Compiling Fortran object scipy/sparse/linalg/_propack/liblib__zpropack.a.p/PROPACK_complex16_zreorth.F.o
[96/1466] Compiling Fortran object scipy/sparse/linalg/_propack/liblib__zpropack.a.p/PROPACK_complex16_zgetu0.F.o
[96/1466] Compiling Fortran object scipy/sparse/linalg/_propack/liblib__zpropack.a.p/PROPACK_complex16_zritzvec.F.o
[97/1466] Compiling Fortran object scipy/sparse/linalg/_propack/liblib__zpropack.a.p/PROPACK_complex16_dblasext.F.o
[97/1466] Compiling Fortran object scipy/sparse/linalg/_propack/liblib__zpropack.a.p/PROPACK_complex16_zsafescal.F.o
[98/1466] Compiling Fortran object scipy/sparse/linalg/_propack/liblib__zpropack.a.p/PROPACK_complex16_zlansvd.F.o
[98/1466] Compiling Fortran object scipy/sparse/linalg/_propack/liblib__zpropack.a.p/PROPACK_complex16_zmgs.risc.F.o
[99/1466] Compiling Fortran object scipy/sparse/linalg/_propack/liblib__zpropack.a.p/PROPACK_complex16_zsafescal.F.o
[99/1466] Generating from 'zpropack.pyf'
[100/1466] Compiling Fortran object scipy/sparse/linalg/_propack/liblib__cpropack.a.p/PROPACK_complex8_cgemm_ovwr.F.o
[100/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_ccdotc.f.o
[101/1466] Compiling Fortran object scipy/sparse/linalg/_propack/liblib__zpropack.a.p/PROPACK_complex16_zreorth.F.o
[101/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_cgetv0.f.o
[102/1466] Compiling Fortran object scipy/sparse/linalg/_propack/liblib__zpropack.a.p/PROPACK_complex16_zritzvec.F.o
[102/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_cnaitr.f.o
[103/1466] Compiling Fortran object scipy/sparse/linalg/_propack/liblib__zpropack.a.p/PROPACK_complex16_zlansvd_irl.F.o
[103/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_cnapps.f.o
[104/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_ccdotc.f.o
[104/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_cnaup2.f.o
[105/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_cgetv0.f.o
[105/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_cnaupd.f.o
[106/1466] Compiling Fortran object scipy/sparse/linalg/_propack/liblib__zpropack.a.p/PROPACK_complex16_zmgs.risc.F.o
[106/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_cneigh.f.o
[107/1466] Generating from 'cpropack.pyf'
[107/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_cneupd.f.o
[108/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_cnaupd.f.o
[108/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_cngets.f.o
[109/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_cneigh.f.o
[109/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_csortc.f.o
[110/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_cngets.f.o
[110/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_cstatn.f.o
[111/1466] Compiling Fortran object scipy/sparse/linalg/_propack/liblib__zpropack.a.p/PROPACK_complex16_zblasext.F.o
[111/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_dgetv0.f.o
[112/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_cnaitr.f.o
[112/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_dnaitr.f.o
[113/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_cnaup2.f.o
[113/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_dnapps.f.o
[114/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_cstatn.f.o
[114/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_dnaup2.f.o
[115/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_csortc.f.o
[115/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_dnaupd.f.o
[116/1466] Compiling Fortran object scipy/sparse/linalg/_propack/liblib__zpropack.a.p/PROPACK_complex16_zlanbpro.F.o
[116/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_dnconv.f.o
[117/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_dgetv0.f.o
[117/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_dneigh.f.o
[118/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_cnapps.f.o
[118/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_dneupd.f.o
[119/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_dnconv.f.o
[119/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_dngets.f.o
[120/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_dnaupd.f.o
[120/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_dsaitr.f.o
[121/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_cneupd.f.o
[121/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_dsapps.f.o
[122/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_dneigh.f.o
[122/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_dsaup2.f.o
[123/1466] Compiling Fortran object scipy/sparse/linalg/_propack/liblib__zpropack.a.p/PROPACK_complex16_zgemm_ovwr.F.o
[123/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_dsaupd.f.o
[124/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_dngets.f.o
[124/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_dsconv.f.o
[125/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_dnaup2.f.o
[125/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_dseigt.f.o
[126/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_dnaitr.f.o
[126/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_dsesrt.f.o
[127/1466] Generating from 'zpropack.pyf'
[127/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_dseupd.f.o
[128/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_dsconv.f.o
[128/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_dsgets.f.o
[129/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_dsaupd.f.o
[129/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_dsortc.f.o
[130/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_dnapps.f.o
[130/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_dsortr.f.o
[131/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_dsaitr.f.o
[131/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_dstatn.f.o
[132/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_dseigt.f.o
[132/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_dstats.f.o
[133/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_dsesrt.f.o
[133/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_dstqrb.f.o
[134/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_dstatn.f.o
[134/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_sgetv0.f.o
[135/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_dsgets.f.o
[135/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_snaitr.f.o
[136/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_dstats.f.o
[136/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_snapps.f.o
[137/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_dsaup2.f.o
[137/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_snaup2.f.o
[138/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_dsortr.f.o
[138/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_snaupd.f.o
[139/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_dsapps.f.o
[139/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_snconv.f.o
[140/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_dsortc.f.o
[140/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_sneigh.f.o
[141/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_snconv.f.o
[141/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_sneupd.f.o
[142/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_sgetv0.f.o
[142/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_sngets.f.o
[143/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_snaupd.f.o
[143/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_ssaitr.f.o
[144/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_sneigh.f.o
[144/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_ssapps.f.o
[145/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_dneupd.f.o
[145/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_ssaup2.f.o
[146/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_sngets.f.o
[146/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_ssaupd.f.o
[147/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_snaitr.f.o
[147/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_ssconv.f.o
[148/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_dstqrb.f.o
[148/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_sseigt.f.o
[149/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_snaup2.f.o
[149/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_ssesrt.f.o
[150/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_ssconv.f.o
[150/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_sseupd.f.o
[151/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_dseupd.f.o
[151/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_ssgets.f.o
[152/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_sseigt.f.o
[152/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_ssortc.f.o
[153/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_ssaupd.f.o
[153/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_ssortr.f.o
[154/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_ssesrt.f.o
[154/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_sstatn.f.o
[155/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_snapps.f.o
[155/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_sstats.f.o
[156/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_ssgets.f.o
[156/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_sstqrb.f.o
[157/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_ssortc.f.o
[157/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_zgetv0.f.o
[158/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_ssortr.f.o
[158/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_znaitr.f.o
[159/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_sstatn.f.o
[159/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_znapps.f.o
[160/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_sstats.f.o
[160/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_znaup2.f.o
[161/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_ssaitr.f.o
[161/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_znaupd.f.o
[162/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_ssapps.f.o
[162/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_zneigh.f.o
[163/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_ssaup2.f.o
[163/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_zneupd.f.o
[164/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_zneigh.f.o
[164/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_zngets.f.o
[165/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_zgetv0.f.o
[165/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_zsortc.f.o
[166/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_znaupd.f.o
[166/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_zstatn.f.o
[167/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_zngets.f.o
[167/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_zzdotc.f.o
[168/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_sneupd.f.o
[168/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_UTIL_cmout.f.o
[169/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_zstatn.f.o
[169/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_UTIL_cvout.f.o
[170/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_znaup2.f.o
[170/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_UTIL_dmout.f.o
[171/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_sseupd.f.o
[171/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_UTIL_dvout.f.o
[172/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_zsortc.f.o
[172/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_UTIL_icnteq.f.o
[173/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_sstqrb.f.o
[173/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_UTIL_icopy.f.o
[174/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_zzdotc.f.o
[174/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_UTIL_iset.f.o
[175/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_UTIL_icnteq.f.o
[175/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_UTIL_iswap.f.o
[176/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_znaitr.f.o
[176/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_UTIL_ivout.f.o
[177/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_UTIL_iset.f.o
[177/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_UTIL_second_NONE.f.o
[178/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_UTIL_icopy.f.o
[178/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_UTIL_smout.f.o
[179/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_znapps.f.o
[179/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_UTIL_svout.f.o
[180/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_UTIL_dvout.f.o
[180/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_UTIL_zmout.f.o
[181/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_UTIL_iswap.f.o
[181/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_UTIL_zvout.f.o
[182/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_UTIL_second_NONE.f.o
[182/1466] Generating scipy/sparse/linalg/_eigen/arpack/arpack_module with a custom command
[183/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_UTIL_cvout.f.o
[183/1466] Copying file scipy/stats/__init__.py
[184/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_UTIL_ivout.f.o
[184/1466] Copying file scipy/stats/_stats.pxd
[185/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_SRC_zneupd.f.o
[185/1466] Copying file scipy/stats/_biasedurn.pxd
[186/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_UTIL_svout.f.o
[186/1466] Generating from 'mvn.pyf'
[187/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_UTIL_dmout.f.o
[187/1466] Copying file scipy/stats/_unuran/__init__.py
[188/1466] Copying file scipy/stats/__init__.py
[188/1466] Copying file scipy/stats/_unuran/unuran.pxd
[189/1466] Copying file scipy/stats/_biasedurn.pxd
[189/1466] Generating from 'test_fortran.pyf'
[190/1466] Copying file scipy/stats/_stats.pxd
[190/1466] Generating from 'cobyla/cobyla.pyf'
[191/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_UTIL_smout.f.o
[191/1466] Generating from 'slsqp/slsqp.pyf'
[192/1466] Copying file scipy/stats/_unuran/__init__.py
[192/1466] Copying file scipy/optimize/__init__.py
[193/1466] Copying file scipy/stats/_unuran/unuran.pxd
[193/1466] Copying file scipy/optimize/cython_optimize.pxd
[194/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_UTIL_cmout.f.o
[194/1466] Copying file scipy/optimize/__init__.pxd
[195/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_UTIL_zvout.f.o
[195/1466] Copying file scipy/optimize/cython_optimize/c_zeros.pxd
[196/1466] Copying file scipy/optimize/cython_optimize.pxd
[196/1466] Copying file scipy/optimize/cython_optimize/_zeros.pxd
[197/1466] Copying file scipy/optimize/__init__.py
[197/1466] Generating scipy/optimize/cython_optimize/_zeros_pyx with a custom command
[198/1466] Copying file scipy/optimize/__init__.pxd
[198/1466] Generating subprojects/highs/src/HConfig.h with a custom command
[199/1466] Generating scipy/optimize/cython_optimize/_zeros_pyx with a custom command
[199/1466] Copying file scipy/spatial/_qhull.pxd
[200/1466] Copying file scipy/optimize/cython_optimize/c_zeros.pxd
[200/1466] Copying file scipy/spatial/setlist.pxd
[201/1466] Compiling Fortran object scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a.p/ARPACK_UTIL_zmout.f.o
[201/1466] Compiling Fortran object scipy/integrate/libmach_lib.a.p/mach_d1mach.f.o
[202/1466] Copying file scipy/optimize/cython_optimize/_zeros.pxd
[202/1466] Compiling Fortran object scipy/integrate/libmach_lib.a.p/mach_xerror.f.o
[203/1466] Copying file scipy/spatial/_qhull.pxd
[203/1466] Compiling Fortran object scipy/integrate/liblsoda_lib.a.p/odepack_blkdta000.f.o
[204/1466] Copying file scipy/spatial/setlist.pxd
[204/1466] Compiling Fortran object scipy/integrate/liblsoda_lib.a.p/odepack_bnorm.f.o
[205/1466] Generating subprojects/highs/src/HConfig.h with a custom command
[205/1466] Compiling Fortran object scipy/integrate/liblsoda_lib.a.p/odepack_cfode.f.o
[206/1466] Compiling Fortran object scipy/integrate/libmach_lib.a.p/mach_d1mach.f.o
[206/1466] Compiling Fortran object scipy/integrate/liblsoda_lib.a.p/odepack_ewset.f.o
[207/1466] Compiling Fortran object scipy/integrate/libmach_lib.a.p/mach_xerror.f.o
[207/1466] Compiling Fortran object scipy/integrate/liblsoda_lib.a.p/odepack_fnorm.f.o
[208/1466] Generating from 'mvn.pyf'
[208/1466] Compiling Fortran object scipy/integrate/liblsoda_lib.a.p/odepack_intdy.f.o
[209/1466] Compiling Fortran object scipy/integrate/liblsoda_lib.a.p/odepack_blkdta000.f.o
[209/1466] Compiling Fortran object scipy/integrate/liblsoda_lib.a.p/odepack_lsoda.f.o
[210/1466] Generating from 'cobyla/cobyla.pyf'
[210/1466] Compiling Fortran object scipy/integrate/liblsoda_lib.a.p/odepack_prja.f.o
[211/1466] Generating from 'test_fortran.pyf'
[211/1466] Compiling Fortran object scipy/integrate/liblsoda_lib.a.p/odepack_solsy.f.o
[212/1466] Generating from 'slsqp/slsqp.pyf'
[212/1466] Compiling Fortran object scipy/integrate/liblsoda_lib.a.p/odepack_srcma.f.o
[213/1466] Compiling Fortran object scipy/integrate/liblsoda_lib.a.p/odepack_cfode.f.o
[213/1466] Compiling Fortran object scipy/integrate/liblsoda_lib.a.p/odepack_stoda.f.o
[214/1466] Compiling Fortran object scipy/integrate/liblsoda_lib.a.p/odepack_ewset.f.o
[214/1466] Compiling Fortran object scipy/integrate/liblsoda_lib.a.p/odepack_vmnorm.f.o
[215/1466] Compiling Fortran object scipy/integrate/liblsoda_lib.a.p/odepack_bnorm.f.o
[215/1466] Compiling Fortran object scipy/integrate/liblsoda_lib.a.p/odepack_xerrwv.f.o
[216/1466] Compiling Fortran object scipy/integrate/liblsoda_lib.a.p/odepack_fnorm.f.o
[216/1466] Compiling Fortran object scipy/integrate/liblsoda_lib.a.p/odepack_xsetf.f.o
[217/1466] Compiling Fortran object scipy/integrate/liblsoda_lib.a.p/odepack_solsy.f.o
[217/1466] Compiling Fortran object scipy/integrate/liblsoda_lib.a.p/odepack_xsetun.f.o
[218/1466] Compiling Fortran object scipy/integrate/liblsoda_lib.a.p/odepack_intdy.f.o
[218/1466] Compiling Fortran object scipy/integrate/libvode_lib.a.p/odepack_vode.f.o
[219/1466] Compiling Fortran object scipy/integrate/liblsoda_lib.a.p/odepack_srcma.f.o
[219/1466] Compiling Fortran object scipy/integrate/libvode_lib.a.p/odepack_zvode.f.o
[220/1466] Compiling Fortran object scipy/integrate/liblsoda_lib.a.p/odepack_xerrwv.f.o
[220/1466] Compiling Fortran object scipy/integrate/libdop_lib.a.p/dop_dop853.f.o
[221/1466] Compiling Fortran object scipy/integrate/liblsoda_lib.a.p/odepack_vmnorm.f.o
[221/1466] Compiling Fortran object scipy/integrate/libdop_lib.a.p/dop_dopri5.f.o
[222/1466] Compiling Fortran object scipy/integrate/liblsoda_lib.a.p/odepack_xsetf.f.o
[222/1466] Generating from 'vode.pyf'
[223/1466] Compiling Fortran object scipy/integrate/liblsoda_lib.a.p/odepack_prja.f.o
[223/1466] Generating from 'lsoda.pyf'
[224/1466] Compiling Fortran object scipy/integrate/liblsoda_lib.a.p/odepack_xsetun.f.o
[224/1466] Generating from 'dop.pyf'
[225/1466] Generating scipy/sparse/linalg/_eigen/arpack/arpack_module with a custom command
[225/1466] Generating from 'tests/test_odeint_banded.pyf'
[226/1466] Compiling Fortran object scipy/integrate/liblsoda_lib.a.p/odepack_lsoda.f.o
[226/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_bispeu.f.o
[227/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_bispeu.f.o
[227/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_bispev.f.o
[228/1466] Generating from 'lsoda.pyf'
[228/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_clocur.f.o
[229/1466] Generating from 'dop.pyf'
[229/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_cocosp.f.o
[230/1466] Compiling Fortran object scipy/integrate/liblsoda_lib.a.p/odepack_stoda.f.o
[230/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_concon.f.o
[231/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_bispev.f.o
[231/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_concur.f.o
[232/1466] Generating from 'tests/test_odeint_banded.pyf'
[232/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_cualde.f.o
[233/1466] Generating from 'vode.pyf'
[233/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_curev.f.o
[234/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_cocosp.f.o
[234/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_curfit.f.o
[235/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_concon.f.o
[235/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_dblint.f.o
[236/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_cualde.f.o
[236/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_evapol.f.o
[237/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_concur.f.o
[237/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fourco.f.o
[238/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_clocur.f.o
[238/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fpader.f.o
[239/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_curev.f.o
[239/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fpadno.f.o
[240/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_dblint.f.o
[240/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fpadpo.f.o
[241/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_curfit.f.o
[241/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fpback.f.o
[242/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_evapol.f.o
[242/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fpbacp.f.o
[243/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fourco.f.o
[243/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fpbfout.f.o
[244/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fpadno.f.o
[244/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fpbisp.f.o
[245/1466] Compiling Fortran object scipy/integrate/libdop_lib.a.p/dop_dopri5.f.o
[245/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fpbspl.f.o
[246/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fpback.f.o
[246/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fpchec.f.o
[247/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fpader.f.o
[247/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fpched.f.o
[248/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fpadpo.f.o
[248/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fpchep.f.o
[249/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fpbspl.f.o
[249/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fpclos.f.o
[250/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fpbacp.f.o
[250/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fpcoco.f.o
[251/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fpbisp.f.o
[251/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fpcons.f.o
[252/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fpched.f.o
[252/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fpcosp.f.o
[253/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fpchep.f.o
[253/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fpcsin.f.o
[254/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fpchec.f.o
[254/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fpcurf.f.o
[255/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fpcsin.f.o
[255/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fpcuro.f.o
[256/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fpbfout.f.o
[256/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fpcyt1.f.o
[257/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fpcoco.f.o
[257/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fpcyt2.f.o
[258/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fpcuro.f.o
[258/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fpdeno.f.o
[259/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fpcyt1.f.o
[259/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fpdisc.f.o
[260/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fpcyt2.f.o
[260/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fpfrno.f.o
[261/1466] Compiling Fortran object scipy/integrate/libdop_lib.a.p/dop_dop853.f.o
[261/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fpgivs.f.o
[262/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fpdeno.f.o
[262/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fpgrdi.f.o
[263/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fpdisc.f.o
[263/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fpgrpa.f.o
[264/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fpfrno.f.o
[264/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fpgrre.f.o
[265/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fpgivs.f.o
[265/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fpgrsp.f.o
[266/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fpcurf.f.o
[266/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fpinst.f.o
[267/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fpinst.f.o
[267/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fpintb.f.o
[268/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fpcons.f.o
[268/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fpknot.f.o
[269/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fpcosp.f.o
[269/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fpopdi.f.o
[270/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fpknot.f.o
[270/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fpopsp.f.o
[271/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fpintb.f.o
[271/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fporde.f.o
[272/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fpopdi.f.o
[272/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fppara.f.o
[273/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fpgrre.f.o
[273/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fppasu.f.o
[274/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fpgrpa.f.o
[274/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fpperi.f.o
[275/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fpopsp.f.o
[275/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fppocu.f.o
[276/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fporde.f.o
[276/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fppogr.f.o
[277/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fpclos.f.o
[277/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fppola.f.o
[278/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fppocu.f.o
[278/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fprank.f.o
[279/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fppasu.f.o
[279/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fprati.f.o
[280/1466] Compiling Fortran object scipy/integrate/libvode_lib.a.p/odepack_vode.f.o
[280/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fpregr.f.o
[281/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fprati.f.o
[281/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fprota.f.o
[282/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fprota.f.o
[282/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fprppo.f.o
[283/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fppogr.f.o
[283/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fprpsp.f.o
[284/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fppara.f.o
[284/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fpseno.f.o
[285/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fprank.f.o
[285/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fpspgr.f.o
[286/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fprpsp.f.o
[286/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fpsphe.f.o
[287/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fprppo.f.o
[287/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fpsuev.f.o
[288/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fpregr.f.o
[288/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fpsurf.f.o
[289/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fpseno.f.o
[289/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fpsysy.f.o
[290/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fpgrdi.f.o
[290/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fptrnp.f.o
[291/1466] Compiling Fortran object scipy/integrate/libvode_lib.a.p/odepack_zvode.f.o
[291/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fptrpe.f.o
[292/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fpsuev.f.o
[292/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_insert.f.o
[293/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fpsysy.f.o
[293/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_parcur.f.o
[294/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fpperi.f.o
[294/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_parder.f.o
[295/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_insert.f.o
[295/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_pardeu.f.o
[296/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fptrnp.f.o
[296/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_parsur.f.o
[297/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_parcur.f.o
[297/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_percur.f.o
[298/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fpspgr.f.o
[298/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_pogrid.f.o
[299/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fpgrsp.f.o
[299/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_polar.f.o
[300/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_parder.f.o
[300/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_profil.f.o
[301/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_percur.f.o
[301/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_regrid.f.o
[302/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_parsur.f.o
[302/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_spalde.f.o
[303/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_pardeu.f.o
[303/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_spgrid.f.o
[304/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fptrpe.f.o
[304/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_sphere.f.o
[305/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_polar.f.o
[305/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_splder.f.o
[306/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_spalde.f.o
[306/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_splev.f.o
[307/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_profil.f.o
[307/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_splint.f.o
[308/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_pogrid.f.o
[308/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_sproot.f.o
[309/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_regrid.f.o
[309/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_surev.f.o
[310/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_surev.f.o
[310/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_surfit.f.o
[311/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_splint.f.o
[311/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_pardtc.f.o
[312/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_splev.f.o
[312/1466] Generating from 'src/dfitpack.pyf'
[313/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_sphere.f.o
[313/1466] Scanning modules
[314/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_splder.f.o
[314/1466] Linking static target scipy/lib_fortranobject.a
[315/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_spgrid.f.o
[315/1466] Linking static target scipy/libdummy_g77_abi_wrappers.a
[316/1466] Linking static target scipy/libdummy_g77_abi_wrappers.a
[316/1466] Generating 'scipy/_lib/_ccallback_c.cpython-312-darwin.so.p/_ccallback_c.c'
[317/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_sproot.f.o
[317/1466] Generating 'scipy/_lib/_test_deprecation_call.cpython-312-darwin.so.p/_test_deprecation_call.c'
[318/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_pardtc.f.o
[318/1466] Generating 'scipy/_lib/_test_deprecation_def.cpython-312-darwin.so.p/_test_deprecation_def.c'
[319/1466] Linking static target scipy/lib_fortranobject.a
[319/1466] Generating 'scipy/_lib/messagestream.cpython-312-darwin.so.p/messagestream.c'
[320/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_surfit.f.o
[320/1466] Linking target scipy/special/libsf_error_state.dylib
[321/1466] Scanning modules
[321/1466] Compiling C object scipy/special/libcdflib.a.p/cdflib.c.o
[322/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fpsurf.f.o
[322/1466] Generating 'scipy/special/_specfun.cpython-312-darwin.so.p/_specfun.cpp'
[323/1466] Linking target scipy/special/libsf_error_state.dylib
[323/1466] Generating 'scipy/special/_ufuncs.cpython-312-darwin.so.p/_ufuncs.c'
[324/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fppola.f.o
[324/1466] Generating 'scipy/special/_ufuncs_cxx.cpython-312-darwin.so.p/_ufuncs_cxx.cpp'
[325/1466] Compiling Fortran object scipy/interpolate/libfitpack_lib.a.p/fitpack_fpsphe.f.o
[325/1466] Generating 'scipy/special/_ellip_harm_2.cpython-312-darwin.so.p/_ellip_harm_2.c'
[326/1466] Generating 'scipy/_lib/_test_deprecation_def.cpython-312-darwin.so.p/_test_deprecation_def.c'
[326/1466] Generating 'scipy/special/cython_special.cpython-312-darwin.so.p/cython_special.c'
[327/1466] Generating 'scipy/_lib/_test_deprecation_call.cpython-312-darwin.so.p/_test_deprecation_call.c'
[327/1466] Generating 'scipy/special/_comb.cpython-312-darwin.so.p/_comb.c'
[328/1466] Generating 'scipy/_lib/_ccallback_c.cpython-312-darwin.so.p/_ccallback_c.c'
[328/1466] Generating 'scipy/special/_test_internal.cpython-312-darwin.so.p/_test_internal.c'
[329/1466] Compiling C object scipy/special/libcdflib.a.p/cdflib.c.o
[329/1466] Generating scipy/linalg/fblas_module with a custom command
[330/1466] Generating from 'src/dfitpack.pyf'
[330/1466] Generating scipy/linalg/flapack_module with a custom command
[331/1466] Generating 'scipy/special/_specfun.cpython-312-darwin.so.p/_specfun.cpp'
[331/1466] Generating 'scipy/linalg/_decomp_interpolative.cpython-312-darwin.so.p/_decomp_interpolative.c'
[332/1466] Generating 'scipy/_lib/messagestream.cpython-312-darwin.so.p/messagestream.c'
[332/1466] Generating 'scipy/linalg/_solve_toeplitz.cpython-312-darwin.so.p/_solve_toeplitz.c'
[333/1466] Generating 'scipy/special/_comb.cpython-312-darwin.so.p/_comb.c'
[333/1466] Generating 'scipy/linalg/_matfuncs_sqrtm_triu.cpython-312-darwin.so.p/_matfuncs_sqrtm_triu.c'
[334/1466] Generating 'scipy/special/_ufuncs_cxx.cpython-312-darwin.so.p/_ufuncs_cxx.cpp'
[334/1466] Generating 'scipy/linalg/cython_blas.cpython-312-darwin.so.p/cython_blas.c'
[335/1466] Generating 'scipy/special/_ellip_harm_2.cpython-312-darwin.so.p/_ellip_harm_2.c'
[335/1466] Generating 'scipy/linalg/cython_lapack.cpython-312-darwin.so.p/cython_lapack.c'
[336/1466] Generating 'scipy/special/_test_internal.cpython-312-darwin.so.p/_test_internal.c'
[336/1466] Generating 'scipy/linalg/_decomp_lu_cython.cpython-312-darwin.so.p/_decomp_lu_cython.c'
[337/1466] Generating 'scipy/linalg/_solve_toeplitz.cpython-312-darwin.so.p/_solve_toeplitz.c'
[337/1466] Generating 'scipy/linalg/_decomp_update.cpython-312-darwin.so.p/_decomp_update.c'
[338/1466] Generating 'scipy/linalg/_matfuncs_sqrtm_triu.cpython-312-darwin.so.p/_matfuncs_sqrtm_triu.c'
[338/1466] Generating 'scipy/linalg/_cythonized_array_utils.cpython-312-darwin.so.p/_cythonized_array_utils.c'
[339/1466] Generating 'scipy/linalg/cython_blas.cpython-312-darwin.so.p/cython_blas.c'
[339/1466] Generating 'scipy/linalg/_linalg_pythran.cpython-312-darwin.so.p/_linalg_pythran.cpp'
[340/1466] Generating scipy/linalg/fblas_module with a custom command
[340/1466] Generating 'scipy/sparse/_csparsetools.cpython-312-darwin.so.p/_csparsetools.c'
[341/1466] Generating 'scipy/special/_ufuncs.cpython-312-darwin.so.p/_ufuncs.c'
[341/1466] Generating scipy/sparse/sparsetools/_sparsetools_headers with a custom command
[342/1466] Generating scipy/sparse/sparsetools/_sparsetools_headers with a custom command
[342/1466] Generating 'scipy/sparse/csgraph/_flow.cpython-312-darwin.so.p/_flow.c'
[343/1466] Generating 'scipy/linalg/_decomp_lu_cython.cpython-312-darwin.so.p/_decomp_lu_cython.c'
[343/1466] Generating 'scipy/sparse/csgraph/_matching.cpython-312-darwin.so.p/_matching.c'
[344/1466] Generating 'scipy/linalg/_decomp_interpolative.cpython-312-darwin.so.p/_decomp_interpolative.c'
[344/1466] Generating 'scipy/sparse/csgraph/_min_spanning_tree.cpython-312-darwin.so.p/_min_spanning_tree.c'
[345/1466] Generating 'scipy/linalg/_linalg_pythran.cpython-312-darwin.so.p/_linalg_pythran.cpp'
[345/1466] Generating 'scipy/sparse/csgraph/_reordering.cpython-312-darwin.so.p/_reordering.c'
[346/1466] Generating 'scipy/sparse/csgraph/_flow.cpython-312-darwin.so.p/_flow.c'
[346/1466] Generating 'scipy/sparse/csgraph/_shortest_path.cpython-312-darwin.so.p/_shortest_path.c'
[347/1466] Generating 'scipy/sparse/_csparsetools.cpython-312-darwin.so.p/_csparsetools.c'
[347/1466] Generating 'scipy/sparse/csgraph/_tools.cpython-312-darwin.so.p/_tools.c'
[348/1466] Generating 'scipy/sparse/csgraph/_min_spanning_tree.cpython-312-darwin.so.p/_min_spanning_tree.c'
[348/1466] Generating 'scipy/sparse/csgraph/_traversal.cpython-312-darwin.so.p/_traversal.c'
[349/1466] Generating 'scipy/sparse/csgraph/_reordering.cpython-312-darwin.so.p/_reordering.c'
[349/1466] Linking static target scipy/sparse/linalg/_propack/liblib__spropack.a
[350/1466] Linking static target scipy/sparse/linalg/_propack/liblib__spropack.a
[350/1466] Scanning modules
[351/1466] Generating 'scipy/sparse/csgraph/_matching.cpython-312-darwin.so.p/_matching.c'
[351/1466] Linking static target scipy/sparse/linalg/_propack/liblib__dpropack.a
[352/1466] Linking static target scipy/sparse/linalg/_propack/liblib__dpropack.a
[352/1466] Scanning modules
[353/1466] Scanning modules
[353/1466] Linking static target scipy/sparse/linalg/_propack/liblib__cpropack.a
[354/1466] Linking static target scipy/sparse/linalg/_propack/liblib__cpropack.a
[354/1466] Scanning modules
[355/1466] Scanning modules
[355/1466] Linking static target scipy/sparse/linalg/_propack/liblib__zpropack.a
[356/1466] Scanning modules
[356/1466] Scanning modules
[357/1466] Linking static target scipy/sparse/linalg/_propack/liblib__zpropack.a
[357/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_ccolumn_bmod.c.o
[358/1466] Scanning modules
[358/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_ccolumn_dfs.c.o
[359/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_ccolumn_bmod.c.o
[359/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_ccopy_to_ucol.c.o
[360/1466] Generating 'scipy/linalg/_cythonized_array_utils.cpython-312-darwin.so.p/_cythonized_array_utils.c'
[360/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_cdiagonal.c.o
[361/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_ccopy_to_ucol.c.o
[361/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_cgscon.c.o
[362/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_ccolumn_dfs.c.o
[362/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_cgsequ.c.o
[363/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_cdiagonal.c.o
[363/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_cgsisx.c.o
[364/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_cgscon.c.o
[364/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_cgsitrf.c.o
[365/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_cgsequ.c.o
[365/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_cgsrfs.c.o
[366/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_cgsisx.c.o
[366/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_cgssv.c.o
[367/1466] Generating 'scipy/linalg/_decomp_update.cpython-312-darwin.so.p/_decomp_update.c'
[367/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_cgssvx.c.o
[368/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_cgsitrf.c.o
[368/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_cgstrf.c.o
[369/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_cgssv.c.o
[369/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_cgstrs.c.o
[370/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_cgsrfs.c.o
[370/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_clacon2.c.o
[371/1466] Generating 'scipy/sparse/csgraph/_tools.cpython-312-darwin.so.p/_tools.c'
[371/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_clangs.c.o
[372/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_cgssvx.c.o
[372/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_claqgs.c.o
[373/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_clacon2.c.o
[373/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_cldperm.c.o
[374/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_cgstrf.c.o
[374/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_cmemory.c.o
[375/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_cgstrs.c.o
[375/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_cmyblas2.c.o
[376/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_clangs.c.o
[376/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_colamd.c.o
[377/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_claqgs.c.o
[377/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_cpanel_bmod.c.o
[378/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_cldperm.c.o
[378/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_cpanel_dfs.c.o
[379/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_cmemory.c.o
[379/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_cpivotL.c.o
[380/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_cmyblas2.c.o
[380/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_cpivotgrowth.c.o
[381/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_cpanel_dfs.c.o
[381/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_cpruneL.c.o
[382/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_cpanel_bmod.c.o
[382/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_creadMM.c.o
[383/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_cpivotL.c.o
[383/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_creadhb.c.o
[384/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_cpivotgrowth.c.o
[384/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_creadrb.c.o
[385/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_cpruneL.c.o
[385/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_creadtriple.c.o
[386/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_colamd.c.o
[386/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_csnode_bmod.c.o
[387/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_creadMM.c.o
[387/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_csnode_dfs.c.o
[388/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_creadhb.c.o
[388/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_csp_blas2.c.o
[389/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_csnode_bmod.c.o
[389/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_csp_blas3.c.o
[390/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_creadtriple.c.o
[390/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_cutil.c.o
[391/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_csnode_dfs.c.o
[391/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_dGetDiagU.c.o
[392/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_creadrb.c.o
[392/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_dcolumn_bmod.c.o
[393/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_csp_blas3.c.o
[393/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_dcolumn_dfs.c.o
[394/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_dGetDiagU.c.o
[394/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_dcomplex.c.o
[395/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_cutil.c.o
[395/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_dcopy_to_ucol.c.o
[396/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_dcolumn_bmod.c.o
[396/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_ddiagonal.c.o
[397/1466] Generating 'scipy/special/cython_special.cpython-312-darwin.so.p/cython_special.c'
[397/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_dgscon.c.o
[398/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_csp_blas2.c.o
[398/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_dgsequ.c.o
[399/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_dcomplex.c.o
[399/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_dgsisx.c.o
[400/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_dcolumn_dfs.c.o
[400/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_dgsitrf.c.o
[401/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_dcopy_to_ucol.c.o
[401/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_dgsrfs.c.o
[402/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_ddiagonal.c.o
[402/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_dgssv.c.o
[403/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_dgscon.c.o
[403/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_dgssvx.c.o
[404/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_dgsequ.c.o
[404/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_dgstrf.c.o
[405/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_dgssv.c.o
[405/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_dgstrs.c.o
[406/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_dgsitrf.c.o
[406/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_dlacon2.c.o
[407/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_dgsisx.c.o
[407/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_dlangs.c.o
[408/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_dgsrfs.c.o
[408/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_dlaqgs.c.o
[409/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_dgssvx.c.o
[409/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_dldperm.c.o
[410/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_dgstrf.c.o
[410/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_dmach.c.o
[411/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_dlaqgs.c.o
[411/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_dmemory.c.o
[412/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_dlacon2.c.o
[412/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_dmyblas2.c.o
[413/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_dgstrs.c.o
[413/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_dpanel_bmod.c.o
[414/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_dlangs.c.o
[414/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_dpanel_dfs.c.o
[415/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_dmach.c.o
[415/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_dpivotL.c.o
[416/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_dldperm.c.o
[416/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_dpivotgrowth.c.o
[417/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_dpanel_dfs.c.o
[417/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_dpruneL.c.o
[418/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_dmyblas2.c.o
[418/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_dreadMM.c.o
[419/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_dpanel_bmod.c.o
[419/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_dreadhb.c.o
[420/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_dmemory.c.o
[420/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_dreadrb.c.o
[421/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_dpivotL.c.o
[421/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_dreadtriple.c.o
[422/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_dpivotgrowth.c.o
[422/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_dsnode_bmod.c.o
[423/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_dpruneL.c.o
[423/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_dsnode_dfs.c.o
[424/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_dreadMM.c.o
[424/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_dsp_blas2.c.o
[425/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_dreadtriple.c.o
[425/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_dsp_blas3.c.o
[426/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_dsnode_bmod.c.o
[426/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_dutil.c.o
[427/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_dreadhb.c.o
[427/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_dzsum1.c.o
[428/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_dreadrb.c.o
[428/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_get_perm_c.c.o
[429/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_dsnode_dfs.c.o
[429/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_heap_relax_snode.c.o
[430/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_dsp_blas3.c.o
[430/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_icmax1.c.o
[431/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_dzsum1.c.o
[431/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_ilu_ccolumn_dfs.c.o
[432/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_heap_relax_snode.c.o
[432/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_ilu_ccopy_to_ucol.c.o
[433/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_icmax1.c.o
[433/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_ilu_cdrop_row.c.o
[434/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_dsp_blas2.c.o
[434/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_ilu_cpanel_dfs.c.o
[435/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_ilu_ccolumn_dfs.c.o
[435/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_ilu_cpivotL.c.o
[436/1466] Generating 'scipy/sparse/csgraph/_shortest_path.cpython-312-darwin.so.p/_shortest_path.c'
[436/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_ilu_csnode_dfs.c.o
[437/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_dutil.c.o
[437/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_ilu_dcolumn_dfs.c.o
[438/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_ilu_ccopy_to_ucol.c.o
[438/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_ilu_dcopy_to_ucol.c.o
[439/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_ilu_cpanel_dfs.c.o
[439/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_ilu_ddrop_row.c.o
[440/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_get_perm_c.c.o
[440/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_ilu_dpanel_dfs.c.o
[441/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_ilu_csnode_dfs.c.o
[441/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_ilu_dpivotL.c.o
[442/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_ilu_cpivotL.c.o
[442/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_ilu_dsnode_dfs.c.o
[443/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_ilu_dpanel_dfs.c.o
[443/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_ilu_heap_relax_snode.c.o
[444/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_ilu_dcolumn_dfs.c.o
[444/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_ilu_relax_snode.c.o
[445/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_ilu_dcopy_to_ucol.c.o
[445/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_ilu_scolumn_dfs.c.o
[446/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_ilu_cdrop_row.c.o
[446/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_ilu_scopy_to_ucol.c.o
[447/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_ilu_ddrop_row.c.o
[447/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_ilu_sdrop_row.c.o
[448/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_ilu_dsnode_dfs.c.o
[448/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_ilu_spanel_dfs.c.o
[449/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_ilu_dpivotL.c.o
[449/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_ilu_spivotL.c.o
[450/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_ilu_heap_relax_snode.c.o
[450/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_ilu_ssnode_dfs.c.o
[451/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_ilu_relax_snode.c.o
[451/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_ilu_zcolumn_dfs.c.o
[452/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_ilu_scolumn_dfs.c.o
[452/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_ilu_zcopy_to_ucol.c.o
[453/1466] Generating 'scipy/sparse/csgraph/_traversal.cpython-312-darwin.so.p/_traversal.c'
[453/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_ilu_zdrop_row.c.o
[454/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_ilu_scopy_to_ucol.c.o
[454/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_ilu_zpanel_dfs.c.o
[455/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_ilu_spanel_dfs.c.o
[455/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_ilu_zpivotL.c.o
[456/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_ilu_ssnode_dfs.c.o
[456/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_ilu_zsnode_dfs.c.o
[457/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_ilu_zpanel_dfs.c.o
[457/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_input_error.c.o
[458/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_ilu_zcolumn_dfs.c.o
[458/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_izmax1.c.o
[459/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_ilu_spivotL.c.o
[459/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_mark_relax.c.o
[460/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_ilu_zcopy_to_ucol.c.o
[460/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_memory.c.o
[461/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_ilu_zsnode_dfs.c.o
[461/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_mmd.c.o
[462/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_ilu_zdrop_row.c.o
[462/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_qselect.c.o
[463/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_input_error.c.o
[463/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_relax_snode.c.o
[464/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_ilu_zpivotL.c.o
[464/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_scolumn_bmod.c.o
[465/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_ilu_sdrop_row.c.o
[465/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_scolumn_dfs.c.o
[466/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_izmax1.c.o
[466/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_scomplex.c.o
[467/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_mark_relax.c.o
[467/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_scopy_to_ucol.c.o
[468/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_memory.c.o
[468/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_scsum1.c.o
[469/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_relax_snode.c.o
[469/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_sdiagonal.c.o
[470/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_qselect.c.o
[470/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_sgscon.c.o
[471/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_scomplex.c.o
[471/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_sgsequ.c.o
[472/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_scsum1.c.o
[472/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_sgsisx.c.o
[473/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_scopy_to_ucol.c.o
[473/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_sgsitrf.c.o
[474/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_scolumn_dfs.c.o
[474/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_sgsrfs.c.o
[475/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_scolumn_bmod.c.o
[475/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_sgssv.c.o
[476/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_sdiagonal.c.o
[476/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_sgssvx.c.o
[477/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_sgscon.c.o
[477/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_sgstrf.c.o
[478/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_sgsequ.c.o
[478/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_sgstrs.c.o
[479/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_sgssv.c.o
[479/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_slacon2.c.o
[480/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_mmd.c.o
[480/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_slangs.c.o
[481/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_slacon2.c.o
[481/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_slaqgs.c.o
[482/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_slangs.c.o
[482/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_sldperm.c.o
[483/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_sgstrf.c.o
[483/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_smach.c.o
[484/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_sgsisx.c.o
[484/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_smemory.c.o
[485/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_sgsitrf.c.o
[485/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_smyblas2.c.o
[486/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_sgsrfs.c.o
[486/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_sp_coletree.c.o
[487/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_slaqgs.c.o
[487/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_sp_ienv.c.o
[488/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_smach.c.o
[488/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_sp_preorder.c.o
[489/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_sgstrs.c.o
[489/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_spanel_bmod.c.o
[490/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_sldperm.c.o
[490/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_spanel_dfs.c.o
[491/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_sgssvx.c.o
[491/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_spivotL.c.o
[492/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_sp_ienv.c.o
[492/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_spivotgrowth.c.o
[493/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_sp_preorder.c.o
[493/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_spruneL.c.o
[494/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_spanel_dfs.c.o
[494/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_sreadMM.c.o
[495/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_spivotL.c.o
[495/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_sreadhb.c.o
[496/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_sp_coletree.c.o
[496/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_sreadrb.c.o
[497/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_spivotgrowth.c.o
[497/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_sreadtriple.c.o
[498/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_smyblas2.c.o
[498/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_ssnode_bmod.c.o
[499/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_spruneL.c.o
[499/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_ssnode_dfs.c.o
[500/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_smemory.c.o
[500/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_ssp_blas2.c.o
[501/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_sreadMM.c.o
[501/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_ssp_blas3.c.o
[502/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_spanel_bmod.c.o
[502/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_superlu_timer.c.o
[503/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_ssnode_bmod.c.o
[503/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_sutil.c.o
[504/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_sreadtriple.c.o
[504/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_util.c.o
[505/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_ssnode_dfs.c.o
[505/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_zcolumn_bmod.c.o
[506/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_sreadhb.c.o
[506/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_zcolumn_dfs.c.o
[507/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_ssp_blas3.c.o
[507/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_zcopy_to_ucol.c.o
[508/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_superlu_timer.c.o
[508/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_zdiagonal.c.o
[509/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_sreadrb.c.o
[509/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_zgscon.c.o
[510/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_zcopy_to_ucol.c.o
[510/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_zgsequ.c.o
[511/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_zcolumn_dfs.c.o
[511/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_zgsisx.c.o
[512/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_zgscon.c.o
[512/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_zgsitrf.c.o
[513/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_zdiagonal.c.o
[513/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_zgsrfs.c.o
[514/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_ssp_blas2.c.o
[514/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_zgssv.c.o
[515/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_zcolumn_bmod.c.o
[515/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_zgssvx.c.o
[516/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_zgsequ.c.o
[516/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_zgstrf.c.o
[517/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_zgssv.c.o
[517/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_zgstrs.c.o
[518/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_util.c.o
[518/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_zlacon2.c.o
[519/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_sutil.c.o
[519/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_zlangs.c.o
[520/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_zgstrf.c.o
[520/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_zlaqgs.c.o
[521/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_zlacon2.c.o
[521/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_zldperm.c.o
[522/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_zgsisx.c.o
[522/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_zmemory.c.o
[523/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_zlangs.c.o
[523/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_zmyblas2.c.o
[524/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_zgssvx.c.o
[524/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_zpanel_bmod.c.o
[525/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_zgsitrf.c.o
[525/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_zpanel_dfs.c.o
[526/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_zgsrfs.c.o
[526/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_zpivotL.c.o
[527/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_zgstrs.c.o
[527/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_zpivotgrowth.c.o
[528/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_zlaqgs.c.o
[528/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_zpruneL.c.o
[529/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_zldperm.c.o
[529/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_zreadMM.c.o
[530/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_zpanel_dfs.c.o
[530/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_zreadhb.c.o
[531/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_zpivotgrowth.c.o
[531/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_zreadrb.c.o
[532/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_zpivotL.c.o
[532/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_zreadtriple.c.o
[533/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_zpruneL.c.o
[533/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_zsnode_bmod.c.o
[534/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_zreadMM.c.o
[534/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_zsnode_dfs.c.o
[535/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_zmyblas2.c.o
[535/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_zsp_blas2.c.o
[536/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_zpanel_bmod.c.o
[536/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_zsp_blas3.c.o
[537/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_zreadtriple.c.o
[537/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_zutil.c.o
[538/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_zsnode_bmod.c.o
[538/1466] Linking static target scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a
[539/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_zmemory.c.o
[539/1466] Scanning modules
[540/1466] Linking static target scipy/sparse/linalg/_eigen/arpack/libarpack_lib.a
[540/1466] Generating 'scipy/stats/_stats.cpython-312-darwin.so.p/_stats.c'
[541/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_zsp_blas3.c.o
[541/1466] Generating 'scipy/stats/_ansari_swilk_statistics.cpython-312-darwin.so.p/_ansari_swilk_statistics.c'
[542/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_zsnode_dfs.c.o
[542/1466] Scanning modules
[543/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_zreadhb.c.o
[543/1466] Generating 'scipy/stats/_sobol.cpython-312-darwin.so.p/_sobol.c'
[544/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_zreadrb.c.o
[544/1466] Generating 'scipy/stats/_qmc_cy.cpython-312-darwin.so.p/_qmc_cy.cpp'
[545/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_zsp_blas2.c.o
[545/1466] Generating 'scipy/stats/_biasedurn.cpython-312-darwin.so.p/_biasedurn.cpp'
[546/1466] Compiling C object scipy/sparse/linalg/_dsolve/libsuperlu_lib.a.p/SuperLU_SRC_zutil.c.o
[546/1466] Generating 'scipy/stats/_stats_pythran.cpython-312-darwin.so.p/_stats_pythran.cpp'
[547/1466] Scanning modules
[547/1466] Compiling C object scipy/stats/_levy_stable/lib_levyst.a.p/c_src_levyst.c.o
[548/1466] Scanning modules
[548/1466] Generating 'scipy/stats/_levy_stable/levyst.cpython-312-darwin.so.p/levyst.c'
[549/1466] Compiling C object scipy/stats/_levy_stable/lib_levyst.a.p/c_src_levyst.c.o
[549/1466] Generating 'scipy/stats/_unuran/unuran_wrapper.cpython-312-darwin.so.p/unuran_wrapper.c'
[550/1466] Generating 'scipy/stats/_levy_stable/levyst.cpython-312-darwin.so.p/levyst.c'
[550/1466] Generating 'scipy/stats/_rcont/rcont.cpython-312-darwin.so.p/rcont.c'
[551/1466] Generating 'scipy/linalg/cython_lapack.cpython-312-darwin.so.p/cython_lapack.c'
[551/1466] Scanning modules
[552/1466] Generating 'scipy/stats/_biasedurn.cpython-312-darwin.so.p/_biasedurn.cpp'
[552/1466] Generating 'scipy/io/matlab/_streams.cpython-312-darwin.so.p/_streams.c'
[553/1466] Scanning modules
[553/1466] Generating 'scipy/io/matlab/_mio_utils.cpython-312-darwin.so.p/_mio_utils.c'
[554/1466] Generating 'scipy/stats/_stats_pythran.cpython-312-darwin.so.p/_stats_pythran.cpp'
[554/1466] Generating 'scipy/io/matlab/_mio5_utils.cpython-312-darwin.so.p/_mio5_utils.c'
[555/1466] Generating 'scipy/stats/_qmc_cy.cpython-312-darwin.so.p/_qmc_cy.cpp'
[555/1466] Compiling C++ object scipy/optimize/librectangular_lsap.a.p/rectangular_lsap_rectangular_lsap.cpp.o
[556/1466] Generating 'scipy/stats/_ansari_swilk_statistics.cpython-312-darwin.so.p/_ansari_swilk_statistics.c'
[556/1466] Compiling C object scipy/optimize/librootfind.a.p/Zeros_bisect.c.o
[557/1466] Compiling C object scipy/optimize/librootfind.a.p/Zeros_bisect.c.o
[557/1466] Compiling C object scipy/optimize/librootfind.a.p/Zeros_brenth.c.o
[558/1466] Compiling C object scipy/optimize/librootfind.a.p/Zeros_brenth.c.o
[558/1466] Compiling C object scipy/optimize/librootfind.a.p/Zeros_brentq.c.o
[559/1466] Generating 'scipy/stats/_sobol.cpython-312-darwin.so.p/_sobol.c'
[559/1466] Compiling C object scipy/optimize/librootfind.a.p/Zeros_ridder.c.o
[560/1466] Compiling C object scipy/optimize/librootfind.a.p/Zeros_brentq.c.o
[560/1466] Generating 'scipy/optimize/_moduleTNC.cpython-312-darwin.so.p/_moduleTNC.c'
[561/1466] Compiling C object scipy/optimize/librootfind.a.p/Zeros_ridder.c.o
[561/1466] Scanning modules
[562/1466] Generating 'scipy/io/matlab/_mio_utils.cpython-312-darwin.so.p/_mio_utils.c'
[562/1466] Scanning modules
[563/1466] Scanning modules
[563/1466] Generating 'scipy/optimize/_group_columns.cpython-312-darwin.so.p/_group_columns.cpp'
[564/1466] Scanning modules
[564/1466] Generating 'scipy/optimize/_bglu_dense.cpython-312-darwin.so.p/_bglu_dense.c'
[565/1466] Generating 'scipy/stats/_rcont/rcont.cpython-312-darwin.so.p/rcont.c'
[565/1466] Generating 'scipy/optimize/_cython_nnls.cpython-312-darwin.so.p/_cython_nnls.c'
[566/1466] Generating 'scipy/io/matlab/_streams.cpython-312-darwin.so.p/_streams.c'
[566/1466] Generating 'scipy/optimize/_lsq/givens_elimination.cpython-312-darwin.so.p/givens_elimination.c'
[567/1466] Generating 'scipy/stats/_unuran/unuran_wrapper.cpython-312-darwin.so.p/unuran_wrapper.c'
[567/1466] Generating 'scipy/optimize/_trlib/_trlib.cpython-312-darwin.so.p/_trlib.c'
[568/1466] Generating 'scipy/optimize/_moduleTNC.cpython-312-darwin.so.p/_moduleTNC.c'
[568/1466] Generating 'scipy/optimize/cython_optimize/_zeros.cpython-312-darwin.so.p/_zeros.c'
[569/1466] Generating 'scipy/optimize/_group_columns.cpython-312-darwin.so.p/_group_columns.cpp'
[569/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_extern_filereaderlp_reader.cpp.o
[570/1466] Generating 'scipy/stats/_stats.cpython-312-darwin.so.p/_stats.c'
[570/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_interfaces_highs_c_api.cpp.o
[571/1466] Compiling C++ object scipy/optimize/librectangular_lsap.a.p/rectangular_lsap_rectangular_lsap.cpp.o
[571/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_io_Filereader.cpp.o
[572/1466] Generating 'scipy/io/matlab/_mio5_utils.cpython-312-darwin.so.p/_mio5_utils.c'
[572/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_io_FilereaderEms.cpp.o
[573/1466] Generating 'scipy/optimize/cython_optimize/_zeros.cpython-312-darwin.so.p/_zeros.c'
[573/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_io_FilereaderLp.cpp.o
[574/1466] Generating 'scipy/optimize/_bglu_dense.cpython-312-darwin.so.p/_bglu_dense.c'
[574/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_io_FilereaderMps.cpp.o
[575/1466] Generating 'scipy/optimize/_trlib/_trlib.cpython-312-darwin.so.p/_trlib.c'
[575/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_io_HMPSIO.cpp.o
[576/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_io_Filereader.cpp.o
[576/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_io_HMpsFF.cpp.o
[577/1466] Generating 'scipy/optimize/_cython_nnls.cpython-312-darwin.so.p/_cython_nnls.c'
[577/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_io_HighsIO.cpp.o
[578/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_io_FilereaderEms.cpp.o
[578/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_io_LoadOptions.cpp.o
[579/1466] Generating 'scipy/optimize/_lsq/givens_elimination.cpython-312-darwin.so.p/givens_elimination.c'
[579/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_IpxWrapper.cpp.o
[580/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_io_FilereaderMps.cpp.o
[580/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_lp_data_Highs.cpp.o
[581/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_interfaces_highs_c_api.cpp.o
[581/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_lp_data_HighsCallback.cpp.o
[582/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_io_HighsIO.cpp.o
[582/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_lp_data_HighsDebug.cpp.o
[583/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_extern_filereaderlp_reader.cpp.o
[583/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_lp_data_HighsIis.cpp.o
[584/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_io_FilereaderLp.cpp.o
[584/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_lp_data_HighsDeprecated.cpp.o
[585/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_io_LoadOptions.cpp.o
[585/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_lp_data_HighsInfo.cpp.o
[586/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_io_HMPSIO.cpp.o
[586/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_lp_data_HighsInfoDebug.cpp.o
[587/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_lp_data_HighsDebug.cpp.o
[587/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_lp_data_HighsInterface.cpp.o
[588/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_lp_data_HighsCallback.cpp.o
[588/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_lp_data_HighsLp.cpp.o
[589/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_IpxWrapper.cpp.o
[589/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_lp_data_HighsLpUtils.cpp.o
[590/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_io_HMpsFF.cpp.o
[590/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_lp_data_HighsModelUtils.cpp.o
[591/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_lp_data_HighsInfo.cpp.o
[591/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_lp_data_HighsOptions.cpp.o
[592/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_lp_data_HighsInfoDebug.cpp.o
[592/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_lp_data_HighsRanging.cpp.o
[593/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_lp_data_HighsDeprecated.cpp.o
[593/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_lp_data_HighsSolution.cpp.o
[594/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_lp_data_HighsIis.cpp.o
[594/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_lp_data_HighsSolutionDebug.cpp.o
[595/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_lp_data_HighsLp.cpp.o
[595/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_lp_data_HighsSolve.cpp.o
[596/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_lp_data_HighsOptions.cpp.o
[596/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_lp_data_HighsStatus.cpp.o
[597/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_lp_data_HighsStatus.cpp.o
[597/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_mip_HighsCliqueTable.cpp.o
[598/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_lp_data_HighsRanging.cpp.o
[598/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_mip_HighsConflictPool.cpp.o
[599/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_lp_data_HighsSolution.cpp.o
[599/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_mip_HighsCutGeneration.cpp.o
[600/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_lp_data_HighsModelUtils.cpp.o
[600/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_mip_HighsCutPool.cpp.o
[601/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_lp_data_HighsSolutionDebug.cpp.o
[601/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_mip_HighsDebugSol.cpp.o
[602/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_lp_data_HighsSolve.cpp.o
[602/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_mip_HighsDomain.cpp.o
[603/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_lp_data_HighsLpUtils.cpp.o
[603/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_mip_HighsDynamicRowMatrix.cpp.o
[604/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_lp_data_HighsInterface.cpp.o
[604/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_mip_HighsGFkSolve.cpp.o
[605/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_mip_HighsConflictPool.cpp.o
[605/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_mip_HighsImplications.cpp.o
[606/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_mip_HighsDynamicRowMatrix.cpp.o
[606/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_mip_HighsLpAggregator.cpp.o
[607/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_mip_HighsDebugSol.cpp.o
[607/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_mip_HighsLpRelaxation.cpp.o
[608/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_mip_HighsGFkSolve.cpp.o
[608/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_mip_HighsMipAnalysis.cpp.o
[609/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_lp_data_Highs.cpp.o
[609/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_mip_HighsMipSolver.cpp.o
[610/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_mip_HighsLpAggregator.cpp.o
[610/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_mip_HighsMipSolverData.cpp.o
[611/1466] Generating scipy/linalg/flapack_module with a custom command
[611/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_mip_HighsModkSeparator.cpp.o
[612/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_mip_HighsCutPool.cpp.o
[612/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_mip_HighsNodeQueue.cpp.o
[613/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_mip_HighsMipAnalysis.cpp.o
[613/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_mip_HighsObjectiveFunction.cpp.o
[614/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_mip_HighsCutGeneration.cpp.o
[614/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_mip_HighsPathSeparator.cpp.o
[615/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_mip_HighsImplications.cpp.o
[615/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_mip_HighsPrimalHeuristics.cpp.o
[616/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_mip_HighsDomain.cpp.o
[616/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_mip_HighsPseudocost.cpp.o
[617/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_mip_HighsLpRelaxation.cpp.o
[617/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_mip_HighsRedcostFixing.cpp.o
[618/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_mip_HighsObjectiveFunction.cpp.o
[618/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_mip_HighsSearch.cpp.o
[619/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_mip_HighsMipSolver.cpp.o
[619/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_mip_HighsSeparation.cpp.o
[620/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_mip_HighsNodeQueue.cpp.o
[620/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_mip_HighsSeparator.cpp.o
[621/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_mip_HighsCliqueTable.cpp.o
[621/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_mip_HighsTableauSeparator.cpp.o
[622/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_mip_HighsPathSeparator.cpp.o
[622/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_mip_HighsTransformedLp.cpp.o
[623/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_mip_HighsModkSeparator.cpp.o
[623/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_model_HighsHessian.cpp.o
[624/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_mip_HighsPseudocost.cpp.o
[624/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_model_HighsHessianUtils.cpp.o
[625/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_mip_HighsSeparator.cpp.o
[625/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_model_HighsModel.cpp.o
[626/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_mip_HighsRedcostFixing.cpp.o
[626/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_parallel_HighsTaskExecutor.cpp.o
[627/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_model_HighsHessian.cpp.o
[627/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_pdlp_CupdlpWrapper.cpp.o
[628/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_mip_HighsSeparation.cpp.o
[628/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_presolve_HPresolve.cpp.o
[629/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_mip_HighsMipSolverData.cpp.o
[629/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_presolve_HPresolveAnalysis.cpp.o
[630/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_model_HighsHessianUtils.cpp.o
[630/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_presolve_HighsPostsolveStack.cpp.o
[631/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_model_HighsModel.cpp.o
[631/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_presolve_HighsSymmetry.cpp.o
[632/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_parallel_HighsTaskExecutor.cpp.o
[632/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_presolve_ICrash.cpp.o
[633/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_mip_HighsTransformedLp.cpp.o
[633/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_presolve_ICrashUtil.cpp.o
[634/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_pdlp_CupdlpWrapper.cpp.o
[634/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_presolve_ICrashX.cpp.o
[635/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_presolve_HPresolveAnalysis.cpp.o
[635/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_presolve_PresolveComponent.cpp.o
[636/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_presolve_HighsPostsolveStack.cpp.o
[636/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_qpsolver_a_asm.cpp.o
[637/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_mip_HighsTableauSeparator.cpp.o
[637/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_qpsolver_a_quass.cpp.o
[638/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_mip_HighsSearch.cpp.o
[638/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_qpsolver_basis.cpp.o
[639/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_presolve_ICrash.cpp.o
[639/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_qpsolver_perturbation.cpp.o
[640/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_presolve_ICrashUtil.cpp.o
[640/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_qpsolver_quass.cpp.o
[641/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_mip_HighsPrimalHeuristics.cpp.o
[641/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_qpsolver_ratiotest.cpp.o
[642/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_presolve_ICrashX.cpp.o
[642/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_qpsolver_scaling.cpp.o
[643/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_qpsolver_perturbation.cpp.o
[643/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_simplex_HEkk.cpp.o
[644/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_qpsolver_a_asm.cpp.o
[644/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_simplex_HEkkControl.cpp.o
[645/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_presolve_PresolveComponent.cpp.o
[645/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_simplex_HEkkDebug.cpp.o
[646/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_qpsolver_ratiotest.cpp.o
[646/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_simplex_HEkkDual.cpp.o
[647/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_qpsolver_basis.cpp.o
[647/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_simplex_HEkkDualMulti.cpp.o
[648/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_qpsolver_scaling.cpp.o
[648/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_simplex_HEkkDualRHS.cpp.o
[649/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_simplex_HEkkControl.cpp.o
[649/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_simplex_HEkkDualRow.cpp.o
[650/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_qpsolver_a_quass.cpp.o
[650/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_simplex_HEkkInterface.cpp.o
[651/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_simplex_HEkkDebug.cpp.o
[651/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_simplex_HEkkPrimal.cpp.o
[652/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_qpsolver_quass.cpp.o
[652/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_simplex_HSimplex.cpp.o
[653/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_simplex_HEkkDualRHS.cpp.o
[653/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_simplex_HSimplexDebug.cpp.o
[654/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_simplex_HEkkInterface.cpp.o
[654/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_simplex_HSimplexNla.cpp.o
[655/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_simplex_HEkkDual.cpp.o
[655/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_simplex_HSimplexNlaDebug.cpp.o
[656/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_simplex_HEkkDualMulti.cpp.o
[656/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_simplex_HSimplexNlaFreeze.cpp.o
[657/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_simplex_HEkkDualRow.cpp.o
[657/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_simplex_HSimplexNlaProductForm.cpp.o
[658/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_simplex_HSimplex.cpp.o
[658/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_simplex_HSimplexReport.cpp.o
[659/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_presolve_HighsSymmetry.cpp.o
[659/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_simplex_HighsSimplexAnalysis.cpp.o
[660/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_simplex_HEkk.cpp.o
[660/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_test_DevKkt.cpp.o
[661/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_simplex_HSimplexDebug.cpp.o
[661/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_test_KktCh2.cpp.o
[662/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_simplex_HSimplexNlaDebug.cpp.o
[662/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_util_HFactor.cpp.o
[663/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_simplex_HSimplexReport.cpp.o
[663/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_util_HFactorDebug.cpp.o
[664/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_simplex_HSimplexNlaFreeze.cpp.o
[664/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_util_HFactorExtend.cpp.o
[665/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_simplex_HSimplexNlaProductForm.cpp.o
[665/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_util_HFactorRefactor.cpp.o
[666/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_simplex_HEkkPrimal.cpp.o
[666/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_util_HFactorUtils.cpp.o
[667/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_test_DevKkt.cpp.o
[667/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_util_HSet.cpp.o
[668/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_simplex_HSimplexNla.cpp.o
[668/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_util_HVectorBase.cpp.o
[669/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_util_HFactorDebug.cpp.o
[669/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_util_HighsHash.cpp.o
[670/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_test_KktCh2.cpp.o
[670/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_util_HighsLinearSumBounds.cpp.o
[671/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_simplex_HighsSimplexAnalysis.cpp.o
[671/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_util_HighsMatrixPic.cpp.o
[672/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_util_HFactorUtils.cpp.o
[672/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_util_HighsMatrixUtils.cpp.o
[673/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_util_HSet.cpp.o
[673/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_util_HighsSort.cpp.o
[674/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_util_HFactorExtend.cpp.o
[674/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_util_HighsSparseMatrix.cpp.o
[675/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_util_HFactorRefactor.cpp.o
[675/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_util_HighsUtils.cpp.o
[676/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_util_HVectorBase.cpp.o
[676/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_util_stringutil.cpp.o
[677/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_util_HighsHash.cpp.o
[677/1466] Compiling C object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_pdlp_cupdlp_cupdlp_cs.c.o
[678/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_util_HighsLinearSumBounds.cpp.o
[678/1466] Compiling C object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_pdlp_cupdlp_cupdlp_linalg.c.o
[679/1466] Compiling C object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_pdlp_cupdlp_cupdlp_cs.c.o
[679/1466] Compiling C object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_pdlp_cupdlp_cupdlp_proj.c.o
[680/1466] Compiling C object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_pdlp_cupdlp_cupdlp_proj.c.o
[680/1466] Compiling C object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_pdlp_cupdlp_cupdlp_restart.c.o
[681/1466] Compiling C object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_pdlp_cupdlp_cupdlp_restart.c.o
[681/1466] Compiling C object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_pdlp_cupdlp_cupdlp_scaling_cuda.c.o
[682/1466] Compiling C object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_pdlp_cupdlp_cupdlp_linalg.c.o
[682/1466] Compiling C object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_pdlp_cupdlp_cupdlp_solver.c.o
[683/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_util_HighsSort.cpp.o
[683/1466] Compiling C object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_pdlp_cupdlp_cupdlp_step.c.o
[684/1466] Compiling C object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_pdlp_cupdlp_cupdlp_scaling_cuda.c.o
[684/1466] Compiling C object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_pdlp_cupdlp_cupdlp_utils.c.o
[685/1466] Compiling C object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_pdlp_cupdlp_cupdlp_solver.c.o
[685/1466] Compiling C object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_basiclu_basiclu_factorize.c.o
[686/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_util_HighsMatrixPic.cpp.o
[686/1466] Compiling C object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_basiclu_basiclu_get_factors.c.o
[687/1466] Compiling C object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_pdlp_cupdlp_cupdlp_step.c.o
[687/1466] Compiling C object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_basiclu_basiclu_initialize.c.o
[688/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_util_stringutil.cpp.o
[688/1466] Compiling C object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_basiclu_basiclu_object.c.o
[689/1466] Compiling C object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_basiclu_basiclu_factorize.c.o
[689/1466] Compiling C object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_basiclu_basiclu_solve_dense.c.o
[690/1466] Compiling C object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_basiclu_basiclu_initialize.c.o
[690/1466] Compiling C object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_basiclu_basiclu_solve_for_update.c.o
[691/1466] Compiling C object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_basiclu_basiclu_get_factors.c.o
[691/1466] Compiling C object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_basiclu_basiclu_solve_sparse.c.o
[692/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_presolve_HPresolve.cpp.o
[692/1466] Compiling C object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_basiclu_basiclu_update.c.o
[693/1466] Compiling C object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_basiclu_basiclu_object.c.o
[693/1466] Compiling C object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_basiclu_lu_build_factors.c.o
[694/1466] Compiling C object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_basiclu_basiclu_solve_dense.c.o
[694/1466] Compiling C object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_basiclu_lu_condest.c.o
[695/1466] Compiling C object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_pdlp_cupdlp_cupdlp_utils.c.o
[695/1466] Compiling C object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_basiclu_lu_dfs.c.o
[696/1466] Compiling C object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_basiclu_basiclu_solve_for_update.c.o
[696/1466] Compiling C object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_basiclu_lu_factorize_bump.c.o
[697/1466] Compiling C object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_basiclu_basiclu_solve_sparse.c.o
[697/1466] Compiling C object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_basiclu_lu_file.c.o
[698/1466] Compiling C object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_basiclu_basiclu_update.c.o
[698/1466] Compiling C object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_basiclu_lu_garbage_perm.c.o
[699/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_util_HighsMatrixUtils.cpp.o
[699/1466] Compiling C object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_basiclu_lu_initialize.c.o
[700/1466] Compiling C object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_basiclu_lu_condest.c.o
[700/1466] Compiling C object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_basiclu_lu_internal.c.o
[701/1466] Compiling C object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_basiclu_lu_dfs.c.o
[701/1466] Compiling C object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_basiclu_lu_markowitz.c.o
[702/1466] Compiling C object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_basiclu_lu_build_factors.c.o
[702/1466] Compiling C object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_basiclu_lu_matrix_norm.c.o
[703/1466] Compiling C object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_basiclu_lu_factorize_bump.c.o
[703/1466] Compiling C object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_basiclu_lu_pivot.c.o
[704/1466] Compiling C object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_basiclu_lu_garbage_perm.c.o
[704/1466] Compiling C object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_basiclu_lu_residual_test.c.o
[705/1466] Compiling C object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_basiclu_lu_initialize.c.o
[705/1466] Compiling C object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_basiclu_lu_setup_bump.c.o
[706/1466] Compiling C object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_basiclu_lu_file.c.o
[706/1466] Compiling C object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_basiclu_lu_singletons.c.o
[707/1466] Compiling C object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_basiclu_lu_markowitz.c.o
[707/1466] Compiling C object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_basiclu_lu_solve_dense.c.o
[708/1466] Compiling C object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_basiclu_lu_matrix_norm.c.o
[708/1466] Compiling C object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_basiclu_lu_solve_for_update.c.o
[709/1466] Compiling C object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_basiclu_lu_internal.c.o
[709/1466] Compiling C object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_basiclu_lu_solve_sparse.c.o
[710/1466] Compiling C object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_basiclu_lu_solve_dense.c.o
[710/1466] Compiling C object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_basiclu_lu_solve_symbolic.c.o
[711/1466] Compiling C object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_basiclu_lu_setup_bump.c.o
[711/1466] Compiling C object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_basiclu_lu_solve_triangular.c.o
[712/1466] Compiling C object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_basiclu_lu_residual_test.c.o
[712/1466] Compiling C object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_basiclu_lu_update.c.o
[713/1466] Compiling C object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_basiclu_lu_singletons.c.o
[713/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_ipx_basiclu_kernel.cc.o
[714/1466] Compiling C object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_basiclu_lu_solve_sparse.c.o
[714/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_ipx_basiclu_wrapper.cc.o
[715/1466] Compiling C object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_basiclu_lu_solve_for_update.c.o
[715/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_ipx_basis.cc.o
[716/1466] Compiling C object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_basiclu_lu_solve_symbolic.c.o
[716/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_ipx_conjugate_residuals.cc.o
[717/1466] Compiling C object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_basiclu_lu_solve_triangular.c.o
[717/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_ipx_control.cc.o
[718/1466] Compiling C object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_basiclu_lu_update.c.o
[718/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_ipx_crossover.cc.o
[719/1466] Compiling C object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_basiclu_lu_pivot.c.o
[719/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_ipx_diagonal_precond.cc.o
[720/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_util_HFactor.cpp.o
[720/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_ipx_forrest_tomlin.cc.o
[721/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_util_HighsUtils.cpp.o
[721/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_ipx_guess_basis.cc.o
[722/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_util_HighsSparseMatrix.cpp.o
[722/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_ipx_indexed_vector.cc.o
[723/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_ipx_basiclu_kernel.cc.o
[723/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_ipx_info.cc.o
[724/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_ipx_basiclu_wrapper.cc.o
[724/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_ipx_ipm.cc.o
[725/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_ipx_diagonal_precond.cc.o
[725/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_ipx_ipx_c.cc.o
[726/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_ipx_conjugate_residuals.cc.o
[726/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_ipx_iterate.cc.o
[727/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_ipx_control.cc.o
[727/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_ipx_kkt_solver.cc.o
[728/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_ipx_forrest_tomlin.cc.o
[728/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_ipx_kkt_solver_basis.cc.o
[729/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_ipx_crossover.cc.o
[729/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_ipx_kkt_solver_diag.cc.o
[730/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_ipx_indexed_vector.cc.o
[730/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_ipx_linear_operator.cc.o
[731/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_ipx_basis.cc.o
[731/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_ipx_lp_solver.cc.o
[732/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_ipx_guess_basis.cc.o
[732/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_ipx_lu_factorization.cc.o
[733/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_ipx_info.cc.o
[733/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_ipx_lu_update.cc.o
[734/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_ipx_ipx_c.cc.o
[734/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_ipx_maxvolume.cc.o
[735/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_ipx_linear_operator.cc.o
[735/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_ipx_model.cc.o
[736/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_ipx_kkt_solver.cc.o
[736/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_ipx_normal_matrix.cc.o
[737/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_ipx_ipm.cc.o
[737/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_ipx_sparse_matrix.cc.o
[738/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_ipx_kkt_solver_diag.cc.o
[738/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_ipx_sparse_utils.cc.o
[739/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_ipx_iterate.cc.o
[739/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_ipx_splitted_normal_matrix.cc.o
[740/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_ipx_kkt_solver_basis.cc.o
[740/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_ipx_starting_basis.cc.o
[741/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_ipx_lu_factorization.cc.o
[741/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_ipx_symbolic_invert.cc.o
[742/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_ipx_lu_update.cc.o
[742/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_ipx_timer.cc.o
[743/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_ipx_lp_solver.cc.o
[743/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_ipx_utils.cc.o
[744/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_ipx_sparse_utils.cc.o
[744/1466] Generating 'scipy/spatial/_qhull.cpython-312-darwin.so.p/_qhull.c'
[745/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_ipx_normal_matrix.cc.o
[745/1466] Generating 'scipy/spatial/_ckdtree.cpython-312-darwin.so.p/_ckdtree.cpp'
[746/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_ipx_maxvolume.cc.o
[746/1466] Generating 'scipy/spatial/_voronoi.cpython-312-darwin.so.p/_voronoi.c'
[747/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_ipx_timer.cc.o
[747/1466] Generating 'scipy/spatial/_hausdorff.cpython-312-darwin.so.p/_hausdorff.c'
[748/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_ipx_splitted_normal_matrix.cc.o
[748/1466] Generating 'scipy/spatial/transform/_rotation.cpython-312-darwin.so.p/_rotation.c'
[749/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_ipx_sparse_matrix.cc.o
[749/1466] Generating 'scipy/cluster/_hierarchy.cpython-312-darwin.so.p/_hierarchy.c'
[750/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_ipx_starting_basis.cc.o
[750/1466] Generating 'scipy/cluster/_optimal_leaf_ordering.cpython-312-darwin.so.p/_optimal_leaf_ordering.c'
[751/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_ipx_utils.cc.o
[751/1466] Generating 'scipy/cluster/_vq.cpython-312-darwin.so.p/_vq.c'
[752/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_ipx_symbolic_invert.cc.o
[752/1466] Generating 'scipy/fftpack/convolve.cpython-312-darwin.so.p/convolve.c'
[753/1466] Generating 'scipy/spatial/_voronoi.cpython-312-darwin.so.p/_voronoi.c'
[753/1466] Linking static target scipy/integrate/libmach_lib.a
[754/1466] Linking static target scipy/integrate/libmach_lib.a
[754/1466] Linking static target scipy/integrate/liblsoda_lib.a
[755/1466] Linking static target scipy/integrate/liblsoda_lib.a
[755/1466] Linking static target scipy/integrate/libvode_lib.a
[756/1466] Linking static target scipy/integrate/libvode_lib.a
[756/1466] Linking static target scipy/integrate/libdop_lib.a
[757/1466] Compiling C++ object scipy/optimize/_highspy/libhighs.a.p/.._.._.._subprojects_highs_src_ipm_ipx_model.cc.o
[757/1466] Scanning modules
[758/1466] Generating 'scipy/spatial/_hausdorff.cpython-312-darwin.so.p/_hausdorff.c'
[758/1466] Scanning modules
[759/1466] Linking static target scipy/integrate/libdop_lib.a
[759/1466] Scanning modules
[760/1466] Scanning modules
[760/1466] Scanning modules
[761/1466] Scanning modules
[761/1466] Generating 'scipy/signal/_sigtools.cpython-312-darwin.so.p/_correlate_nd.c'
[762/1466] Scanning modules
[762/1466] Generating 'scipy/signal/_sigtools.cpython-312-darwin.so.p/_lfilter.c'
[763/1466] Generating 'scipy/signal/_sigtools.cpython-312-darwin.so.p/_correlate_nd.c'
[763/1466] Generating 'scipy/signal/_max_len_seq_inner.cpython-312-darwin.so.p/_max_len_seq_inner.cpp'
[764/1466] Generating 'scipy/signal/_sigtools.cpython-312-darwin.so.p/_lfilter.c'
[764/1466] Generating 'scipy/signal/_peak_finding_utils.cpython-312-darwin.so.p/_peak_finding_utils.c'
[765/1466] Scanning modules
[765/1466] Generating 'scipy/signal/_sosfilt.cpython-312-darwin.so.p/_sosfilt.c'
[766/1466] Generating 'scipy/cluster/_vq.cpython-312-darwin.so.p/_vq.c'
[766/1466] Generating 'scipy/signal/_upfirdn_apply.cpython-312-darwin.so.p/_upfirdn_apply.c'
[767/1466] Generating 'scipy/spatial/_ckdtree.cpython-312-darwin.so.p/_ckdtree.cpp'
[767/1466] Linking static target scipy/interpolate/libfitpack_lib.a
[768/1466] Generating 'scipy/cluster/_optimal_leaf_ordering.cpython-312-darwin.so.p/_optimal_leaf_ordering.c'
[768/1466] Generating 'scipy/interpolate/_interpnd.cpython-312-darwin.so.p/_interpnd.c'
[769/1466] Linking static target scipy/interpolate/libfitpack_lib.a
[769/1466] Generating 'scipy/interpolate/_ppoly.cpython-312-darwin.so.p/_ppoly.c'
[770/1466] Generating 'scipy/signal/_max_len_seq_inner.cpython-312-darwin.so.p/_max_len_seq_inner.cpp'
[770/1466] Generating 'scipy/interpolate/_rgi_cython.cpython-312-darwin.so.p/_rgi_cython.c'
[771/1466] Generating 'scipy/cluster/_hierarchy.cpython-312-darwin.so.p/_hierarchy.c'
[771/1466] Compiling C++ object scipy/interpolate/lib__fitpack.a.p/src___fitpack.cc.o
[772/1466] Generating 'scipy/fftpack/convolve.cpython-312-darwin.so.p/convolve.c'
[772/1466] Generating 'scipy/interpolate/_bspl.cpython-312-darwin.so.p/_bspl.cpp'
[773/1466] Generating 'scipy/spatial/transform/_rotation.cpython-312-darwin.so.p/_rotation.c'
performance hint: /private/tmp/nix-build-python3.12-scipy-1.15.2.drv-0/source/scipy/spatial/transform/_rotation.pyx:1161:34: Index should be typed for more efficient access
performance hint: /private/tmp/nix-build-python3.12-scipy-1.15.2.drv-0/source/scipy/spatial/transform/_rotation.pyx:1162:34: Index should be typed for more efficient access
performance hint: /private/tmp/nix-build-python3.12-scipy-1.15.2.drv-0/source/scipy/spatial/transform/_rotation.pyx:1163:34: Index should be typed for more efficient access
performance hint: /private/tmp/nix-build-python3.12-scipy-1.15.2.drv-0/source/scipy/spatial/transform/_rotation.pyx:1164:34: Index should be typed for more efficient access
performance hint: /private/tmp/nix-build-python3.12-scipy-1.15.2.drv-0/source/scipy/spatial/transform/_rotation.pyx:1164:55: Index should be typed for more efficient access
performance hint: /private/tmp/nix-build-python3.12-scipy-1.15.2.drv-0/source/scipy/spatial/transform/_rotation.pyx:1165:34: Index should be typed for more efficient access
performance hint: /private/tmp/nix-build-python3.12-scipy-1.15.2.drv-0/source/scipy/spatial/transform/_rotation.pyx:1173:61: Index should be typed for more efficient access
performance hint: /private/tmp/nix-build-python3.12-scipy-1.15.2.drv-0/source/scipy/spatial/transform/_rotation.pyx:1173:21: Index should be typed for more efficient access
performance hint: /private/tmp/nix-build-python3.12-scipy-1.15.2.drv-0/source/scipy/spatial/transform/_rotation.pyx:1174:39: Index should be typed for more efficient access
performance hint: /private/tmp/nix-build-python3.12-scipy-1.15.2.drv-0/source/scipy/spatial/transform/_rotation.pyx:1174:60: Index should be typed for more efficient access
performance hint: /private/tmp/nix-build-python3.12-scipy-1.15.2.drv-0/source/scipy/spatial/transform/_rotation.pyx:1174:21: Index should be typed for more efficient access
performance hint: /private/tmp/nix-build-python3.12-scipy-1.15.2.drv-0/source/scipy/spatial/transform/_rotation.pyx:1175:39: Index should be typed for more efficient access
performance hint: /private/tmp/nix-build-python3.12-scipy-1.15.2.drv-0/source/scipy/spatial/transform/_rotation.pyx:1175:60: Index should be typed for more efficient access
performance hint: /private/tmp/nix-build-python3.12-scipy-1.15.2.drv-0/source/scipy/spatial/transform/_rotation.pyx:1175:21: Index should be typed for more efficient access
performance hint: /private/tmp/nix-build-python3.12-scipy-1.15.2.drv-0/source/scipy/spatial/transform/_rotation.pyx:1176:39: Index should be typed for more efficient access
performance hint: /private/tmp/nix-build-python3.12-scipy-1.15.2.drv-0/source/scipy/spatial/transform/_rotation.pyx:1176:60: Index should be typed for more efficient access
performance hint: /private/tmp/nix-build-python3.12-scipy-1.15.2.drv-0/source/scipy/spatial/transform/_rotation.pyx:1176:21: Index should be typed for more efficient access
performance hint: /private/tmp/nix-build-python3.12-scipy-1.15.2.drv-0/source/scipy/spatial/transform/_rotation.pyx:1178:39: Index should be typed for more efficient access
performance hint: /private/tmp/nix-build-python3.12-scipy-1.15.2.drv-0/source/scipy/spatial/transform/_rotation.pyx:1178:60: Index should be typed for more efficient access
performance hint: /private/tmp/nix-build-python3.12-scipy-1.15.2.drv-0/source/scipy/spatial/transform/_rotation.pyx:1178:21: Index should be typed for more efficient access
performance hint: /private/tmp/nix-build-python3.12-scipy-1.15.2.drv-0/source/scipy/spatial/transform/_rotation.pyx:1179:39: Index should be typed for more efficient access
performance hint: /private/tmp/nix-build-python3.12-scipy-1.15.2.drv-0/source/scipy/spatial/transform/_rotation.pyx:1179:60: Index should be typed for more efficient access
performance hint: /private/tmp/nix-build-python3.12-scipy-1.15.2.drv-0/source/scipy/spatial/transform/_rotation.pyx:1179:21: Index should be typed for more efficient access
performance hint: /private/tmp/nix-build-python3.12-scipy-1.15.2.drv-0/source/scipy/spatial/transform/_rotation.pyx:1180:39: Index should be typed for more efficient access
performance hint: /private/tmp/nix-build-python3.12-scipy-1.15.2.drv-0/source/scipy/spatial/transform/_rotation.pyx:1180:60: Index should be typed for more efficient access
performance hint: /private/tmp/nix-build-python3.12-scipy-1.15.2.drv-0/source/scipy/spatial/transform/_rotation.pyx:1180:21: Index should be typed for more efficient access
performance hint: /private/tmp/nix-build-python3.12-scipy-1.15.2.drv-0/source/scipy/spatial/transform/_rotation.pyx:1181:21: Index should be typed for more efficient access
performance hint: /private/tmp/nix-build-python3.12-scipy-1.15.2.drv-0/source/scipy/spatial/transform/_rotation.pyx:1184:29: Index should be typed for more efficient access

[773/1466] Scanning modules
[774/1466] Scanning modules
[774/1466] Generating 'scipy/interpolate/_rbfinterp_pythran.cpython-312-darwin.so.p/_rbfinterp_pythran.cpp'
[775/1466] Generating 'scipy/spatial/_qhull.cpython-312-darwin.so.p/_qhull.c'
[775/1466] Generating 'scipy/ndimage/_ni_label.cpython-312-darwin.so.p/_ni_label.c'
[776/1466] Generating 'scipy/signal/_peak_finding_utils.cpython-312-darwin.so.p/_peak_finding_utils.c'
[776/1466] Generating 'scipy/ndimage/_cytest.cpython-312-darwin.so.p/_cytest.c'
[777/1466] Generating 'scipy/signal/_sosfilt.cpython-312-darwin.so.p/_sosfilt.c'
[777/1466] Compiling Fortran object scipy/odr/libodrpack.a.p/odrpack_d_lpk.f.o
[778/1466] Compiling C++ object scipy/interpolate/lib__fitpack.a.p/src___fitpack.cc.o
[778/1466] Compiling Fortran object scipy/odr/libodrpack.a.p/odrpack_d_mprec.f.o
[779/1466] Generating 'scipy/interpolate/_interpnd.cpython-312-darwin.so.p/_interpnd.c'
[779/1466] Compiling Fortran object scipy/odr/libodrpack.a.p/odrpack_d_odr.f.o
[780/1466] Generating 'scipy/interpolate/_rbfinterp_pythran.cpython-312-darwin.so.p/_rbfinterp_pythran.cpp'
[780/1466] Compiling Fortran object scipy/odr/libodrpack.a.p/odrpack_dlunoc.f.o
[781/1466] Compiling Fortran object scipy/odr/libodrpack.a.p/odrpack_d_mprec.f.o
[781/1466] Compiling C object scipy/_lib/_ccallback_c.cpython-312-darwin.so.p/meson-generated__ccallback_c.c.o
[782/1466] Generating 'scipy/interpolate/_rgi_cython.cpython-312-darwin.so.p/_rgi_cython.c'
[782/1466] Compiling C object scipy/_lib/_test_ccallback.cpython-312-darwin.so.p/src__test_ccallback.c.o
[783/1466] Compiling Fortran object scipy/odr/libodrpack.a.p/odrpack_dlunoc.f.o
[783/1466] Compiling C object scipy/_lib/_fpumode.cpython-312-darwin.so.p/_fpumode.c.o
[784/1466] Generating 'scipy/interpolate/_bspl.cpython-312-darwin.so.p/_bspl.cpp'
[784/1466] Compiling C object scipy/_lib/_test_deprecation_call.cpython-312-darwin.so.p/meson-generated__test_deprecation_call.c.o
[785/1466] Compiling C object scipy/_lib/_test_ccallback.cpython-312-darwin.so.p/src__test_ccallback.c.o
[785/1466] Compiling C object scipy/_lib/_test_deprecation_def.cpython-312-darwin.so.p/meson-generated__test_deprecation_def.c.o
[786/1466] Compiling C object scipy/_lib/_fpumode.cpython-312-darwin.so.p/_fpumode.c.o
[786/1466] Compiling C object scipy/_lib/messagestream.cpython-312-darwin.so.p/meson-generated_messagestream.c.o
[787/1466] Compiling Fortran object scipy/odr/libodrpack.a.p/odrpack_d_lpk.f.o
[787/1466] Compiling C++ object scipy/_lib/_uarray/_uarray.cpython-312-darwin.so.p/_uarray_dispatch.cxx.o
[788/1466] Generating 'scipy/signal/_upfirdn_apply.cpython-312-darwin.so.p/_upfirdn_apply.c'
[788/1466] Compiling C++ object scipy/_lib/_uarray/_uarray.cpython-312-darwin.so.p/vectorcall.cxx.o
[789/1466] Generating 'scipy/ndimage/_cytest.cpython-312-darwin.so.p/_cytest.c'
[789/1466] Generating symbol file scipy/special/libsf_error_state.dylib.p/libsf_error_state.dylib.symbols
[790/1466] Compiling C object scipy/_lib/_test_deprecation_call.cpython-312-darwin.so.p/meson-generated__test_deprecation_call.c.o
[790/1466] Linking static target scipy/special/libcdflib.a
[791/1466] Compiling C object scipy/_lib/_test_deprecation_def.cpython-312-darwin.so.p/meson-generated__test_deprecation_def.c.o
[791/1466] Compiling C++ object scipy/special/_special_ufuncs.cpython-312-darwin.so.p/_special_ufuncs.cpp.o
[792/1466] Linking static target scipy/special/libcdflib.a
[792/1466] Compiling C++ object scipy/special/_special_ufuncs.cpython-312-darwin.so.p/_special_ufuncs_docs.cpp.o
[793/1466] Compiling C++ object scipy/_lib/_uarray/_uarray.cpython-312-darwin.so.p/vectorcall.cxx.o
[793/1466] Compiling C++ object scipy/special/_special_ufuncs.cpython-312-darwin.so.p/sf_error.cc.o
[794/1466] Generating symbol file scipy/special/libsf_error_state.dylib.p/libsf_error_state.dylib.symbols
[794/1466] Compiling C++ object scipy/special/_gufuncs.cpython-312-darwin.so.p/_gufuncs.cpp.o
[795/1466] Compiling C++ object scipy/special/_special_ufuncs.cpython-312-darwin.so.p/_special_ufuncs_docs.cpp.o
[795/1466] Compiling C++ object scipy/special/_gufuncs.cpython-312-darwin.so.p/_gufuncs_docs.cpp.o
[796/1466] Compiling C++ object scipy/special/_gufuncs.cpython-312-darwin.so.p/_gufuncs_docs.cpp.o
[796/1466] Compiling C++ object scipy/special/_gufuncs.cpython-312-darwin.so.p/sf_error.cc.o
[797/1466] Compiling C object scipy/_lib/messagestream.cpython-312-darwin.so.p/meson-generated_messagestream.c.o
[797/1466] Compiling C++ object scipy/special/_specfun.cpython-312-darwin.so.p/meson-generated__specfun.cpp.o
[798/1466] Compiling C object scipy/_lib/_ccallback_c.cpython-312-darwin.so.p/meson-generated__ccallback_c.c.o
[798/1466] Compiling C object scipy/special/_ufuncs.cpython-312-darwin.so.p/meson-generated__ufuncs.c.o
[799/1466] Generating 'scipy/ndimage/_ni_label.cpython-312-darwin.so.p/_ni_label.c'
[799/1466] Compiling C object scipy/special/_ufuncs.cpython-312-darwin.so.p/_cosine.c.o
[800/1466] Compiling C object scipy/special/_ufuncs.cpython-312-darwin.so.p/_cosine.c.o
[800/1466] Compiling C++ object scipy/special/_ufuncs.cpython-312-darwin.so.p/xsf_wrappers.cpp.o
[801/1466] Compiling C++ object scipy/special/_special_ufuncs.cpython-312-darwin.so.p/sf_error.cc.o
[801/1466] Compiling C++ object scipy/special/_ufuncs.cpython-312-darwin.so.p/sf_error.cc.o
[802/1466] Generating 'scipy/interpolate/_ppoly.cpython-312-darwin.so.p/_ppoly.c'
[802/1466] Compiling C++ object scipy/special/_ufuncs.cpython-312-darwin.so.p/dd_real_wrappers.cpp.o
[803/1466] Compiling C++ object scipy/special/_gufuncs.cpython-312-darwin.so.p/sf_error.cc.o
[803/1466] Compiling C++ object scipy/special/_ufuncs_cxx.cpython-312-darwin.so.p/meson-generated__ufuncs_cxx.cpp.o
[804/1466] Compiling C object scipy/special/_ufuncs.cpython-312-darwin.so.p/meson-generated__ufuncs.c.o
FAILED: scipy/special/_ufuncs.cpython-312-darwin.so.p/meson-generated__ufuncs.c.o 
clang -Iscipy/special/_ufuncs.cpython-312-darwin.so.p -Iscipy/special -I../scipy/special -Iscipy/_lib -I../scipy/_lib -I../scipy/_build_utils/src -I/nix/store/pfl4vax8ddjr3f49siln0azma7lxgcim-python3.12-numpy-1.26.4/lib/python3.12/site-packages/numpy/core/include -I/nix/store/5hlr729wgcn0dnak6nmidrmvdqn63xlb-lapack-3-dev/include -I/nix/store/xzjghvsg4fhr2vv6h4scihsdrgk4i76w-python3-3.12.9/include/python3.12 -fvisibility=hidden -fdiagnostics-color=always -DNDEBUG -Wall -Winvalid-pch -std=c17 -O3 -Wno-unused-but-set-variable -Wno-unused-function -Wno-conversion -Wno-misleading-indentation -DSP_SPECFUN_ERROR -DNPY_NO_DEPRECATED_API=NPY_1_9_API_VERSION -DCYTHON_CCOMPLEX=0 -MD -MQ scipy/special/_ufuncs.cpython-312-darwin.so.p/meson-generated__ufuncs.c.o -MF scipy/special/_ufuncs.cpython-312-darwin.so.p/meson-generated__ufuncs.c.o.d -o scipy/special/_ufuncs.cpython-312-darwin.so.p/meson-generated__ufuncs.c.o -c scipy/special/_ufuncs.cpython-312-darwin.so.p/_ufuncs.c
scipy/special/_ufuncs.cpython-312-darwin.so.p/_ufuncs.c:8817:13: error: call to undeclared function 'PyDataType_ELSIZE'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
 8817 |   __pyx_r = PyDataType_ELSIZE(__pyx_v_self);
      |             ^
scipy/special/_ufuncs.cpython-312-darwin.so.p/_ufuncs.c:8851:13: error: call to undeclared function 'PyDataType_ALIGNMENT'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
 8851 |   __pyx_r = PyDataType_ALIGNMENT(__pyx_v_self);
      |             ^
scipy/special/_ufuncs.cpython-312-darwin.so.p/_ufuncs.c:8889:15: error: call to undeclared function 'PyDataType_FIELDS'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
 8889 |   __pyx_t_1 = PyDataType_FIELDS(__pyx_v_self);
      |               ^
scipy/special/_ufuncs.cpython-312-darwin.so.p/_ufuncs.c:8931:15: error: call to undeclared function 'PyDataType_NAMES'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
 8931 |   __pyx_t_1 = PyDataType_NAMES(__pyx_v_self);
      |               ^
scipy/special/_ufuncs.cpython-312-darwin.so.p/_ufuncs.c:8969:13: error: call to undeclared function 'PyDataType_SUBARRAY'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
 8969 |   __pyx_r = PyDataType_SUBARRAY(__pyx_v_self);
      |             ^
scipy/special/_ufuncs.cpython-312-darwin.so.p/_ufuncs.c:9003:13: error: call to undeclared function 'PyDataType_FLAGS'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
 9003 |   __pyx_r = PyDataType_FLAGS(__pyx_v_self);
      |             ^
scipy/special/_ufuncs.cpython-312-darwin.so.p/_ufuncs.c:9037:13: error: call to undeclared function 'PyArray_MultiIter_NUMITER'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
 9037 |   __pyx_r = PyArray_MultiIter_NUMITER(__pyx_v_self);
      |             ^
scipy/special/_ufuncs.cpython-312-darwin.so.p/_ufuncs.c:9071:13: error: call to undeclared function 'PyArray_MultiIter_SIZE'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
 9071 |   __pyx_r = PyArray_MultiIter_SIZE(__pyx_v_self);
      |             ^
scipy/special/_ufuncs.cpython-312-darwin.so.p/_ufuncs.c:9105:13: error: call to undeclared function 'PyArray_MultiIter_INDEX'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
 9105 |   __pyx_r = PyArray_MultiIter_INDEX(__pyx_v_self);
      |             ^
scipy/special/_ufuncs.cpython-312-darwin.so.p/_ufuncs.c:9139:13: error: call to undeclared function 'PyArray_MultiIter_NDIM'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
 9139 |   __pyx_r = PyArray_MultiIter_NDIM(__pyx_v_self);
      |             ^
scipy/special/_ufuncs.cpython-312-darwin.so.p/_ufuncs.c:9173:13: error: call to undeclared function 'PyArray_MultiIter_DIMS'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
 9173 |   __pyx_r = PyArray_MultiIter_DIMS(__pyx_v_self);
      |             ^
scipy/special/_ufuncs.cpython-312-darwin.so.p/_ufuncs.c:9207:13: error: call to undeclared function 'PyArray_MultiIter_ITERS'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
 9207 |   __pyx_r = PyArray_MultiIter_ITERS(__pyx_v_self);
      |             ^
12 errors generated.

[805/1466] Compiling C++ object scipy/special/_ufuncs.cpython-312-darwin.so.p/sf_error.cc.o
[806/1466] Compiling C++ object scipy/special/_ufuncs.cpython-312-darwin.so.p/dd_real_wrappers.cpp.o
[807/1466] Compiling C++ object scipy/special/_specfun.cpython-312-darwin.so.p/meson-generated__specfun.cpp.o
FAILED: scipy/special/_specfun.cpython-312-darwin.so.p/meson-generated__specfun.cpp.o 
clang++ -Iscipy/special/_specfun.cpython-312-darwin.so.p -Iscipy/special -I../scipy/special -I/nix/store/pfl4vax8ddjr3f49siln0azma7lxgcim-python3.12-numpy-1.26.4/lib/python3.12/site-packages/numpy/core/include -I/nix/store/xzjghvsg4fhr2vv6h4scihsdrgk4i76w-python3-3.12.9/include/python3.12 -fvisibility=hidden -fvisibility-inlines-hidden -fdiagnostics-color=always -DNDEBUG -Wall -Winvalid-pch -std=c++17 -O3 -DNPY_NO_DEPRECATED_API=NPY_1_9_API_VERSION -MD -MQ scipy/special/_specfun.cpython-312-darwin.so.p/meson-generated__specfun.cpp.o -MF scipy/special/_specfun.cpython-312-darwin.so.p/meson-generated__specfun.cpp.o.d -o scipy/special/_specfun.cpython-312-darwin.so.p/meson-generated__specfun.cpp.o -c scipy/special/_specfun.cpython-312-darwin.so.p/_specfun.cpp
scipy/special/_specfun.cpython-312-darwin.so.p/_specfun.cpp:7029:13: error: use of undeclared identifier 'PyDataType_ELSIZE'
 7029 |   __pyx_r = PyDataType_ELSIZE(__pyx_v_self);
      |             ^
scipy/special/_specfun.cpython-312-darwin.so.p/_specfun.cpp:7063:13: error: use of undeclared identifier 'PyDataType_ALIGNMENT'
 7063 |   __pyx_r = PyDataType_ALIGNMENT(__pyx_v_self);
      |             ^
scipy/special/_specfun.cpython-312-darwin.so.p/_specfun.cpp:7101:15: error: use of undeclared identifier 'PyDataType_FIELDS'
 7101 |   __pyx_t_1 = PyDataType_FIELDS(__pyx_v_self);
      |               ^
scipy/special/_specfun.cpython-312-darwin.so.p/_specfun.cpp:7143:15: error: use of undeclared identifier 'PyDataType_NAMES'
 7143 |   __pyx_t_1 = PyDataType_NAMES(__pyx_v_self);
      |               ^
scipy/special/_specfun.cpython-312-darwin.so.p/_specfun.cpp:7181:13: error: use of undeclared identifier 'PyDataType_SUBARRAY'
 7181 |   __pyx_r = PyDataType_SUBARRAY(__pyx_v_self);
      |             ^
scipy/special/_specfun.cpython-312-darwin.so.p/_specfun.cpp:7215:13: error: use of undeclared identifier 'PyDataType_FLAGS'
 7215 |   __pyx_r = PyDataType_FLAGS(__pyx_v_self);
      |             ^
scipy/special/_specfun.cpython-312-darwin.so.p/_specfun.cpp:7249:13: error: use of undeclared identifier 'PyArray_MultiIter_NUMITER'
 7249 |   __pyx_r = PyArray_MultiIter_NUMITER(__pyx_v_self);
      |             ^
scipy/special/_specfun.cpython-312-darwin.so.p/_specfun.cpp:7283:13: error: use of undeclared identifier 'PyArray_MultiIter_SIZE'; did you mean 'PyArrayMultiIterObject'?
 7283 |   __pyx_r = PyArray_MultiIter_SIZE(__pyx_v_self);
      |             ^
/nix/store/pfl4vax8ddjr3f49siln0azma7lxgcim-python3.12-numpy-1.26.4/lib/python3.12/site-packages/numpy/core/include/numpy/ndarraytypes.h:1263:3: note: 'PyArrayMultiIterObject' declared here
 1263 | } PyArrayMultiIterObject;
      |   ^
scipy/special/_specfun.cpython-312-darwin.so.p/_specfun.cpp:7317:13: error: use of undeclared identifier 'PyArray_MultiIter_INDEX'
 7317 |   __pyx_r = PyArray_MultiIter_INDEX(__pyx_v_self);
      |             ^
scipy/special/_specfun.cpython-312-darwin.so.p/_specfun.cpp:7351:13: error: use of undeclared identifier 'PyArray_MultiIter_NDIM'
 7351 |   __pyx_r = PyArray_MultiIter_NDIM(__pyx_v_self);
      |             ^
scipy/special/_specfun.cpython-312-darwin.so.p/_specfun.cpp:7385:13: error: use of undeclared identifier 'PyArray_MultiIter_DIMS'
 7385 |   __pyx_r = PyArray_MultiIter_DIMS(__pyx_v_self);
      |             ^
scipy/special/_specfun.cpython-312-darwin.so.p/_specfun.cpp:7419:13: error: use of undeclared identifier 'PyArray_MultiIter_ITERS'; did you mean 'PyArrayMultiIterObject'?
 7419 |   __pyx_r = PyArray_MultiIter_ITERS(__pyx_v_self);
      |             ^
/nix/store/pfl4vax8ddjr3f49siln0azma7lxgcim-python3.12-numpy-1.26.4/lib/python3.12/site-packages/numpy/core/include/numpy/ndarraytypes.h:1263:3: note: 'PyArrayMultiIterObject' declared here
 1263 | } PyArrayMultiIterObject;
      |   ^
12 errors generated.

[808/1466] Compiling C++ object scipy/_lib/_uarray/_uarray.cpython-312-darwin.so.p/_uarray_dispatch.cxx.o
[809/1466] Compiling Fortran object scipy/odr/libodrpack.a.p/odrpack_d_odr.f.o
[810/1466] Compiling C++ object scipy/special/_ufuncs_cxx.cpython-312-darwin.so.p/meson-generated__ufuncs_cxx.cpp.o
FAILED: scipy/special/_ufuncs_cxx.cpython-312-darwin.so.p/meson-generated__ufuncs_cxx.cpp.o 
clang++ -Iscipy/special/_ufuncs_cxx.cpython-312-darwin.so.p -Iscipy/special -I../scipy/special -I../scipy/_lib/boost_math/include -Iscipy/_lib -I../scipy/_lib -I../scipy/_build_utils/src -I/nix/store/pfl4vax8ddjr3f49siln0azma7lxgcim-python3.12-numpy-1.26.4/lib/python3.12/site-packages/numpy/core/include -I/nix/store/xzjghvsg4fhr2vv6h4scihsdrgk4i76w-python3-3.12.9/include/python3.12 -fvisibility=hidden -fvisibility-inlines-hidden -fdiagnostics-color=always -DNDEBUG -Wall -Winvalid-pch -std=c++17 -O3 -DSP_SPECFUN_ERROR -DNPY_NO_DEPRECATED_API=NPY_1_9_API_VERSION -DCYTHON_CCOMPLEX=0 -DBOOST_MATH_STANDALONE=1 '-DCYTHON_EXTERN_C=extern "C"' -MD -MQ scipy/special/_ufuncs_cxx.cpython-312-darwin.so.p/meson-generated__ufuncs_cxx.cpp.o -MF scipy/special/_ufuncs_cxx.cpython-312-darwin.so.p/meson-generated__ufuncs_cxx.cpp.o.d -o scipy/special/_ufuncs_cxx.cpython-312-darwin.so.p/meson-generated__ufuncs_cxx.cpp.o -c scipy/special/_ufuncs_cxx.cpython-312-darwin.so.p/_ufuncs_cxx.cpp
scipy/special/_ufuncs_cxx.cpython-312-darwin.so.p/_ufuncs_cxx.cpp:3655:13: error: use of undeclared identifier 'PyDataType_ELSIZE'
 3655 |   __pyx_r = PyDataType_ELSIZE(__pyx_v_self);
      |             ^
scipy/special/_ufuncs_cxx.cpython-312-darwin.so.p/_ufuncs_cxx.cpp:3689:13: error: use of undeclared identifier 'PyDataType_ALIGNMENT'
 3689 |   __pyx_r = PyDataType_ALIGNMENT(__pyx_v_self);
      |             ^
scipy/special/_ufuncs_cxx.cpython-312-darwin.so.p/_ufuncs_cxx.cpp:3727:15: error: use of undeclared identifier 'PyDataType_FIELDS'
 3727 |   __pyx_t_1 = PyDataType_FIELDS(__pyx_v_self);
      |               ^
scipy/special/_ufuncs_cxx.cpython-312-darwin.so.p/_ufuncs_cxx.cpp:3769:15: error: use of undeclared identifier 'PyDataType_NAMES'
 3769 |   __pyx_t_1 = PyDataType_NAMES(__pyx_v_self);
      |               ^
scipy/special/_ufuncs_cxx.cpython-312-darwin.so.p/_ufuncs_cxx.cpp:3807:13: error: use of undeclared identifier 'PyDataType_SUBARRAY'
 3807 |   __pyx_r = PyDataType_SUBARRAY(__pyx_v_self);
      |             ^
scipy/special/_ufuncs_cxx.cpython-312-darwin.so.p/_ufuncs_cxx.cpp:3841:13: error: use of undeclared identifier 'PyDataType_FLAGS'
 3841 |   __pyx_r = PyDataType_FLAGS(__pyx_v_self);
      |             ^
scipy/special/_ufuncs_cxx.cpython-312-darwin.so.p/_ufuncs_cxx.cpp:3875:13: error: use of undeclared identifier 'PyArray_MultiIter_NUMITER'
 3875 |   __pyx_r = PyArray_MultiIter_NUMITER(__pyx_v_self);
      |             ^
scipy/special/_ufuncs_cxx.cpython-312-darwin.so.p/_ufuncs_cxx.cpp:3909:13: error: use of undeclared identifier 'PyArray_MultiIter_SIZE'; did you mean 'PyArrayMultiIterObject'?
 3909 |   __pyx_r = PyArray_MultiIter_SIZE(__pyx_v_self);
      |             ^
/nix/store/pfl4vax8ddjr3f49siln0azma7lxgcim-python3.12-numpy-1.26.4/lib/python3.12/site-packages/numpy/core/include/numpy/ndarraytypes.h:1263:3: note: 'PyArrayMultiIterObject' declared here
 1263 | } PyArrayMultiIterObject;
      |   ^
scipy/special/_ufuncs_cxx.cpython-312-darwin.so.p/_ufuncs_cxx.cpp:3943:13: error: use of undeclared identifier 'PyArray_MultiIter_INDEX'
 3943 |   __pyx_r = PyArray_MultiIter_INDEX(__pyx_v_self);
      |             ^
scipy/special/_ufuncs_cxx.cpython-312-darwin.so.p/_ufuncs_cxx.cpp:3977:13: error: use of undeclared identifier 'PyArray_MultiIter_NDIM'
 3977 |   __pyx_r = PyArray_MultiIter_NDIM(__pyx_v_self);
      |             ^
scipy/special/_ufuncs_cxx.cpython-312-darwin.so.p/_ufuncs_cxx.cpp:4011:13: error: use of undeclared identifier 'PyArray_MultiIter_DIMS'
 4011 |   __pyx_r = PyArray_MultiIter_DIMS(__pyx_v_self);
      |             ^
scipy/special/_ufuncs_cxx.cpython-312-darwin.so.p/_ufuncs_cxx.cpp:4045:13: error: use of undeclared identifier 'PyArray_MultiIter_ITERS'; did you mean 'PyArrayMultiIterObject'?
 4045 |   __pyx_r = PyArray_MultiIter_ITERS(__pyx_v_self);
      |             ^
/nix/store/pfl4vax8ddjr3f49siln0azma7lxgcim-python3.12-numpy-1.26.4/lib/python3.12/site-packages/numpy/core/include/numpy/ndarraytypes.h:1263:3: note: 'PyArrayMultiIterObject' declared here
 1263 | } PyArrayMultiIterObject;
      |   ^
12 errors generated.

[811/1466] Compiling C++ object scipy/special/_ufuncs.cpython-312-darwin.so.p/xsf_wrappers.cpp.o
[812/1466] Compiling C++ object scipy/special/_gufuncs.cpython-312-darwin.so.p/_gufuncs.cpp.o
[813/1466] Compiling C++ object scipy/special/_special_ufuncs.cpython-312-darwin.so.p/_special_ufuncs.cpp.o
ninja: build stopped: subcommand failed.

ERROR Backend subprocess exited when trying to invoke build_wheel

```
