From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin shows `install: skipping file '/dev/fd/63', as it was replaced while being copied` when building derivations
Date: Fri, 16 Aug 2024 23:43:42 +0000
Message-ID: <335016.c2294453967@nixpkgs.nixlore.dev>
In-Reply-To: <335016@nixpkgs.nixlore.dev>
References: <335016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335016#issuecomment-2294453967
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for raising this, @smancill, what is the "smallest" or most simple package that you've come across, that exhibits the described misbehaviour?

`cmark` is a fairly simple package.  Also GNU `hello` I'd say, but the configure call is a bit slow.

`cmark` log:
```
cmark> install: skipping file '/dev/fd/63', as it was replaced while being copied
cmark> Running phase: unpackPhase
cmark> install: skipping file '/dev/fd/63', as it was replaced while being copied
cmark> unpacking source archive /nix/store/cbm8ld1wg19gzdqzpfk8035ffzcf7s5z-source
cmark> source root is source
cmark> Running phase: patchPhase
cmark> install: skipping file '/dev/fd/63', as it was replaced while being copied
cmark> Running phase: configurePhase
cmark> install: skipping file '/dev/fd/63', as it was replaced while being copied
cmark> fixing cmake files...
cmark> cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_LOCALEDIR=/nix/store/pcrz6811wz1bd85zrphzppk494g8bgvv-cmark-0.31.1/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/pcrz6811wz1bd85zrphzppk494g8bgvv-cmark-0.31.1/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/pcrz6811wz1bd85zrphzppk494g8bgvv-cmark-0.31.1/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/pcrz6811wz1bd85zrphzppk494g8bgvv-cmark-0.31.1/share/doc/cmark -DCMAKE_INSTALL_INFODIR=/nix/store/pcrz6811wz1bd85zrphzppk494g8bgvv-cmark-0.31.1/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/pcrz6811wz1bd85zrphzppk494g8bgvv-cmark-0.31.1/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/pcrz6811wz1bd85zrphzppk494g8bgvv-cmark-0.31.1/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/pcrz6811wz1bd85zrphzppk494g8bgvv-cmark-0.31.1/include -DCMAKE_INSTALL_SBINDIR=/nix/store/pcrz6811wz1bd85zrphzppk494g8bgvv-cmark-0.31.1/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/pcrz6811wz1bd85zrphzppk494g8bgvv-cmark-0.31.1/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/pcrz6811wz1bd85zrphzppk494g8bgvv-cmark-0.31.1/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_SYSROOT= -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/k23dj57l3zs3ahh0blhdkj80z295ncv8-clang-wrapper-16.0.6/bin/strip -DCMAKE_RANLIB=/nix/store/k23dj57l3zs3ahh0blhdkj80z295ncv8-clang-wrapper-16.0.6/bin/ranlib -DCMAKE_AR=/nix/store/k23dj57l3zs3ahh0blhdkj80z295ncv8-clang-wrapper-16.0.6/bin/ar -DCMAKE_C_COMPILER=clang -DCMAKE_CXX_COMPILER=clang++ -DCMAKE_INSTALL_PREFIX=/nix/store/pcrz6811wz1bd85zrphzppk494g8bgvv-cmark-0.31.1 -DCMARK_STATIC=OFF
cmark> -- The C compiler identification is Clang 16.0.6
cmark> -- The CXX compiler identification is Clang 16.0.6
cmark> -- Detecting C compiler ABI info
cmark> -- Detecting C compiler ABI info - done
cmark> -- Check for working C compiler: /nix/store/k23dj57l3zs3ahh0blhdkj80z295ncv8-clang-wrapper-16.0.6/bin/clang - skipped
cmark> -- Detecting C compile features
cmark> -- Detecting C compile features - done
cmark> -- Detecting CXX compiler ABI info
cmark> -- Detecting CXX compiler ABI info - done
cmark> -- Check for working CXX compiler: /nix/store/k23dj57l3zs3ahh0blhdkj80z295ncv8-clang-wrapper-16.0.6/bin/clang++ - skipped
cmark> -- Detecting CXX compile features
cmark> -- Detecting CXX compile features - done
cmark> Error: Could not run sw_vers:
cmark> No such file or directory
cmark> Error: Could not run sw_vers:
cmark> No such file or directory
cmark> Error: Could not run sw_vers:
cmark> No such file or directory
cmark> CMake Warning (dev) at CMakeLists.txt:46 (message):
cmark>   'CMARK_STATIC' has been replaced with the standard 'BUILD_SHARED_LIBS' to
cmark>   control the library type.
cmark> This warning is for project developers.  Use -Wno-dev to suppress it.
cmark>
cmark> -- Performing Test COMPILER_HAS_HIDDEN_VISIBILITY
cmark> -- Performing Test COMPILER_HAS_HIDDEN_VISIBILITY - Success
cmark> -- Performing Test COMPILER_HAS_HIDDEN_INLINE_VISIBILITY
cmark> -- Performing Test COMPILER_HAS_HIDDEN_INLINE_VISIBILITY - Success
cmark> -- Performing Test COMPILER_HAS_DEPRECATED_ATTR
cmark> -- Performing Test COMPILER_HAS_DEPRECATED_ATTR - Success
cmark> -- Could NOT find Python3 (missing: Python3_EXECUTABLE Interpreter)
cmark> CMake Warning at test/CMakeLists.txt:68 (message):
cmark>   A Python 3 Interpreter is required to run the spec tests
cmark>
cmark> -- Configuring done (3.2s)
cmark> -- Generating done (0.2s)
cmark> CMake Warning:
cmark>   Manually-specified variables were not used by the project:
cmark>     CMAKE_EXPORT_NO_PACKAGE_REGISTRY
cmark>     CMAKE_POLICY_DEFAULT_CMP0025
cmark>
cmark> -- Build files have been written to: /tmp/nix-build-cmark-0.31.1.drv-0/source/build
cmark> cmake: enabled parallel building
cmark> cmake: enabled parallel installing
cmark> Running phase: buildPhase
cmark> install: skipping file '/dev/fd/63', as it was replaced while being copied
cmark> build flags: -j8 SHELL=/nix/store/xav5zxkh2zjkk99ywj2l6zpjax1a8snd-bash-5.2p32/bin/bash
cmark> [  7%] Building C object src/CMakeFiles/cmark.dir/buffer.c.o
cmark> [  7%] Building C object src/CMakeFiles/cmark.dir/blocks.c.o
cmark> [ 11%] Building C object src/CMakeFiles/cmark.dir/cmark.c.o
cmark> [ 15%] Building C object src/CMakeFiles/cmark.dir/cmark_ctype.c.o
cmark> [ 19%] Building C object src/CMakeFiles/cmark.dir/commonmark.c.o
cmark> [ 23%] Building C object src/CMakeFiles/cmark.dir/houdini_href_e.c.o
cmark> [ 26%] Building C object src/CMakeFiles/cmark.dir/houdini_html_e.c.o
cmark> [ 30%] Building C object src/CMakeFiles/cmark.dir/houdini_html_u.c.o
cmark> [ 34%] Building C object src/CMakeFiles/cmark.dir/html.c.o
cmark> [ 38%] Building C object src/CMakeFiles/cmark.dir/inlines.c.o
cmark> [ 42%] Building C object src/CMakeFiles/cmark.dir/iterator.c.o
cmark> [ 46%] Building C object src/CMakeFiles/cmark.dir/latex.c.o
cmark> [ 50%] Building C object src/CMakeFiles/cmark.dir/man.c.o
cmark> [ 53%] Building C object src/CMakeFiles/cmark.dir/node.c.o
cmark> [ 57%] Building C object src/CMakeFiles/cmark.dir/references.c.o
cmark> [ 61%] Building C object src/CMakeFiles/cmark.dir/render.c.o
cmark> [ 65%] Building C object src/CMakeFiles/cmark.dir/scanners.c.o
cmark> [ 69%] Building C object src/CMakeFiles/cmark.dir/utf8.c.o
cmark> [ 73%] Building C object src/CMakeFiles/cmark.dir/xml.c.o
cmark> [ 76%] Linking C shared library libcmark.dylib
cmark> [ 76%] Built target cmark
cmark> [ 84%] Building C object src/CMakeFiles/cmark_exe.dir/main.c.o
cmark> [ 84%] Building CXX object api_test/CMakeFiles/api_test.dir/cplusplus.cpp.o
cmark> [ 92%] Building C object api_test/CMakeFiles/api_test.dir/harness.c.o
cmark> [ 92%] Building C object api_test/CMakeFiles/api_test.dir/main.c.o
cmark> [ 96%] Linking C executable cmark
cmark> [100%] Linking CXX executable api_test
cmark> [100%] Built target cmark_exe
cmark> [100%] Built target api_test
cmark> Running phase: checkPhase
cmark> install: skipping file '/dev/fd/63', as it was replaced while being copied
cmark> check flags: SHELL=/nix/store/xav5zxkh2zjkk99ywj2l6zpjax1a8snd-bash-5.2p32/bin/bash VERBOSE=y test
cmark> Running tests...
cmark> /nix/store/m0vbaf23y3sb0jz74xgf0q7i8688ac1k-cmake-3.29.6/bin/ctest --force-new-ctest-process
cmark> Test project /tmp/nix-build-cmark-0.31.1.drv-0/source/build
cmark>     Start 1: api_test
cmark> 1/1 Test #1: api_test .........................   Passed    0.36 sec
cmark> 100% tests passed, 0 tests failed out of 1
cmark> Total Test time (real) =   0.37 sec
cmark> Running phase: installPhase
cmark> install: skipping file '/dev/fd/63', as it was replaced while being copied
cmark> install flags: -j8 SHELL=/nix/store/xav5zxkh2zjkk99ywj2l6zpjax1a8snd-bash-5.2p32/bin/bash install
cmark> [ 76%] Built target cmark
cmark> [ 96%] Built target cmark_exe
cmark> [100%] Built target api_test
cmark> Install the project...
cmark> -- Install configuration: "Release"
cmark> -- Installing: /nix/store/pcrz6811wz1bd85zrphzppk494g8bgvv-cmark-0.31.1/bin/cmark
cmark> -- Installing: /nix/store/pcrz6811wz1bd85zrphzppk494g8bgvv-cmark-0.31.1/lib/libcmark.0.31.1.dylib
cmark> -- Installing: /nix/store/pcrz6811wz1bd85zrphzppk494g8bgvv-cmark-0.31.1/lib/libcmark.dylib
cmark> -- Installing: /nix/store/pcrz6811wz1bd85zrphzppk494g8bgvv-cmark-0.31.1/lib/pkgconfig/libcmark.pc
cmark> -- Installing: /nix/store/pcrz6811wz1bd85zrphzppk494g8bgvv-cmark-0.31.1/include/cmark.h
cmark> -- Installing: /nix/store/pcrz6811wz1bd85zrphzppk494g8bgvv-cmark-0.31.1/include/cmark_export.h
cmark> -- Installing: /nix/store/pcrz6811wz1bd85zrphzppk494g8bgvv-cmark-0.31.1/include/cmark_version.h
cmark> -- Installing: /nix/store/pcrz6811wz1bd85zrphzppk494g8bgvv-cmark-0.31.1/lib/cmake/cmark/cmark-config.cmake
cmark> -- Installing: /nix/store/pcrz6811wz1bd85zrphzppk494g8bgvv-cmark-0.31.1/lib/cmake/cmark/cmark-config-version.cmake
cmark> -- Installing: /nix/store/pcrz6811wz1bd85zrphzppk494g8bgvv-cmark-0.31.1/lib/cmake/cmark/cmark-targets.cmake
cmark> -- Installing: /nix/store/pcrz6811wz1bd85zrphzppk494g8bgvv-cmark-0.31.1/lib/cmake/cmark/cmark-targets-release.cmake
cmark> -- Installing: /nix/store/pcrz6811wz1bd85zrphzppk494g8bgvv-cmark-0.31.1/share/man/man1/cmark.1
cmark> -- Installing: /nix/store/pcrz6811wz1bd85zrphzppk494g8bgvv-cmark-0.31.1/share/man/man3/cmark.3
cmark> Running phase: fixupPhase
cmark> install: skipping file '/dev/fd/63', as it was replaced while being copied
cmark> checking for references to /private/tmp/nix-build-cmark-0.31.1.drv-0/ in /nix/store/pcrz6811wz1bd85zrphzppk494g8bgvv-cmark-0.31.1...
cmark> gzipping man pages under /nix/store/pcrz6811wz1bd85zrphzppk494g8bgvv-cmark-0.31.1/share/man/
cmark> patching script interpreter paths in /nix/store/pcrz6811wz1bd85zrphzppk494g8bgvv-cmark-0.31.1
cmark> stripping (with command strip and flags -S) in  /nix/store/pcrz6811wz1bd85zrphzppk494g8bgvv-cmark-0.31.1/lib /nix/store/pcrz6811wz1bd85zrphzppk494g8bgvv-cmark-0.31.1/bin
[{"drvPath":"/nix/store/d6krigmakxylhfrc3sjw99iniyf8kk0n-cmark-0.31.1.drv","outputs":{"out":"/nix/store/d3413gj3hvcc5a29vjl86lg3wvylfvhg-cmark-0.31.1"},"startTime":1723851642,"stopTime":1723851652}]
```
