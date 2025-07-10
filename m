From: "jokatzke" <jokatzke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.dlib
Date: Thu, 10 Jul 2025 12:58:20 +0000
Message-ID: <424045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/424045
X-GitHub-Login: jokatzke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Steps to reproduce

- Be on `aarch64-darwin`
- Run `nix build github:nixos/nixpkgs/nixpkgs-25.05-darwin#python3Packages.dlib`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/301672017

### Relevant log output
```console
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing setuptools-build-hook
Using setuptoolsBuildPhase
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing pytest-check-hook
Using pytestCheckPhase
Running phase: unpackPhase
unpacking source archive /nix/store/szx57vdjd0ydlkbw3i2d0bj7pa64mary-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file "source/tools/visual_studio_natvis/dlib.natvis"
Running phase: patchPhase
applying patch /nix/store/fj1fmc8ckzkdczikn4a2v12vpiwqcm1w-build-cores.patch
patching file setup.py
Hunk #1 succeeded at 209 with fuzz 1 (offset 39 lines).
substituteStream() in derivation python3.12-dlib-19.24.8: WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file 'setup.py')
substituteStream() in derivation python3.12-dlib-19.24.8: WARNING: pattern more-itertools\<6.0.0 doesn't match anything in file 'setup.py'
substituteStream() in derivation python3.12-dlib-19.24.8: WARNING: pattern pytest==3.8 doesn't match anything in file 'setup.py'
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing setuptoolsBuildPhase
setup.py build flags: build_ext --set BUILD_SHARED_LIBS:BOOL=TRUE --set USE_SSE4_INSTRUCTIONS:BOOL=FALSE --set USE_AVX_INSTRUCTIONS:BOOL=FALSE --set DLIB_USE_CUDA:BOOL=FALSE
setup.py:218: SyntaxWarning: invalid escape sequence '\('
  major = re.findall("set\(CPACK_PACKAGE_VERSION_MAJOR.*\"(.*)\"", open(cmake_file).read())[0]
setup.py:219: SyntaxWarning: invalid escape sequence '\('
  minor = re.findall("set\(CPACK_PACKAGE_VERSION_MINOR.*\"(.*)\"", open(cmake_file).read())[0]
setup.py:220: SyntaxWarning: invalid escape sequence '\('
  patch = re.findall("set\(CPACK_PACKAGE_VERSION_PATCH.*\"(.*)\"", open(cmake_file).read())[0]
running build_ext
Building extension for Python 3.12.11 (main, Jun  3 2025, 15:41:47) [Clang 19.1.7 ]
Invoking CMake setup: 'cmake /private/tmp/nix-build-python3.12-dlib-19.24.8.drv-0/source/tools/python -DCMAKE_LIBRARY_OUTPUT_DIRECTORY=/private/tmp/nix-build-python3.12-dlib-19.24.8.drv-0/source/build/lib.macosx-11.3-arm64-cpython-312 -DPYTHON_EXECUTABLE=/nix/store/3agv0f00irjw4vqmrdbwkm5y8yj1bbjx-python3-3.12.11/bin/python3.12 -DDLIB_USE_FFMPEG=OFF -DBUILD_SHARED_LIBS:BOOL=TRUE -DUSE_SSE4_INSTRUCTIONS:BOOL=FALSE -DUSE_AVX_INSTRUCTIONS:BOOL=FALSE -DDLIB_USE_CUDA:BOOL=FALSE -DCMAKE_BUILD_TYPE=Release'
-- The C compiler identification is Clang 19.1.7
-- The CXX compiler identification is Clang 19.1.7
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/fh4c0c26lwg4xap9bynxqmdzw9wk7qv2-clang-wrapper-19.1.7/bin/clang - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/fh4c0c26lwg4xap9bynxqmdzw9wk7qv2-clang-wrapper-19.1.7/bin/clang++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
CMake Deprecation Warning at /tmp/nix-build-python3.12-dlib-19.24.8.drv-0/source/dlib/external/pybind11/CMakeLists.txt:13 (cmake_minimum_required):
  Compatibility with CMake < 3.10 will be removed from a future version of
  CMake.

  Update the VERSION argument <min> value.  Or, use the <min>...<max> syntax
  to tell CMake that the project requires at least <min> but has been updated
  to work with policies introduced by <max> or earlier.


-- pybind11 v2.12.0 
-- Found PythonInterp: /nix/store/3agv0f00irjw4vqmrdbwkm5y8yj1bbjx-python3-3.12.11/bin/python3.12 (found suitable version "3.12.11", minimum required is "3.6")
-- Found PythonLibs: /nix/store/3agv0f00irjw4vqmrdbwkm5y8yj1bbjx-python3-3.12.11/lib/libpython3.12.dylib
-- Performing Test HAS_FLTO_THIN
-- Performing Test HAS_FLTO_THIN - Failed
-- Performing Test HAS_FLTO
-- Performing Test HAS_FLTO - Success
-- Using CMake version: 3.31.6
-- Compiling dlib version: 19.24.8
-- __ARM_NEON__ defined.
-- Enabling ARM-NEON instructions
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE
 *****************************************************************************
 *** DLIB GUI SUPPORT DISABLED BECAUSE X11 DEVELOPMENT LIBRARIES NOT FOUND ***
 *** Make sure XQuartz is installed if you want GUI support.               ***
 *** You can download XQuartz from: https://www.xquartz.org/               ***
 *****************************************************************************
-- Found system copy of libpng: /nix/store/n4rxdld7c178397254yyqg3j2bxr9z9n-libpng-apng-1.6.46/lib/libpng.dylib;/nix/store/hdk624cnm9gv4327fk7w28kmwa67x82l-zlib-1.3.1/lib/libz.dylib
-- Found system copy of libjpeg: /nix/store/85kkzwpmh6wni5gx5w9blrrkgw3jfyj4-libjpeg-turbo-3.0.4/lib/libjpeg.dylib
-- Found WebP: /nix/store/ksg3jy6755p669rnx5vmng6mjxvmhxzd-libwebp-1.5.0/lib/libwebp.dylib
-- Searching for JPEG XL
-- Found PkgConfig: /nix/store/bk2gq206sq2xgrc2m277hdxy62l53ddk-pkg-config-wrapper-0.29.2/bin/pkg-config (found version "0.29.2")
-- Checking for modules 'libjxl;libjxl_cms;libjxl_threads'
--   No package 'libjxl' found
--   No package 'libjxl_cms' found
--   No package 'libjxl_threads' found
 *****************************************************************************
 *** No JPEG XL libraries found.                                           ***
 *** On Ubuntu 23.04 and newer you can install them by executing           ***
 ***    sudo apt install libjxl-dev                                        ***
 ***                                                                       ***
 *** Otherwise, you can find precompiled packages here:                    ***
 ***    https://github.com/libjxl/libjxl/releases                          ***
 *****************************************************************************
-- Searching for BLAS and LAPACK
-- Searching for BLAS and LAPACK
-- Checking for module 'cblas'
--   Found cblas, version 3
-- Checking for module 'lapack'
--   Found lapack, version 3
-- Looking for cblas_ddot
-- Looking for cblas_ddot - found
-- Found BLAS and LAPACK via pkg-config
-- Configuring done (6.8s)
-- Generating done (0.0s)
CMake Warning:
  Manually-specified variables were not used by the project:

    USE_AVX_INSTRUCTIONS
    USE_SSE4_INSTRUCTIONS


-- Build files have been written to: /tmp/nix-build-python3.12-dlib-19.24.8.drv-0/source/build/temp.macosx-11.3-arm64-cpython-312
Invoking CMake build: 'cmake --build . --config Release -- -j2'
[  2%] Building CXX object dlib_build/CMakeFiles/dlib.dir/bigint/bigint_kernel_1.cpp.o
[  2%] Building CXX object dlib_build/CMakeFiles/dlib.dir/base64/base64_kernel_1.cpp.o
clang++clang++: : error: error: unsupported option '-mfpu=' for target 'arm64-apple-darwin'unsupported option '-mfpu=' for target 'arm64-apple-darwin'

make[2]: *** [dlib_build/CMakeFiles/dlib.dir/build.make:93: dlib_build/CMakeFiles/dlib.dir/bigint/bigint_kernel_1.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[2]: *** [dlib_build/CMakeFiles/dlib.dir/build.make:79: dlib_build/CMakeFiles/dlib.dir/base64/base64_kernel_1.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:164: dlib_build/CMakeFiles/dlib.dir/all] Error 2
make: *** [Makefile:91: all] Error 2
Traceback (most recent call last):
  File "/private/tmp/nix-build-python3.12-dlib-19.24.8.drv-0/source/nix_run_setup", line 8, in <module>
    exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\\r\\n', '\\n'), __file__, 'exec'))
  File "setup.py", line 227, in <module>
    setup(
  File "/nix/store/a056dp0iji2zw4c5dd7scq7i315lc8pa-python3.12-setuptools-78.1.0/lib/python3.12/site-packages/setuptools/__init__.py", line 117, in setup
    return distutils.core.setup(**attrs)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/a056dp0iji2zw4c5dd7scq7i315lc8pa-python3.12-setuptools-78.1.0/lib/python3.12/site-packages/setuptools/_distutils/core.py", line 186, in setup
    return run_commands(dist)
           ^^^^^^^^^^^^^^^^^^
  File "/nix/store/a056dp0iji2zw4c5dd7scq7i315lc8pa-python3.12-setuptools-78.1.0/lib/python3.12/site-packages/setuptools/_distutils/core.py", line 202, in run_commands
    dist.run_commands()
  File "/nix/store/a056dp0iji2zw4c5dd7scq7i315lc8pa-python3.12-setuptools-78.1.0/lib/python3.12/site-packages/setuptools/_distutils/dist.py", line 1002, in run_commands
    self.run_command(cmd)
  File "/nix/store/a056dp0iji2zw4c5dd7scq7i315lc8pa-python3.12-setuptools-78.1.0/lib/python3.12/site-packages/setuptools/dist.py", line 1104, in run_command
    super().run_command(command)
  File "/nix/store/a056dp0iji2zw4c5dd7scq7i315lc8pa-python3.12-setuptools-78.1.0/lib/python3.12/site-packages/setuptools/_distutils/dist.py", line 1021, in run_command
    cmd_obj.run()
  File "setup.py", line 168, in run
    self.build_extension(ext)
  File "setup.py", line 209, in build_extension
    subprocess.check_call(cmake_build, cwd=build_folder)
  File "/nix/store/3agv0f00irjw4vqmrdbwkm5y8yj1bbjx-python3-3.12.11/lib/python3.12/subprocess.py", line 413, in check_call
    raise CalledProcessError(retcode, cmd)
subprocess.CalledProcessError: Command '['cmake', '--build', '.', '--config', 'Release', '--', '-j2']' returned non-zero exit status 2.
```
### Additional context

_No response_

### System metadata

❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.5.0, macOS 15.5`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/xhkq3b9faifdzq4k0yc7ahb6ywfbihhp-source`

### Notify maintainers

@christopherpoole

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
GitHub: https://github.com/NixOS/nixpkgs/issues/424045
