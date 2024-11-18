From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] root: move to by-name
Date: Mon, 18 Nov 2024 13:25:52 +0000
Message-ID: <356953.patch.3530975ed2af@nixpkgs.nixlore.dev>
In-Reply-To: <356953@nixpkgs.nixlore.dev>
References: <356953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356953/commits/3530975ed2afda58a89896f65d45b85636b8b958
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit adea5468dc8025149584f76a7e322c153c520b18)
---
 pkgs/applications/science/misc/root/5.nix     | 159 -----------
 .../science/misc/root/default.nix             | 251 ------------------
 .../misc/root/disable_libc_dicts_root5.patch  |  27 --
 .../root/purify_include_paths_root5.patch     | 204 --------------
 .../misc/root/root5-python311-fix.patch       |  17 --
 .../science/misc/root/setup-hook.sh           |  19 --
 .../science/misc/root/sw_vers.patch           |  86 ------
 .../science/misc/root/sw_vers_root5.patch     | 104 --------
 .../science/misc/root/tests/default.nix       |   4 -
 .../science/misc/root/tests/test-thisroot.nix |  48 ----
 pkgs/by-name/ro/root/package.nix              | 251 ++++++++++++++++++
 pkgs/by-name/ro/root/setup-hook.sh            |  19 ++
 pkgs/by-name/ro/root/sw_vers.patch            |  86 ++++++
 pkgs/by-name/ro/root/tests/default.nix        |   4 +
 pkgs/by-name/ro/root/tests/test-thisroot.nix  |  48 ++++
 .../ro/root5/disable_libc_dicts_root5.patch   |  27 ++
 pkgs/by-name/ro/root5/package.nix             | 159 +++++++++++
 .../ro/root5/purify_include_paths_root5.patch | 204 ++++++++++++++
 .../ro/root5/root5-python311-fix.patch        |  17 ++
 pkgs/by-name/ro/root5/setup-hook.sh           |  19 ++
 pkgs/by-name/ro/root5/sw_vers_root5.patch     | 104 ++++++++
 .../libraries/physics/hepmc3/default.nix      |   2 +-
 pkgs/top-level/all-packages.nix               |   6 -
 23 files changed, 939 insertions(+), 926 deletions(-)
 delete mode 100644 pkgs/applications/science/misc/root/5.nix
 delete mode 100644 pkgs/applications/science/misc/root/default.nix
 delete mode 100644 pkgs/applications/science/misc/root/disable_libc_dicts_root5.patch
 delete mode 100644 pkgs/applications/science/misc/root/purify_include_paths_root5.patch
 delete mode 100644 pkgs/applications/science/misc/root/root5-python311-fix.patch
 delete mode 100644 pkgs/applications/science/misc/root/setup-hook.sh
 delete mode 100644 pkgs/applications/science/misc/root/sw_vers.patch
 delete mode 100644 pkgs/applications/science/misc/root/sw_vers_root5.patch
 delete mode 100644 pkgs/applications/science/misc/root/tests/default.nix
 delete mode 100644 pkgs/applications/science/misc/root/tests/test-thisroot.nix
 create mode 100644 pkgs/by-name/ro/root/package.nix
 create mode 100644 pkgs/by-name/ro/root/setup-hook.sh
 create mode 100644 pkgs/by-name/ro/root/sw_vers.patch
 create mode 100644 pkgs/by-name/ro/root/tests/default.nix
 create mode 100644 pkgs/by-name/ro/root/tests/test-thisroot.nix
 create mode 100644 pkgs/by-name/ro/root5/disable_libc_dicts_root5.patch
 create mode 100644 pkgs/by-name/ro/root5/package.nix
 create mode 100644 pkgs/by-name/ro/root5/purify_include_paths_root5.patch
 create mode 100644 pkgs/by-name/ro/root5/root5-python311-fix.patch
 create mode 100644 pkgs/by-name/ro/root5/setup-hook.sh
 create mode 100644 pkgs/by-name/ro/root5/sw_vers_root5.patch

diff --git a/pkgs/applications/science/misc/root/5.nix b/pkgs/applications/science/misc/root/5.nix
deleted file mode 100644
index b6e27322f5c7..000000000000
--- a/pkgs/applications/science/misc/root/5.nix
+++ /dev/null
@@ -1,159 +0,0 @@
-{ lib
-, stdenv
-, fetchurl
-, fetchpatch
-, cmake
-, pcre
-, pkg-config
-, python3
-, libX11
-, libXpm
-, libXft
-, libXext
-, libGLU
-, libGL
-, zlib
-, libxml2
-, libxcrypt
-, lz4
-, xz
-, gsl
-, xxHash
-, noSplash ? false
-}:
-
-stdenv.mkDerivation rec {
-  pname = "root";
-  version = "5.34.38";
-
-  src = fetchurl {
-    url = "https://root.cern.ch/download/root_v${version}.source.tar.gz";
-    sha256 = "1ln448lszw4d6jmbdphkr2plwxxlhmjkla48vmmq750xc1lxlfrc";
-  };
-
-  nativeBuildInputs = [ cmake pkg-config ];
-  buildInputs = [ pcre python3 zlib libxml2 lz4 xz gsl xxHash libxcrypt ]
-    ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [ libX11 libXpm libXft libXext libGLU libGL ]
-  ;
-
-  patches = [
-    ./sw_vers_root5.patch
-
-    # prevents rootcint from looking in /usr/includes and such
-    ./purify_include_paths_root5.patch
-
-    # disable dictionary generation for stuff that includes libc headers
-    # our glibc requires a modern compiler
-    ./disable_libc_dicts_root5.patch
-
-    (fetchpatch {
-      name = "root5-gcc9-fix.patch";
-      url = "https://github.com/root-project/root/commit/348f30a6a3b5905ef734a7bd318bc0ee8bca6dc9.diff";
-      sha256 = "0dvrsrkpacyn5z87374swpy7aciv9a8s6m61b4iqd7a956r67rn3";
-    })
-    (fetchpatch {
-      name = "root5-gcc10-fix.patch";
-      url = "https://github.com/root-project/root/commit/3c243b18768d3c3501faf3ca4e4acfc071021350.diff";
-      sha256 = "1hjmgnp4zx6im8ps78673x0rrhmfyy1nffhgxjlfl1r2z8cq210z";
-    })
-    (fetchpatch {
-      name = "root5-python37-fix.patch";
-      url = "https://github.com/root-project/root/commit/c75458024082de0cc35b45505c652b8460a9e71b.patch";
-      sha256 = "sha256-A5zEjQE9OGPFp/L1HUs4NIdxQMRiwbwCRNWOLN2ENrM=";
-    })
-    # Backport Python 3.11 fix to v5 from v6.26
-    # https://github.com/root-project/root/commit/484deb056dacf768aba4954073b41105c431bffc
-    ./root5-python311-fix.patch
-  ];
-
-  # https://github.com/root-project/root/issues/13216
-  hardeningDisable = [ "fortify3" ];
-
-  preConfigure = ''
-    # binutils 2.37 fixes
-    fixupList=(
-      cint/demo/gl/make0
-      cint/demo/exception/Makefile
-      cint/demo/makecint/KRcc/Makefile
-      cint/demo/makecint/Stub2/Make2
-      cint/demo/makecint/Array/Makefile
-      cint/demo/makecint/DArray/Makefile
-      cint/demo/makecint/ReadFile/Makefile
-      cint/demo/makecint/stl/Makefile
-      cint/demo/makecint/Stub2/Make1
-      cint/cint/include/makemat
-      cint/cint/lib/WildCard/Makefile
-      cint/cint/include/make.arc
-      cint/cint/lib/qt/Makefile
-      cint/cint/lib/pthread/Makefile
-      graf2d/asimage/src/libAfterImage/Makefile.in
-    )
-    for toFix in "''${fixupList[@]}"; do
-      substituteInPlace "$toFix" --replace "clq" "cq"
-    done
-
-    patchShebangs build/unix/
-    ln -s ${lib.getDev stdenv.cc.libc}/include/AvailabilityMacros.h cint/cint/include/
-
-    # __malloc_hook is deprecated
-    substituteInPlace misc/memstat/src/TMemStatHook.cxx \
-      --replace "defined(R__GNU) && (defined(R__LINUX) || defined(__APPLE__))" \
-                "defined(R__GNU) && (defined(__APPLE__))"
-  ''
-  # Fix CINTSYSDIR for "build" version of rootcint
-  # This is probably a bug that breaks out-of-source builds
-  + ''
-    substituteInPlace cint/cint/src/loadfile.cxx\
-      --replace 'env = "cint";' 'env = "'`pwd`'/cint";'
-  '' + lib.optionalString noSplash ''
-    substituteInPlace rootx/src/rootx.cxx --replace "gNoLogo = false" "gNoLogo = true"
-  '';
-
-  cmakeFlags = [
-    "-Drpath=ON"
-    "-DCMAKE_INSTALL_LIBDIR=lib"
-    "-DCMAKE_INSTALL_INCLUDEDIR=include"
-    "-DCMAKE_CXX_FLAGS=-std=c++11"
-    "-Dalien=OFF"
-    "-Dbonjour=OFF"
-    "-Dcastor=OFF"
-    "-Dchirp=OFF"
-    "-Ddavix=OFF"
-    "-Ddcache=OFF"
-    "-Dfftw3=OFF"
-    "-Dfitsio=OFF"
-    "-Dfortran=OFF"
-    "-Dgfal=OFF"
-    "-Dgsl_shared=ON"
-    "-Dgviz=OFF"
-    "-Dhdfs=OFF"
-    "-Dkrb5=OFF"
-    "-Dldap=OFF"
-    "-Dmathmore=ON"
-    "-Dmonalisa=OFF"
-    "-Dmysql=OFF"
-    "-Dodbc=OFF"
-    "-Dopengl=ON"
-    "-Doracle=OFF"
-    "-Dpgsql=OFF"
-    "-Dpythia6=OFF"
-    "-Dpythia8=OFF"
-    "-Drfio=OFF"
-    "-Dsqlite=OFF"
-    "-Dssl=OFF"
-    "-Dxml=ON"
-    "-Dxrootd=OFF"
-  ]
-  ++ lib.optional ((!stdenv.hostPlatform.isDarwin) && (stdenv.cc.libc != null)) "-DC_INCLUDE_DIRS=${lib.getDev stdenv.cc.libc}/include";
-
-  setupHook = ./setup-hook.sh;
-
-  meta = with lib; {
-    homepage = "https://root.cern.ch/";
-    description = "Data analysis framework";
-    platforms = platforms.unix;
-    broken = !stdenv.hostPlatform.isx86_64 || stdenv.cc.isClang or false;
-    maintainers = with maintainers; [ veprbl ];
-    license = licenses.lgpl21;
-  };
-}
diff --git a/pkgs/applications/science/misc/root/default.nix b/pkgs/applications/science/misc/root/default.nix
deleted file mode 100644
index bb3386f11d3d..000000000000
--- a/pkgs/applications/science/misc/root/default.nix
+++ /dev/null
@@ -1,251 +0,0 @@
-{ stdenv
-, lib
-, callPackage
-, fetchgit
-, fetchurl
-, makeWrapper
-, writeText
-, apple-sdk
-, cmake
-, coreutils
-, git
-, davix
-, ftgl
-, gl2ps
-, glew
-, gnugrep
-, gnused
-, gsl
-, gtest
-, lapack
-, libX11
-, libXpm
-, libXft
-, libXext
-, libGLU
-, libGL
-, libxcrypt
-, libxml2
-, llvm_16
-, lsof
-, lz4
-, xz
-, man
-, openblas
-, openssl
-, pcre
-, nlohmann_json
-, pkg-config
-, procps
-, python
-, which
-, xxHash
-, zlib
-, zstd
-, giflib
-, libjpeg
-, libtiff
-, libpng
-, patchRcPathCsh
-, patchRcPathFish
-, patchRcPathPosix
-, tbb
-, xrootd
-}:
-
-stdenv.mkDerivation rec {
-  pname = "root";
-  version = "6.32.08";
-
-  passthru = {
-    tests = import ./tests { inherit callPackage; };
-  };
-
-  src = fetchurl {
-    url = "https://root.cern.ch/download/root_v${version}.source.tar.gz";
-    hash = "sha256-Ka1JRact/xoAnDJqZbb6XuJHhJiCMlHTzvhqLL63eyc=";
-  };
-
-  clad_src = fetchgit {
-    url = "https://github.com/vgvassilev/clad";
-    # Make sure that this is the same tag as in the ROOT build files!
-    # https://github.com/root-project/root/blob/master/interpreter/cling/tools/plugins/clad/CMakeLists.txt#L76
-    rev = "refs/tags/v1.7";
-    hash = "sha256-iKrZsuUerrlrjXBrxcTsFu/t0Pb0sa4UlfSwd1yhg3g=";
-  };
-
-  nativeBuildInputs = [ makeWrapper cmake pkg-config git ];
-  propagatedBuildInputs = [
-    nlohmann_json
-  ];
-  buildInputs = [
-    davix
-    ftgl
-    gl2ps
-    glew
-    pcre
-    zlib
-    zstd
-    lapack
-    libxcrypt
-    libxml2
-    llvm_16
-    lz4
-    xz
-    gsl
-    gtest
-    openblas
-    openssl
-    xxHash
-    giflib
-    libjpeg
-    libtiff
-    libpng
-    patchRcPathCsh
-    patchRcPathFish
-    patchRcPathPosix
-    python.pkgs.numpy
-    tbb
-    xrootd
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    apple-sdk.privateFrameworksHook
-  ]
-  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [ libX11 libXpm libXft libXext libGLU libGL ]
-  ;
-
-  patches = [
-    ./sw_vers.patch
-  ];
-
-  preConfigure = ''
-    for path in builtins/*; do
-      if [[ "$path" != "builtins/openui5" ]] && [[ "$path" != "builtins/rendercore" ]]; then
-        rm -rf "$path"
-      fi
-    done
-    substituteInPlace cmake/modules/SearchInstalledSoftware.cmake \
-      --replace-fail 'set(lcgpackages ' '#set(lcgpackages '
-
-    # We have to bypass the connection check, because it would disable clad.
-    # This should probably be fixed upstream with a flag to disable the
-    # connectivity check!
-    substituteInPlace CMakeLists.txt \
-      --replace-fail 'if(clad AND NO_CONNECTION)' 'if(FALSE)'
-    # Make sure that clad is not downloaded when building
-    substituteInPlace interpreter/cling/tools/plugins/clad/CMakeLists.txt \
-      --replace-fail 'UPDATE_COMMAND ""' 'SOURCE_DIR ${clad_src} DOWNLOAD_COMMAND "" UPDATE_COMMAND ""'
-    # Make sure that clad is finding the right llvm version
-    substituteInPlace interpreter/cling/tools/plugins/clad/CMakeLists.txt \
-      --replace-fail '-DLLVM_DIR=''${LLVM_BINARY_DIR}' '-DLLVM_DIR=${llvm_16.dev}/lib/cmake/llvm'
-
-    substituteInPlace interpreter/llvm-project/clang/tools/driver/CMakeLists.txt \
-      --replace-fail 'add_clang_symlink(''${link} clang)' ""
-
-    # Don't require textutil on macOS
-    : > cmake/modules/RootCPack.cmake
-
-    # Hardcode path to fix use with cmake
-    sed -i cmake/scripts/ROOTConfig.cmake.in \
-      -e '1iset(nlohmann_json_DIR "${nlohmann_json}/lib/cmake/nlohmann_json/")'
-
-    patchShebangs build/unix/
-  '' + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    # Eliminate impure reference to /System/Library/PrivateFrameworks
-    substituteInPlace core/macosx/CMakeLists.txt \
-      --replace-fail "-F/System/Library/PrivateFrameworks " ""
-  '' + lib.optionalString (stdenv.hostPlatform.isDarwin && lib.versionAtLeast stdenv.hostPlatform.darwinMinVersion "11") ''
-    MACOSX_DEPLOYMENT_TARGET=10.16
-  '';
-
-  cmakeFlags = [
-    "-DCMAKE_INSTALL_BINDIR=bin"
-    "-DCMAKE_INSTALL_LIBDIR=lib"
-    "-DCMAKE_INSTALL_INCLUDEDIR=include"
-    "-Dbuiltin_llvm=OFF"
-    "-Dfail-on-missing=ON"
-    "-Dfitsio=OFF"
-    "-Dgnuinstall=ON"
-    "-Dmathmore=ON"
-    "-Dmysql=OFF"
-    "-Dpgsql=OFF"
-    "-Dsqlite=OFF"
-    "-Dvdt=OFF"
-  ]
-  ++ lib.optional ((!stdenv.hostPlatform.isDarwin) && (stdenv.cc.libc != null)) "-DC_INCLUDE_DIRS=${lib.getDev stdenv.cc.libc}/include"
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    # fatal error: module map file '/nix/store/<hash>-Libsystem-osx-10.12.6/include/module.modulemap' not found
-    # fatal error: could not build module '_Builtin_intrinsics'
-    "-Druntime_cxxmodules=OFF"
-  ];
-
-  postInstall = ''
-    for prog in rootbrowse rootcp rooteventselector rootls rootmkdir rootmv rootprint rootrm rootslimtree; do
-      wrapProgram "$out/bin/$prog" \
-        --set PYTHONPATH "$out/lib"
-    done
-
-    # Make ldd and sed available to the ROOT executable by prefixing PATH.
-    wrapProgram "$out/bin/root" \
-      --prefix PATH : "${lib.makeBinPath [
-        gnused # sed
-        stdenv.cc # c++ ld etc.
-        stdenv.cc.libc # ldd
-      ]}"
-
-    # Patch thisroot.{sh,csh,fish}
-
-    # The main target of `thisroot.sh` is "bash-like shells",
-    # but it also need to support Bash-less POSIX shell like dash,
-    # as they are mentioned in `thisroot.sh`.
-
-    patchRcPathPosix "$out/bin/thisroot.sh" "${lib.makeBinPath [
-      coreutils # dirname tail
-      gnugrep # grep
-      gnused # sed
-      lsof # lsof
-      man # manpath
-      procps # ps
-      which # which
-    ]}"
-    patchRcPathCsh "$out/bin/thisroot.csh" "${lib.makeBinPath [
-      coreutils
-      gnugrep
-      gnused
-      lsof # lsof
-      man
-      which
-    ]}"
-    patchRcPathFish "$out/bin/thisroot.fish" "${lib.makeBinPath [
-      coreutils
-      man
-      which
-    ]}"
-  '';
-
-  # error: aligned allocation function of type 'void *(std::size_t, std::align_val_t)' is only available on macOS 10.13 or newer
-  env.CXXFLAGS = lib.optionalString (stdenv.hostPlatform.system == "x86_64-darwin") "-faligned-allocation";
-
-  # workaround for
-  # https://github.com/root-project/root/issues/14778
-  env.NIX_LDFLAGS = lib.optionalString (!stdenv.isDarwin) "--version-script,${writeText "version.map" "ROOT { global: *; };"}";
-
-  # To use the debug information on the fly (without installation)
-  # add the outPath of root.debug into NIX_DEBUG_INFO_DIRS (in PATH-like format)
-  # and make sure that gdb from Nixpkgs can be found in PATH.
-  #
-  # Darwin currently fails to support it (#203380)
-  # we set it to true hoping to benefit from the future fix.
-  # Before that, please make sure if root.debug exists before using it.
-  separateDebugInfo = true;
-
-  setupHook = ./setup-hook.sh;
-
-  meta = with lib; {
-    homepage = "https://root.cern/";
-    description = "Data analysis framework";
-    platforms = platforms.unix;
-    maintainers = [ maintainers.guitargeek maintainers.veprbl ];
-    license = licenses.lgpl21;
-  };
-}
diff --git a/pkgs/applications/science/misc/root/disable_libc_dicts_root5.patch b/pkgs/applications/science/misc/root/disable_libc_dicts_root5.patch
deleted file mode 100644
index abd6222847ef..000000000000
--- a/pkgs/applications/science/misc/root/disable_libc_dicts_root5.patch
+++ /dev/null
@@ -1,27 +0,0 @@
-diff --git a/cint/ROOT/CMakeLists.txt b/cint/ROOT/CMakeLists.txt
---- a/cint/ROOT/CMakeLists.txt
-+++ b/cint/ROOT/CMakeLists.txt
-@@ -47,21 +47,13 @@ set(CINTSTLDLLHEADERS
-     ${CMAKE_SOURCE_DIR}/cint/cint/lib/stdstrct/stdcxxfunc.h
-   )
- set(CINTINCDLLNAMES 
--    stdfunc 
-+#    stdfunc 
- #    stdcxxfunc
-    )
- set(CINTINCDLLHEADERS
--    ${CMAKE_SOURCE_DIR}/cint/cint/lib/stdstrct/stdfunc.h 
-+#    ${CMAKE_SOURCE_DIR}/cint/cint/lib/stdstrct/stdfunc.h 
- #    ${CMAKE_SOURCE_DIR}/cint/cint/lib/stdstrct/stdcxxfunc.h
-    )
--if(NOT WIN32)
--  set(CINTSTLDLLNAMES ${CINTSTLDLLNAMES}  valarray)
--  set(CINTSTLDLLHEADERS ${CINTSTLDLLHEADERS} ${CINTDLLDIR}/vary.h)
--  set(CINTINCDLLNAMES ${CINTINCDLLNAMES} posix ipc)
--  set(CINTINCDLLHEADERS ${CINTINCDLLHEADERS} 
--    ${CMAKE_SOURCE_DIR}/cint/cint/lib/posix/exten.h 
--    ${CMAKE_SOURCE_DIR}/cint/cint/lib/ipc/ipcif.h)
--endif()
- 
- set(CINTBUILDLOADER
-     vector 
diff --git a/pkgs/applications/science/misc/root/purify_include_paths_root5.patch b/pkgs/applications/science/misc/root/purify_include_paths_root5.patch
deleted file mode 100644
index 6773603b8ad3..000000000000
--- a/pkgs/applications/science/misc/root/purify_include_paths_root5.patch
+++ /dev/null
@@ -1,204 +0,0 @@
-diff --git a/cint/cint/src/loadfile.cxx b/cint/cint/src/loadfile.cxx
---- a/cint/cint/src/loadfile.cxx
-+++ b/cint/cint/src/loadfile.cxx
-@@ -1365,92 +1365,6 @@ int G__statfilename(const char *filenamein, struct stat *statBuf,
-          }
-       }         
- #endif /* G__EDU_VERSION */
--      
--#ifdef G__VISUAL
--      /**********************************************
--       * try /msdev/include
--       **********************************************/
--      if('\0'!=G__cintsysdir[0]) {
--         workname.Format("/msdev/include/%s%s",filename(),addpost[i2]);
--         res = stat( workname, statBuf );         
--         if (res==0) {
--            if (fullPath) fullPath->Swap(workname);
--            return res;
--         }
--      }
--#endif /* G__VISUAL */
--         
--#ifdef G__SYMANTEC
--      /**********************************************
--       * try /sc/include
--       **********************************************/
--      if('\0'!=G__cintsysdir[0]) {
--         workname.Format("/sc/include/%s%s",filename(),addpost[i2]);
--         res = stat( workname, statBuf );         
--         if (res==0) {
--            if (fullPath) fullPath->Swap(workname);
--            return res;
--         }
--      }
--#endif // G__SYMANTEC
--         
--#ifndef G__WIN32
--      /**********************************************
--       * try /usr/include/filename
--       **********************************************/
--      if('\0'!=G__cintsysdir[0]) {
--         workname.Format("/usr/include/%s%s",filename(),addpost[i2]);
--         res = stat( workname, statBuf );         
--         if (res==0) {
--            if (fullPath) fullPath->Swap(workname);
--            return res;
--         }
--      }
--#endif
--      
--#ifdef __GNUC__
--      /**********************************************
--       * try /usr/include/g++/filename
--       **********************************************/
--      if('\0'!=G__cintsysdir[0]) {
--         workname.Format("/usr/include/g++/%s%s",filename(),addpost[i2]);
--         res = stat( workname, statBuf );         
--         if (res==0) {
--            if (fullPath) fullPath->Swap(workname);
--            return res;
--         }
--      }
--#endif /* __GNUC__ */
--      
--#ifndef G__WIN32
--      /* #ifdef __hpux */
--      /**********************************************
--       * try /usr/include/CC/filename
--       **********************************************/
--      if('\0'!=G__cintsysdir[0]) {
--         workname.Format("/usr/include/CC/%s%s",filename(),addpost[i2]);
--         res = stat( workname, statBuf );         
--         if (res==0) {
--            if (fullPath) fullPath->Swap(workname);
--            return res;
--         }
--      }         
--#endif
--         
--#ifndef G__WIN32
--      /**********************************************
--       * try /usr/include/codelibs/filename
--       **********************************************/
--      if('\0'!=G__cintsysdir[0]) {
--         workname.Format("/usr/include/codelibs/%s%s"
--                         ,filename(),addpost[i2]);
--         res = stat( workname, statBuf );         
--         if (res==0) {
--            if (fullPath) fullPath->Swap(workname);
--            return res;
--         }
--      }
--#endif
-    }
-    return -1;
- }
-@@ -1960,107 +1874,6 @@ int G__loadfile(const char *filenamein)
-       }
-       if(G__ifile.fp) break;
- #endif /* G__EDU_VERSION */
--
--#ifdef G__VISUAL
--      /**********************************************
--       * try /msdev/include
--       **********************************************/
--      if('\0'!=G__cintsysdir[0]) {
--         G__snprintf(G__ifile.name,G__MAXFILENAME,"/msdev/include/%s%s",filename(),addpost[i2]);
--#ifndef G__WIN32
--        G__ifile.fp = fopen(G__ifile.name,"r");
--#else
--        G__ifile.fp = fopen(G__ifile.name,"rb");
--#endif
--        G__globalcomp=G__store_globalcomp;
--      }
--      if(G__ifile.fp) break;
--#endif /* G__VISUAL */
--
--#ifdef G__SYMANTEC
--      /**********************************************
--       * try /sc/include
--       **********************************************/
--      if('\0'!=G__cintsysdir[0]) {
--         G__snprintf(G__ifile.name,G__MAXFILENAME,"/sc/include/%s%s",filename(),addpost[i2]);
--#ifndef G__WIN32
--        G__ifile.fp = fopen(G__ifile.name,"r");
--#else
--        G__ifile.fp = fopen(G__ifile.name,"rb");
--#endif
--        G__globalcomp=G__store_globalcomp;
--      }
--      if(G__ifile.fp) break;
--#endif /* G__SYMANTEC */
--
--#ifndef G__WIN32
--      /**********************************************
--       * try /usr/include/filename
--       **********************************************/
--      if('\0'!=G__cintsysdir[0]) {
--         G__snprintf(G__ifile.name,G__MAXFILENAME,"/usr/include/%s%s",filename(),addpost[i2]);
--#ifndef G__WIN32
--        G__ifile.fp = fopen(G__ifile.name,"r");
--#else
--        G__ifile.fp = fopen(G__ifile.name,"rb");
--#endif
--        G__globalcomp=G__store_globalcomp;
--      }
--      if(G__ifile.fp) break;
--#endif
--
--#ifdef __GNUC__
--      /**********************************************
--       * try /usr/include/g++/filename
--       **********************************************/
--      if('\0'!=G__cintsysdir[0]) {
--         G__snprintf(G__ifile.name,G__MAXFILENAME,"/usr/include/g++/%s%s",filename(),addpost[i2]);
--#ifndef G__WIN32
--        G__ifile.fp = fopen(G__ifile.name,"r");
--#else
--        G__ifile.fp = fopen(G__ifile.name,"rb");
--#endif
--        G__globalcomp=G__store_globalcomp;
--      }
--      if(G__ifile.fp) break;
--#endif /* __GNUC__ */
--
--#ifndef G__WIN32
--/* #ifdef __hpux */
--      /**********************************************
--       * try /usr/include/CC/filename
--       **********************************************/
--      if('\0'!=G__cintsysdir[0]) {
--         G__snprintf(G__ifile.name,G__MAXFILENAME,"/usr/include/CC/%s%s",filename(),addpost[i2]);
--#ifndef G__WIN32
--        G__ifile.fp = fopen(G__ifile.name,"r");
--#else
--        G__ifile.fp = fopen(G__ifile.name,"rb");
--#endif
--        G__globalcomp=G__store_globalcomp;
--      }
--      if(G__ifile.fp) break;
--/* #endif __hpux */
--#endif
--
--#ifndef G__WIN32
--/* #ifdef __hpux */
--      /**********************************************
--       * try /usr/include/codelibs/filename
--       **********************************************/
--      if('\0'!=G__cintsysdir[0]) {
--        G__snprintf(G__ifile.name,G__MAXFILENAME,"/usr/include/codelibs/%s%s"
--                    ,filename(),addpost[i2]);
--#ifndef G__WIN32
--        G__ifile.fp = fopen(G__ifile.name,"r");
--#else
--        G__ifile.fp = fopen(G__ifile.name,"rb");
--#endif
--        G__globalcomp=G__store_globalcomp;
--      }
--      if(G__ifile.fp) break;
--/* #endif __hpux */
--#endif
-     }
-   }
- 
diff --git a/pkgs/applications/science/misc/root/root5-python311-fix.patch b/pkgs/applications/science/misc/root/root5-python311-fix.patch
deleted file mode 100644
index 3005b3a73f9b..000000000000
--- a/pkgs/applications/science/misc/root/root5-python311-fix.patch
+++ /dev/null
@@ -1,17 +0,0 @@
-diff --git a/bindings/pyroot/src/MethodProxy.cxx b/bindings/pyroot/src/MethodProxy.cxx
---- a/bindings/pyroot/src/MethodProxy.cxx
-+++ b/bindings/pyroot/src/MethodProxy.cxx
-@@ -4,10 +4,10 @@
- // Bindings
- #include "PyROOT.h"
- #include "structmember.h"    // from Python
--#if PY_VERSION_HEX >= 0x02050000
--#include "code.h"            // from Python
--#else
-+#if PY_VERSION_HEX < 0x02050000
- #include "compile.h"         // from Python
-+#elif PY_VERSION_HEX < 0x030b0000
-+#include "code.h"            // from Python
- #endif
- #ifndef CO_NOFREE
- // python2.2 does not have CO_NOFREE defined
diff --git a/pkgs/applications/science/misc/root/setup-hook.sh b/pkgs/applications/science/misc/root/setup-hook.sh
deleted file mode 100644
index 7affd21012eb..000000000000
--- a/pkgs/applications/science/misc/root/setup-hook.sh
+++ /dev/null
@@ -1,19 +0,0 @@
-thisroot () {
-    # Workaround thisroot.sh dependency on man
-    if [ -z "${MANPATH-}" ]; then
-        MANPATH=:
-    fi
-    local oldOpts="-u"
-    shopt -qo nounset || oldOpts="+u"
-    set +u
-    source @out@/bin/thisroot.sh
-    set "$oldOpts"
-}
-
-postHooks+=(thisroot)
-
-addRootIncludePath() {
-    addToSearchPath ROOT_INCLUDE_PATH $1/include
-}
-
-addEnvHooks "$targetOffset" addRootIncludePath
diff --git a/pkgs/applications/science/misc/root/sw_vers.patch b/pkgs/applications/science/misc/root/sw_vers.patch
deleted file mode 100644
index 2a0fcd757719..000000000000
--- a/pkgs/applications/science/misc/root/sw_vers.patch
+++ /dev/null
@@ -1,86 +0,0 @@
-diff a/cmake/modules/SetUpMacOS.cmake b/cmake/modules/SetUpMacOS.cmake
---- a/cmake/modules/SetUpMacOS.cmake
-+++ b/cmake/modules/SetUpMacOS.cmake
-@@ -8,17 +8,10 @@
- set(ROOT_PLATFORM macosx)
- 
- if (CMAKE_SYSTEM_NAME MATCHES Darwin)
--  EXECUTE_PROCESS(COMMAND sw_vers "-productVersion"
--                  COMMAND cut -d . -f 1-2
--                  OUTPUT_VARIABLE MACOSX_VERSION OUTPUT_STRIP_TRAILING_WHITESPACE)
--
-   MESSAGE(STATUS "Found a macOS system ${MACOSX_VERSION}")
- 
--  if(MACOSX_VERSION VERSION_GREATER 10.7 AND ${CMAKE_CXX_COMPILER_ID} MATCHES Clang)
-     set(libcxx ON CACHE BOOL "Build using libc++" FORCE)
--  endif()
- 
--  if(MACOSX_VERSION VERSION_GREATER 10.4)
-     #TODO: check haveconfig and rpath -> set rpath true
-     #TODO: check Thread, define link command
-     #TODO: more stuff check configure script
-@@ -37,22 +30,7 @@
-        SET(CMAKE_SHARED_LIBRARY_CREATE_CXX_FLAGS "${CMAKE_SHARED_LIBRARY_CREATE_CXX_FLAGS} -m64")
-        SET(CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS} -m64")
-        SET(CMAKE_C_FLAGS "${CMAKE_C_FLAGS} -m64")
--    else()
--       SET(CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS} -m32")
--       SET(CMAKE_C_FLAGS "${CMAKE_C_FLAGS} -m32")
--       SET(CMAKE_Fortran_FLAGS "${CMAKE_Fortran_FLAGS} -m32")
-     endif()
--  endif()
--
--  if(MACOSX_VERSION VERSION_GREATER 10.6)
--    set(MACOSX_SSL_DEPRECATED ON)
--  endif()
--  if(MACOSX_VERSION VERSION_GREATER 10.7)
--    set(MACOSX_ODBC_DEPRECATED ON)
--  endif()
--  if(MACOSX_VERSION VERSION_GREATER 10.8)
--    set(MACOSX_GLU_DEPRECATED ON)
--  endif()
- 
-   if (CMAKE_COMPILER_IS_GNUCXX)
-      SET(CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS} -pipe -W -Wshadow -Wall -Woverloaded-virtual -fsigned-char -fno-common")
-@@ -96,7 +74,6 @@
-   endif()
- 
-   #---Set Linker flags----------------------------------------------------------------------
--  set(CMAKE_EXE_LINKER_FLAGS "${CMAKE_EXE_LINKER_FLAGS} -mmacosx-version-min=${MACOSX_VERSION}")
- else (CMAKE_SYSTEM_NAME MATCHES Darwin)
-   MESSAGE(FATAL_ERROR "There is no setup for this this Apple system up to now. Don't know what to do. Stop cmake at this point.")
- endif (CMAKE_SYSTEM_NAME MATCHES Darwin)
-diff a/config/root-config.in b/config/root-config.in
---- a/config/root-config.in
-+++ b/config/root-config.in
-@@ -307,12 +307,6 @@
-    ;;
- macosx64|macosxarm64)
-    # MacOS X with gcc (GNU cc v4.x) in 64 bit mode
--   macosx_major=`sw_vers | sed -n 's/ProductVersion://p' | cut -d . -f 1 | sed -e 's/^[[:space:]]*//'`
--   macosx_minor=`sw_vers | sed -n 's/ProductVersion://p' | cut -d . -f 2`
--   # cannot find the one linked to libGraf if relocated after built
--   if [ $macosx_major -eq 10 -a $macosx_minor -le 4 ]; then
--      rootlibs="$rootlibs -lfreetype"
--   fi
-    auxcflags="${cxxversionflag} -m64"
-    auxldflags="-m64"
-    auxlibs="-lm -ldl"
-@@ -387,17 +381,11 @@
-    done
-    ;;
- macosx*)
--   if [ \( $macosx_major -eq 10 -a $macosx_minor -ge 5 \) -o $macosx_major -gt 10  ]; then
-       auxcflags="-pthread $auxcflags"
-       auxlibs="-lpthread $auxlibs"
--   else
--      auxlibs="-lpthread $auxlibs"
--   fi
-    for f in $features ; do
-       if test "x$f" = "xrpath" ; then
--         if [ \( $macosx_major -eq 10 -a $macosx_minor -ge 5 \) -o $macosx_major -gt 10  ]; then
-             auxlibs="-Wl,-rpath,$libdir $auxlibs"
--         fi
-       fi
-       if test "x$f" = "xlibcxx" ; then
-          auxcflags="-stdlib=libc++ $auxcflags"
diff --git a/pkgs/applications/science/misc/root/sw_vers_root5.patch b/pkgs/applications/science/misc/root/sw_vers_root5.patch
deleted file mode 100644
index f044bed91f3d..000000000000
--- a/pkgs/applications/science/misc/root/sw_vers_root5.patch
+++ /dev/null
@@ -1,104 +0,0 @@
-diff --git a/build/unix/compiledata.sh b/build/unix/compiledata.sh
---- a/build/unix/compiledata.sh
-+++ b/build/unix/compiledata.sh
-@@ -49,7 +49,7 @@ fi
- 
- if [ "$ARCH" = "macosx" ] || [ "$ARCH" = "macosx64" ] || \
-    [ "$ARCH" = "macosxicc" ]; then
--   macosx_minor=`sw_vers | sed -n 's/ProductVersion://p' | cut -d . -f 2`
-+   macosx_minor=7
-    SOEXT="so"
-    if [ $macosx_minor -ge 5 ]; then
-       if [ "x`echo $SOFLAGS | grep -- '-install_name'`" != "x" ]; then
-diff --git a/cmake/modules/SetUpMacOS.cmake b/cmake/modules/SetUpMacOS.cmake
---- a/cmake/modules/SetUpMacOS.cmake
-+++ b/cmake/modules/SetUpMacOS.cmake
-@@ -12,25 +12,11 @@ set(CMAKE_PREFIX_PATH ${CMAKE_PREFIX_PATH} /usr/X11R6)
- #---------------------------------------------------------------------------------------------------------
- 
- if (CMAKE_SYSTEM_NAME MATCHES Darwin)
--  EXECUTE_PROCESS(COMMAND sw_vers "-productVersion"
--                  COMMAND cut -d . -f 1-2
--                  OUTPUT_VARIABLE MACOSX_VERSION OUTPUT_STRIP_TRAILING_WHITESPACE)
--  MESSAGE(STATUS "Found a Mac OS X System ${MACOSX_VERSION}")
--  EXECUTE_PROCESS(COMMAND sw_vers "-productVersion"
--                  COMMAND cut -d . -f 2
--                  OUTPUT_VARIABLE MACOSX_MINOR OUTPUT_STRIP_TRAILING_WHITESPACE)
--
--  if(MACOSX_VERSION VERSION_GREATER 10.7 AND ${CMAKE_CXX_COMPILER_ID} STREQUAL Clang)
-     set(libcxx ON CACHE BOOL "Build using libc++" FORCE)
--  endif()
- 
--  if(${MACOSX_MINOR} GREATER 4)
-     #TODO: check haveconfig and rpath -> set rpath true
-     #TODO: check Thread, define link command
-     #TODO: more stuff check configure script
--    execute_process(COMMAND /usr/sbin/sysctl machdep.cpu.extfeatures OUTPUT_VARIABLE SYSCTL_OUTPUT)
--    if(${SYSCTL_OUTPUT} MATCHES 64)
--       MESSAGE(STATUS "Found a 64bit system")
-        set(ROOT_ARCHITECTURE macosx64)
-        SET(CMAKE_SHARED_LINKER_FLAGS "${CMAKE_SHARED_LINKER_FLAGS}")
-        SET(CMAKE_SHARED_LIBRARY_CREATE_C_FLAGS "${CMAKE_SHARED_LIBRARY_CREATE_C_FLAGS} -m64")
-@@ -38,28 +24,6 @@ if (CMAKE_SYSTEM_NAME MATCHES Darwin)
-        SET(CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS} -m64")
-        SET(CMAKE_C_FLAGS "${CMAKE_C_FLAGS} -m64")
-        SET(CMAKE_FORTRAN_FLAGS "${CMAKE_FORTRAN_FLAGS} -m64")
--    else(${SYSCTL_OUTPUT} MATCHES 64)
--       MESSAGE(STATUS "Found a 32bit system")
--       SET(CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS} -m32")
--       SET(CMAKE_C_FLAGS "${CMAKE_C_FLAGS} -m32")
--       SET(CMAKE_FORTRAN_FLAGS "${CMAKE_FORTRAN_FLAGS} -m32")
--    endif(${SYSCTL_OUTPUT} MATCHES 64)
--  endif()
--
--  if(MACOSX_VERSION VERSION_GREATER 10.6)
--    set(MACOSX_SSL_DEPRECATED ON)
--  endif()
--  if(MACOSX_VERSION VERSION_GREATER 10.7)
--    set(MACOSX_ODBC_DEPRECATED ON)
--  endif()
--  if(MACOSX_VERSION VERSION_GREATER 10.8)
--    set(MACOSX_GLU_DEPRECATED ON)
--    set(MACOSX_KRB5_DEPRECATED ON)
--    set(MACOSX_TMPNAM_DEPRECATED ON)
--  endif()
--  if(MACOSX_VERSION VERSION_GREATER 10.9)
--    set(MACOSX_LDAP_DEPRECATED ON)
--  endif()
- 
-   if (CMAKE_COMPILER_IS_GNUCXX)
-      message(STATUS "Found GNU compiler collection")
-@@ -132,7 +96,7 @@ if (CMAKE_SYSTEM_NAME MATCHES Darwin)
-   endif()
- 
-   #---Set Linker flags----------------------------------------------------------------------
--  set(CMAKE_EXE_LINKER_FLAGS "${CMAKE_EXE_LINKER_FLAGS}  -mmacosx-version-min=${MACOSX_VERSION} -Wl,-rpath,@loader_path/../lib")
-+  set(CMAKE_EXE_LINKER_FLAGS "${CMAKE_EXE_LINKER_FLAGS} -Wl,-rpath,@loader_path/../lib")
- 
- 
- else (CMAKE_SYSTEM_NAME MATCHES Darwin)
-diff --git a/config/root-config.in b/config/root-config.in
---- a/config/root-config.in
-+++ b/config/root-config.in
-@@ -391,7 +391,7 @@ macosxicc)
-    ;;
- macosx64)
-    # MacOS X with gcc (GNU cc v4.x) in 64 bit mode
--   macosx_minor=`sw_vers | sed -n 's/ProductVersion://p' | cut -d . -f 2`
-+   macosx_minor=7
-    # cannot find the one linked to libGraf if relocated after built
-    if [ $macosx_minor -le 4 ]; then
-       rootlibs="$rootlibs -lfreetype"
-diff --git a/cint/ROOT/CMakeLists.txt b/cint/ROOT/CMakeLists.txt
---- a/cint/ROOT/CMakeLists.txt
-+++ b/cint/ROOT/CMakeLists.txt
-@@ -232,9 +232,7 @@ foreach(_name ${CINTINCDLLNAMES})
-                        DEPENDS ${HEADER_OUTPUT_PATH}/systypes.h
-                       )
-
--    if(MACOSX_MINOR GREATER 4)
-       set(_ExtraFlag "-D__DARWIN_UNIX03")
--    endif()
-
-     add_custom_command(OUTPUT ${OutFileName}
-                        COMMAND cint_tmp -K -w1 -z${_name} -n${OutFileName} -D__MAKECINT__ -DG__MAKECINT ${_ExtraFlag} -c-2 -Z0 ${InFileName} ${AdditionalHeaderFiles} ${CMAKE_BINARY_DIR}/cint/cint/include/sys/types.h ${CMAKE_SOURCE_DIR}/cint/cint/lib/posix/posix.h
\ No newline at end of file
diff --git a/pkgs/applications/science/misc/root/tests/default.nix b/pkgs/applications/science/misc/root/tests/default.nix
deleted file mode 100644
index 9d2da2533f7f..000000000000
--- a/pkgs/applications/science/misc/root/tests/default.nix
+++ /dev/null
@@ -1,4 +0,0 @@
-{ callPackage }:
-{
-  test-thisroot = callPackage ./test-thisroot.nix { };
-}
diff --git a/pkgs/applications/science/misc/root/tests/test-thisroot.nix b/pkgs/applications/science/misc/root/tests/test-thisroot.nix
deleted file mode 100644
index 3610e23acbff..000000000000
--- a/pkgs/applications/science/misc/root/tests/test-thisroot.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{ lib
-, runCommand
-, root
-, bash
-, fish
-, tcsh
-, zsh
-}: runCommand "test-thisroot"
-{
-  meta = with lib; {
-    description = "Test for root thisroot.* sourcing";
-    maintainers = unique ((with maintainers; [ ShamrockLee ]) ++ root.meta.maintainers);
-  };
-}
-  ''
-    set -eu -o pipefail
-    declare -a shellNameArray shellOutpathArray sourcefileNameArray sourceCommandArray
-    shellNameArray=( bash zsh tcsh fish )
-    shellOutpathArray=( "${bash}" "${zsh}" "${tcsh}" "${fish}")
-    sourcefileNameArray=( thisroot.sh thisroot.sh thisroot.csh thisroot.fish )
-    sourceCommandArray=( "source" "source" "source" "source" )
-    debugFlagstrArray=( "-e" "-e" "-e" "" )
-    nShellToTest="''${#shellNameArray[@]}"
-    if [[ "''${#shellOutpathArray[@]}" -ne "$nShellToTest" ]] \
-      || [[ "''${#sourcefileNameArray[@]}" -ne "$nShellToTest" ]] \
-      || [[ "''${#sourceCommandArray[@]}" -ne "$nShellToTest" ]] \
-      || [[ "''${#debugFlagstrArray[@]}" -ne "$nShellToTest" ]]
-    then
-      echo "error: Lengths of test parameter arrays doesn't match." >&2
-      exit 1
-    fi
-    typePExpect="${root}/bin/root"
-    for ((i=0; i<$nShellToTest; ++i)); do
-      tryCommand="''${sourceCommandArray[$i]} \"${root}/bin/''${sourcefileNameArray[$i]}\""
-      echo "Testing ''${shellNameArray[$i]} $tryCommand"
-      # Home directory for Fish
-      HOME_TEMP="$(mktemp -d temporary_home_XXXXXX)"
-      binPATHGot="$(PATH="''${shellOutpathArray[$i]}/bin" HOME=$HOME_TEMP "''${shellNameArray[$i]}" ''${debugFlagstrArray[$i]} -c "$tryCommand && echo \"\$PATH\"")"
-      rm -r "$HOME_TEMP"
-      typePGot="$(PATH="$binPATHGot" type -p root)"
-      if [[ "$typePGot" != "$typePExpect" ]]; then
-        echo "error: Got PATH \"$binPATHGot\", in which the root executable path is \"$typePGot\". Expect root executable path \"$typePExpect\"." >&2
-        exit 1
-      fi
-    done
-    echo "test-thisroot pass!"
-    touch "$out"
-  ''
diff --git a/pkgs/by-name/ro/root/package.nix b/pkgs/by-name/ro/root/package.nix
new file mode 100644
index 000000000000..4e56d1029fcd
--- /dev/null
+++ b/pkgs/by-name/ro/root/package.nix
@@ -0,0 +1,251 @@
+{ stdenv
+, lib
+, callPackage
+, fetchgit
+, fetchurl
+, makeWrapper
+, writeText
+, apple-sdk
+, cmake
+, coreutils
+, git
+, davix
+, ftgl
+, gl2ps
+, glew
+, gnugrep
+, gnused
+, gsl
+, gtest
+, lapack
+, libX11
+, libXpm
+, libXft
+, libXext
+, libGLU
+, libGL
+, libxcrypt
+, libxml2
+, llvm_16
+, lsof
+, lz4
+, xz
+, man
+, openblas
+, openssl
+, pcre
+, nlohmann_json
+, pkg-config
+, procps
+, python3
+, which
+, xxHash
+, zlib
+, zstd
+, giflib
+, libjpeg
+, libtiff
+, libpng
+, patchRcPathCsh
+, patchRcPathFish
+, patchRcPathPosix
+, tbb
+, xrootd
+}:
+
+stdenv.mkDerivation rec {
+  pname = "root";
+  version = "6.32.08";
+
+  passthru = {
+    tests = import ./tests { inherit callPackage; };
+  };
+
+  src = fetchurl {
+    url = "https://root.cern.ch/download/root_v${version}.source.tar.gz";
+    hash = "sha256-Ka1JRact/xoAnDJqZbb6XuJHhJiCMlHTzvhqLL63eyc=";
+  };
+
+  clad_src = fetchgit {
+    url = "https://github.com/vgvassilev/clad";
+    # Make sure that this is the same tag as in the ROOT build files!
+    # https://github.com/root-project/root/blob/master/interpreter/cling/tools/plugins/clad/CMakeLists.txt#L76
+    rev = "refs/tags/v1.7";
+    hash = "sha256-iKrZsuUerrlrjXBrxcTsFu/t0Pb0sa4UlfSwd1yhg3g=";
+  };
+
+  nativeBuildInputs = [ makeWrapper cmake pkg-config git ];
+  propagatedBuildInputs = [
+    nlohmann_json
+  ];
+  buildInputs = [
+    davix
+    ftgl
+    gl2ps
+    glew
+    pcre
+    zlib
+    zstd
+    lapack
+    libxcrypt
+    libxml2
+    llvm_16
+    lz4
+    xz
+    gsl
+    gtest
+    openblas
+    openssl
+    xxHash
+    giflib
+    libjpeg
+    libtiff
+    libpng
+    patchRcPathCsh
+    patchRcPathFish
+    patchRcPathPosix
+    python3.pkgs.numpy
+    tbb
+    xrootd
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    apple-sdk.privateFrameworksHook
+  ]
+  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [ libX11 libXpm libXft libXext libGLU libGL ]
+  ;
+
+  patches = [
+    ./sw_vers.patch
+  ];
+
+  preConfigure = ''
+    for path in builtins/*; do
+      if [[ "$path" != "builtins/openui5" ]] && [[ "$path" != "builtins/rendercore" ]]; then
+        rm -rf "$path"
+      fi
+    done
+    substituteInPlace cmake/modules/SearchInstalledSoftware.cmake \
+      --replace-fail 'set(lcgpackages ' '#set(lcgpackages '
+
+    # We have to bypass the connection check, because it would disable clad.
+    # This should probably be fixed upstream with a flag to disable the
+    # connectivity check!
+    substituteInPlace CMakeLists.txt \
+      --replace-fail 'if(clad AND NO_CONNECTION)' 'if(FALSE)'
+    # Make sure that clad is not downloaded when building
+    substituteInPlace interpreter/cling/tools/plugins/clad/CMakeLists.txt \
+      --replace-fail 'UPDATE_COMMAND ""' 'SOURCE_DIR ${clad_src} DOWNLOAD_COMMAND "" UPDATE_COMMAND ""'
+    # Make sure that clad is finding the right llvm version
+    substituteInPlace interpreter/cling/tools/plugins/clad/CMakeLists.txt \
+      --replace-fail '-DLLVM_DIR=''${LLVM_BINARY_DIR}' '-DLLVM_DIR=${llvm_16.dev}/lib/cmake/llvm'
+
+    substituteInPlace interpreter/llvm-project/clang/tools/driver/CMakeLists.txt \
+      --replace-fail 'add_clang_symlink(''${link} clang)' ""
+
+    # Don't require textutil on macOS
+    : > cmake/modules/RootCPack.cmake
+
+    # Hardcode path to fix use with cmake
+    sed -i cmake/scripts/ROOTConfig.cmake.in \
+      -e '1iset(nlohmann_json_DIR "${nlohmann_json}/lib/cmake/nlohmann_json/")'
+
+    patchShebangs build/unix/
+  '' + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    # Eliminate impure reference to /System/Library/PrivateFrameworks
+    substituteInPlace core/macosx/CMakeLists.txt \
+      --replace-fail "-F/System/Library/PrivateFrameworks " ""
+  '' + lib.optionalString (stdenv.hostPlatform.isDarwin && lib.versionAtLeast stdenv.hostPlatform.darwinMinVersion "11") ''
+    MACOSX_DEPLOYMENT_TARGET=10.16
+  '';
+
+  cmakeFlags = [
+    "-DCMAKE_INSTALL_BINDIR=bin"
+    "-DCMAKE_INSTALL_LIBDIR=lib"
+    "-DCMAKE_INSTALL_INCLUDEDIR=include"
+    "-Dbuiltin_llvm=OFF"
+    "-Dfail-on-missing=ON"
+    "-Dfitsio=OFF"
+    "-Dgnuinstall=ON"
+    "-Dmathmore=ON"
+    "-Dmysql=OFF"
+    "-Dpgsql=OFF"
+    "-Dsqlite=OFF"
+    "-Dvdt=OFF"
+  ]
+  ++ lib.optional ((!stdenv.hostPlatform.isDarwin) && (stdenv.cc.libc != null)) "-DC_INCLUDE_DIRS=${lib.getDev stdenv.cc.libc}/include"
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # fatal error: module map file '/nix/store/<hash>-Libsystem-osx-10.12.6/include/module.modulemap' not found
+    # fatal error: could not build module '_Builtin_intrinsics'
+    "-Druntime_cxxmodules=OFF"
+  ];
+
+  postInstall = ''
+    for prog in rootbrowse rootcp rooteventselector rootls rootmkdir rootmv rootprint rootrm rootslimtree; do
+      wrapProgram "$out/bin/$prog" \
+        --set PYTHONPATH "$out/lib"
+    done
+
+    # Make ldd and sed available to the ROOT executable by prefixing PATH.
+    wrapProgram "$out/bin/root" \
+      --prefix PATH : "${lib.makeBinPath [
+        gnused # sed
+        stdenv.cc # c++ ld etc.
+        stdenv.cc.libc # ldd
+      ]}"
+
+    # Patch thisroot.{sh,csh,fish}
+
+    # The main target of `thisroot.sh` is "bash-like shells",
+    # but it also need to support Bash-less POSIX shell like dash,
+    # as they are mentioned in `thisroot.sh`.
+
+    patchRcPathPosix "$out/bin/thisroot.sh" "${lib.makeBinPath [
+      coreutils # dirname tail
+      gnugrep # grep
+      gnused # sed
+      lsof # lsof
+      man # manpath
+      procps # ps
+      which # which
+    ]}"
+    patchRcPathCsh "$out/bin/thisroot.csh" "${lib.makeBinPath [
+      coreutils
+      gnugrep
+      gnused
+      lsof # lsof
+      man
+      which
+    ]}"
+    patchRcPathFish "$out/bin/thisroot.fish" "${lib.makeBinPath [
+      coreutils
+      man
+      which
+    ]}"
+  '';
+
+  # error: aligned allocation function of type 'void *(std::size_t, std::align_val_t)' is only available on macOS 10.13 or newer
+  env.CXXFLAGS = lib.optionalString (stdenv.hostPlatform.system == "x86_64-darwin") "-faligned-allocation";
+
+  # workaround for
+  # https://github.com/root-project/root/issues/14778
+  env.NIX_LDFLAGS = lib.optionalString (!stdenv.isDarwin) "--version-script,${writeText "version.map" "ROOT { global: *; };"}";
+
+  # To use the debug information on the fly (without installation)
+  # add the outPath of root.debug into NIX_DEBUG_INFO_DIRS (in PATH-like format)
+  # and make sure that gdb from Nixpkgs can be found in PATH.
+  #
+  # Darwin currently fails to support it (#203380)
+  # we set it to true hoping to benefit from the future fix.
+  # Before that, please make sure if root.debug exists before using it.
+  separateDebugInfo = true;
+
+  setupHook = ./setup-hook.sh;
+
+  meta = with lib; {
+    homepage = "https://root.cern/";
+    description = "Data analysis framework";
+    platforms = platforms.unix;
+    maintainers = [ maintainers.guitargeek maintainers.veprbl ];
+    license = licenses.lgpl21;
+  };
+}
diff --git a/pkgs/by-name/ro/root/setup-hook.sh b/pkgs/by-name/ro/root/setup-hook.sh
new file mode 100644
index 000000000000..7affd21012eb
--- /dev/null
+++ b/pkgs/by-name/ro/root/setup-hook.sh
@@ -0,0 +1,19 @@
+thisroot () {
+    # Workaround thisroot.sh dependency on man
+    if [ -z "${MANPATH-}" ]; then
+        MANPATH=:
+    fi
+    local oldOpts="-u"
+    shopt -qo nounset || oldOpts="+u"
+    set +u
+    source @out@/bin/thisroot.sh
+    set "$oldOpts"
+}
+
+postHooks+=(thisroot)
+
+addRootIncludePath() {
+    addToSearchPath ROOT_INCLUDE_PATH $1/include
+}
+
+addEnvHooks "$targetOffset" addRootIncludePath
diff --git a/pkgs/by-name/ro/root/sw_vers.patch b/pkgs/by-name/ro/root/sw_vers.patch
new file mode 100644
index 000000000000..2a0fcd757719
--- /dev/null
+++ b/pkgs/by-name/ro/root/sw_vers.patch
@@ -0,0 +1,86 @@
+diff a/cmake/modules/SetUpMacOS.cmake b/cmake/modules/SetUpMacOS.cmake
+--- a/cmake/modules/SetUpMacOS.cmake
++++ b/cmake/modules/SetUpMacOS.cmake
+@@ -8,17 +8,10 @@
+ set(ROOT_PLATFORM macosx)
+ 
+ if (CMAKE_SYSTEM_NAME MATCHES Darwin)
+-  EXECUTE_PROCESS(COMMAND sw_vers "-productVersion"
+-                  COMMAND cut -d . -f 1-2
+-                  OUTPUT_VARIABLE MACOSX_VERSION OUTPUT_STRIP_TRAILING_WHITESPACE)
+-
+   MESSAGE(STATUS "Found a macOS system ${MACOSX_VERSION}")
+ 
+-  if(MACOSX_VERSION VERSION_GREATER 10.7 AND ${CMAKE_CXX_COMPILER_ID} MATCHES Clang)
+     set(libcxx ON CACHE BOOL "Build using libc++" FORCE)
+-  endif()
+ 
+-  if(MACOSX_VERSION VERSION_GREATER 10.4)
+     #TODO: check haveconfig and rpath -> set rpath true
+     #TODO: check Thread, define link command
+     #TODO: more stuff check configure script
+@@ -37,22 +30,7 @@
+        SET(CMAKE_SHARED_LIBRARY_CREATE_CXX_FLAGS "${CMAKE_SHARED_LIBRARY_CREATE_CXX_FLAGS} -m64")
+        SET(CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS} -m64")
+        SET(CMAKE_C_FLAGS "${CMAKE_C_FLAGS} -m64")
+-    else()
+-       SET(CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS} -m32")
+-       SET(CMAKE_C_FLAGS "${CMAKE_C_FLAGS} -m32")
+-       SET(CMAKE_Fortran_FLAGS "${CMAKE_Fortran_FLAGS} -m32")
+     endif()
+-  endif()
+-
+-  if(MACOSX_VERSION VERSION_GREATER 10.6)
+-    set(MACOSX_SSL_DEPRECATED ON)
+-  endif()
+-  if(MACOSX_VERSION VERSION_GREATER 10.7)
+-    set(MACOSX_ODBC_DEPRECATED ON)
+-  endif()
+-  if(MACOSX_VERSION VERSION_GREATER 10.8)
+-    set(MACOSX_GLU_DEPRECATED ON)
+-  endif()
+ 
+   if (CMAKE_COMPILER_IS_GNUCXX)
+      SET(CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS} -pipe -W -Wshadow -Wall -Woverloaded-virtual -fsigned-char -fno-common")
+@@ -96,7 +74,6 @@
+   endif()
+ 
+   #---Set Linker flags----------------------------------------------------------------------
+-  set(CMAKE_EXE_LINKER_FLAGS "${CMAKE_EXE_LINKER_FLAGS} -mmacosx-version-min=${MACOSX_VERSION}")
+ else (CMAKE_SYSTEM_NAME MATCHES Darwin)
+   MESSAGE(FATAL_ERROR "There is no setup for this this Apple system up to now. Don't know what to do. Stop cmake at this point.")
+ endif (CMAKE_SYSTEM_NAME MATCHES Darwin)
+diff a/config/root-config.in b/config/root-config.in
+--- a/config/root-config.in
++++ b/config/root-config.in
+@@ -307,12 +307,6 @@
+    ;;
+ macosx64|macosxarm64)
+    # MacOS X with gcc (GNU cc v4.x) in 64 bit mode
+-   macosx_major=`sw_vers | sed -n 's/ProductVersion://p' | cut -d . -f 1 | sed -e 's/^[[:space:]]*//'`
+-   macosx_minor=`sw_vers | sed -n 's/ProductVersion://p' | cut -d . -f 2`
+-   # cannot find the one linked to libGraf if relocated after built
+-   if [ $macosx_major -eq 10 -a $macosx_minor -le 4 ]; then
+-      rootlibs="$rootlibs -lfreetype"
+-   fi
+    auxcflags="${cxxversionflag} -m64"
+    auxldflags="-m64"
+    auxlibs="-lm -ldl"
+@@ -387,17 +381,11 @@
+    done
+    ;;
+ macosx*)
+-   if [ \( $macosx_major -eq 10 -a $macosx_minor -ge 5 \) -o $macosx_major -gt 10  ]; then
+       auxcflags="-pthread $auxcflags"
+       auxlibs="-lpthread $auxlibs"
+-   else
+-      auxlibs="-lpthread $auxlibs"
+-   fi
+    for f in $features ; do
+       if test "x$f" = "xrpath" ; then
+-         if [ \( $macosx_major -eq 10 -a $macosx_minor -ge 5 \) -o $macosx_major -gt 10  ]; then
+             auxlibs="-Wl,-rpath,$libdir $auxlibs"
+-         fi
+       fi
+       if test "x$f" = "xlibcxx" ; then
+          auxcflags="-stdlib=libc++ $auxcflags"
diff --git a/pkgs/by-name/ro/root/tests/default.nix b/pkgs/by-name/ro/root/tests/default.nix
new file mode 100644
index 000000000000..9d2da2533f7f
--- /dev/null
+++ b/pkgs/by-name/ro/root/tests/default.nix
@@ -0,0 +1,4 @@
+{ callPackage }:
+{
+  test-thisroot = callPackage ./test-thisroot.nix { };
+}
diff --git a/pkgs/by-name/ro/root/tests/test-thisroot.nix b/pkgs/by-name/ro/root/tests/test-thisroot.nix
new file mode 100644
index 000000000000..3610e23acbff
--- /dev/null
+++ b/pkgs/by-name/ro/root/tests/test-thisroot.nix
@@ -0,0 +1,48 @@
+{ lib
+, runCommand
+, root
+, bash
+, fish
+, tcsh
+, zsh
+}: runCommand "test-thisroot"
+{
+  meta = with lib; {
+    description = "Test for root thisroot.* sourcing";
+    maintainers = unique ((with maintainers; [ ShamrockLee ]) ++ root.meta.maintainers);
+  };
+}
+  ''
+    set -eu -o pipefail
+    declare -a shellNameArray shellOutpathArray sourcefileNameArray sourceCommandArray
+    shellNameArray=( bash zsh tcsh fish )
+    shellOutpathArray=( "${bash}" "${zsh}" "${tcsh}" "${fish}")
+    sourcefileNameArray=( thisroot.sh thisroot.sh thisroot.csh thisroot.fish )
+    sourceCommandArray=( "source" "source" "source" "source" )
+    debugFlagstrArray=( "-e" "-e" "-e" "" )
+    nShellToTest="''${#shellNameArray[@]}"
+    if [[ "''${#shellOutpathArray[@]}" -ne "$nShellToTest" ]] \
+      || [[ "''${#sourcefileNameArray[@]}" -ne "$nShellToTest" ]] \
+      || [[ "''${#sourceCommandArray[@]}" -ne "$nShellToTest" ]] \
+      || [[ "''${#debugFlagstrArray[@]}" -ne "$nShellToTest" ]]
+    then
+      echo "error: Lengths of test parameter arrays doesn't match." >&2
+      exit 1
+    fi
+    typePExpect="${root}/bin/root"
+    for ((i=0; i<$nShellToTest; ++i)); do
+      tryCommand="''${sourceCommandArray[$i]} \"${root}/bin/''${sourcefileNameArray[$i]}\""
+      echo "Testing ''${shellNameArray[$i]} $tryCommand"
+      # Home directory for Fish
+      HOME_TEMP="$(mktemp -d temporary_home_XXXXXX)"
+      binPATHGot="$(PATH="''${shellOutpathArray[$i]}/bin" HOME=$HOME_TEMP "''${shellNameArray[$i]}" ''${debugFlagstrArray[$i]} -c "$tryCommand && echo \"\$PATH\"")"
+      rm -r "$HOME_TEMP"
+      typePGot="$(PATH="$binPATHGot" type -p root)"
+      if [[ "$typePGot" != "$typePExpect" ]]; then
+        echo "error: Got PATH \"$binPATHGot\", in which the root executable path is \"$typePGot\". Expect root executable path \"$typePExpect\"." >&2
+        exit 1
+      fi
+    done
+    echo "test-thisroot pass!"
+    touch "$out"
+  ''
diff --git a/pkgs/by-name/ro/root5/disable_libc_dicts_root5.patch b/pkgs/by-name/ro/root5/disable_libc_dicts_root5.patch
new file mode 100644
index 000000000000..abd6222847ef
--- /dev/null
+++ b/pkgs/by-name/ro/root5/disable_libc_dicts_root5.patch
@@ -0,0 +1,27 @@
+diff --git a/cint/ROOT/CMakeLists.txt b/cint/ROOT/CMakeLists.txt
+--- a/cint/ROOT/CMakeLists.txt
++++ b/cint/ROOT/CMakeLists.txt
+@@ -47,21 +47,13 @@ set(CINTSTLDLLHEADERS
+     ${CMAKE_SOURCE_DIR}/cint/cint/lib/stdstrct/stdcxxfunc.h
+   )
+ set(CINTINCDLLNAMES 
+-    stdfunc 
++#    stdfunc 
+ #    stdcxxfunc
+    )
+ set(CINTINCDLLHEADERS
+-    ${CMAKE_SOURCE_DIR}/cint/cint/lib/stdstrct/stdfunc.h 
++#    ${CMAKE_SOURCE_DIR}/cint/cint/lib/stdstrct/stdfunc.h 
+ #    ${CMAKE_SOURCE_DIR}/cint/cint/lib/stdstrct/stdcxxfunc.h
+    )
+-if(NOT WIN32)
+-  set(CINTSTLDLLNAMES ${CINTSTLDLLNAMES}  valarray)
+-  set(CINTSTLDLLHEADERS ${CINTSTLDLLHEADERS} ${CINTDLLDIR}/vary.h)
+-  set(CINTINCDLLNAMES ${CINTINCDLLNAMES} posix ipc)
+-  set(CINTINCDLLHEADERS ${CINTINCDLLHEADERS} 
+-    ${CMAKE_SOURCE_DIR}/cint/cint/lib/posix/exten.h 
+-    ${CMAKE_SOURCE_DIR}/cint/cint/lib/ipc/ipcif.h)
+-endif()
+ 
+ set(CINTBUILDLOADER
+     vector 
diff --git a/pkgs/by-name/ro/root5/package.nix b/pkgs/by-name/ro/root5/package.nix
new file mode 100644
index 000000000000..b6e27322f5c7
--- /dev/null
+++ b/pkgs/by-name/ro/root5/package.nix
@@ -0,0 +1,159 @@
+{ lib
+, stdenv
+, fetchurl
+, fetchpatch
+, cmake
+, pcre
+, pkg-config
+, python3
+, libX11
+, libXpm
+, libXft
+, libXext
+, libGLU
+, libGL
+, zlib
+, libxml2
+, libxcrypt
+, lz4
+, xz
+, gsl
+, xxHash
+, noSplash ? false
+}:
+
+stdenv.mkDerivation rec {
+  pname = "root";
+  version = "5.34.38";
+
+  src = fetchurl {
+    url = "https://root.cern.ch/download/root_v${version}.source.tar.gz";
+    sha256 = "1ln448lszw4d6jmbdphkr2plwxxlhmjkla48vmmq750xc1lxlfrc";
+  };
+
+  nativeBuildInputs = [ cmake pkg-config ];
+  buildInputs = [ pcre python3 zlib libxml2 lz4 xz gsl xxHash libxcrypt ]
+    ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [ libX11 libXpm libXft libXext libGLU libGL ]
+  ;
+
+  patches = [
+    ./sw_vers_root5.patch
+
+    # prevents rootcint from looking in /usr/includes and such
+    ./purify_include_paths_root5.patch
+
+    # disable dictionary generation for stuff that includes libc headers
+    # our glibc requires a modern compiler
+    ./disable_libc_dicts_root5.patch
+
+    (fetchpatch {
+      name = "root5-gcc9-fix.patch";
+      url = "https://github.com/root-project/root/commit/348f30a6a3b5905ef734a7bd318bc0ee8bca6dc9.diff";
+      sha256 = "0dvrsrkpacyn5z87374swpy7aciv9a8s6m61b4iqd7a956r67rn3";
+    })
+    (fetchpatch {
+      name = "root5-gcc10-fix.patch";
+      url = "https://github.com/root-project/root/commit/3c243b18768d3c3501faf3ca4e4acfc071021350.diff";
+      sha256 = "1hjmgnp4zx6im8ps78673x0rrhmfyy1nffhgxjlfl1r2z8cq210z";
+    })
+    (fetchpatch {
+      name = "root5-python37-fix.patch";
+      url = "https://github.com/root-project/root/commit/c75458024082de0cc35b45505c652b8460a9e71b.patch";
+      sha256 = "sha256-A5zEjQE9OGPFp/L1HUs4NIdxQMRiwbwCRNWOLN2ENrM=";
+    })
+    # Backport Python 3.11 fix to v5 from v6.26
+    # https://github.com/root-project/root/commit/484deb056dacf768aba4954073b41105c431bffc
+    ./root5-python311-fix.patch
+  ];
+
+  # https://github.com/root-project/root/issues/13216
+  hardeningDisable = [ "fortify3" ];
+
+  preConfigure = ''
+    # binutils 2.37 fixes
+    fixupList=(
+      cint/demo/gl/make0
+      cint/demo/exception/Makefile
+      cint/demo/makecint/KRcc/Makefile
+      cint/demo/makecint/Stub2/Make2
+      cint/demo/makecint/Array/Makefile
+      cint/demo/makecint/DArray/Makefile
+      cint/demo/makecint/ReadFile/Makefile
+      cint/demo/makecint/stl/Makefile
+      cint/demo/makecint/Stub2/Make1
+      cint/cint/include/makemat
+      cint/cint/lib/WildCard/Makefile
+      cint/cint/include/make.arc
+      cint/cint/lib/qt/Makefile
+      cint/cint/lib/pthread/Makefile
+      graf2d/asimage/src/libAfterImage/Makefile.in
+    )
+    for toFix in "''${fixupList[@]}"; do
+      substituteInPlace "$toFix" --replace "clq" "cq"
+    done
+
+    patchShebangs build/unix/
+    ln -s ${lib.getDev stdenv.cc.libc}/include/AvailabilityMacros.h cint/cint/include/
+
+    # __malloc_hook is deprecated
+    substituteInPlace misc/memstat/src/TMemStatHook.cxx \
+      --replace "defined(R__GNU) && (defined(R__LINUX) || defined(__APPLE__))" \
+                "defined(R__GNU) && (defined(__APPLE__))"
+  ''
+  # Fix CINTSYSDIR for "build" version of rootcint
+  # This is probably a bug that breaks out-of-source builds
+  + ''
+    substituteInPlace cint/cint/src/loadfile.cxx\
+      --replace 'env = "cint";' 'env = "'`pwd`'/cint";'
+  '' + lib.optionalString noSplash ''
+    substituteInPlace rootx/src/rootx.cxx --replace "gNoLogo = false" "gNoLogo = true"
+  '';
+
+  cmakeFlags = [
+    "-Drpath=ON"
+    "-DCMAKE_INSTALL_LIBDIR=lib"
+    "-DCMAKE_INSTALL_INCLUDEDIR=include"
+    "-DCMAKE_CXX_FLAGS=-std=c++11"
+    "-Dalien=OFF"
+    "-Dbonjour=OFF"
+    "-Dcastor=OFF"
+    "-Dchirp=OFF"
+    "-Ddavix=OFF"
+    "-Ddcache=OFF"
+    "-Dfftw3=OFF"
+    "-Dfitsio=OFF"
+    "-Dfortran=OFF"
+    "-Dgfal=OFF"
+    "-Dgsl_shared=ON"
+    "-Dgviz=OFF"
+    "-Dhdfs=OFF"
+    "-Dkrb5=OFF"
+    "-Dldap=OFF"
+    "-Dmathmore=ON"
+    "-Dmonalisa=OFF"
+    "-Dmysql=OFF"
+    "-Dodbc=OFF"
+    "-Dopengl=ON"
+    "-Doracle=OFF"
+    "-Dpgsql=OFF"
+    "-Dpythia6=OFF"
+    "-Dpythia8=OFF"
+    "-Drfio=OFF"
+    "-Dsqlite=OFF"
+    "-Dssl=OFF"
+    "-Dxml=ON"
+    "-Dxrootd=OFF"
+  ]
+  ++ lib.optional ((!stdenv.hostPlatform.isDarwin) && (stdenv.cc.libc != null)) "-DC_INCLUDE_DIRS=${lib.getDev stdenv.cc.libc}/include";
+
+  setupHook = ./setup-hook.sh;
+
+  meta = with lib; {
+    homepage = "https://root.cern.ch/";
+    description = "Data analysis framework";
+    platforms = platforms.unix;
+    broken = !stdenv.hostPlatform.isx86_64 || stdenv.cc.isClang or false;
+    maintainers = with maintainers; [ veprbl ];
+    license = licenses.lgpl21;
+  };
+}
diff --git a/pkgs/by-name/ro/root5/purify_include_paths_root5.patch b/pkgs/by-name/ro/root5/purify_include_paths_root5.patch
new file mode 100644
index 000000000000..6773603b8ad3
--- /dev/null
+++ b/pkgs/by-name/ro/root5/purify_include_paths_root5.patch
@@ -0,0 +1,204 @@
+diff --git a/cint/cint/src/loadfile.cxx b/cint/cint/src/loadfile.cxx
+--- a/cint/cint/src/loadfile.cxx
++++ b/cint/cint/src/loadfile.cxx
+@@ -1365,92 +1365,6 @@ int G__statfilename(const char *filenamein, struct stat *statBuf,
+          }
+       }         
+ #endif /* G__EDU_VERSION */
+-      
+-#ifdef G__VISUAL
+-      /**********************************************
+-       * try /msdev/include
+-       **********************************************/
+-      if('\0'!=G__cintsysdir[0]) {
+-         workname.Format("/msdev/include/%s%s",filename(),addpost[i2]);
+-         res = stat( workname, statBuf );         
+-         if (res==0) {
+-            if (fullPath) fullPath->Swap(workname);
+-            return res;
+-         }
+-      }
+-#endif /* G__VISUAL */
+-         
+-#ifdef G__SYMANTEC
+-      /**********************************************
+-       * try /sc/include
+-       **********************************************/
+-      if('\0'!=G__cintsysdir[0]) {
+-         workname.Format("/sc/include/%s%s",filename(),addpost[i2]);
+-         res = stat( workname, statBuf );         
+-         if (res==0) {
+-            if (fullPath) fullPath->Swap(workname);
+-            return res;
+-         }
+-      }
+-#endif // G__SYMANTEC
+-         
+-#ifndef G__WIN32
+-      /**********************************************
+-       * try /usr/include/filename
+-       **********************************************/
+-      if('\0'!=G__cintsysdir[0]) {
+-         workname.Format("/usr/include/%s%s",filename(),addpost[i2]);
+-         res = stat( workname, statBuf );         
+-         if (res==0) {
+-            if (fullPath) fullPath->Swap(workname);
+-            return res;
+-         }
+-      }
+-#endif
+-      
+-#ifdef __GNUC__
+-      /**********************************************
+-       * try /usr/include/g++/filename
+-       **********************************************/
+-      if('\0'!=G__cintsysdir[0]) {
+-         workname.Format("/usr/include/g++/%s%s",filename(),addpost[i2]);
+-         res = stat( workname, statBuf );         
+-         if (res==0) {
+-            if (fullPath) fullPath->Swap(workname);
+-            return res;
+-         }
+-      }
+-#endif /* __GNUC__ */
+-      
+-#ifndef G__WIN32
+-      /* #ifdef __hpux */
+-      /**********************************************
+-       * try /usr/include/CC/filename
+-       **********************************************/
+-      if('\0'!=G__cintsysdir[0]) {
+-         workname.Format("/usr/include/CC/%s%s",filename(),addpost[i2]);
+-         res = stat( workname, statBuf );         
+-         if (res==0) {
+-            if (fullPath) fullPath->Swap(workname);
+-            return res;
+-         }
+-      }         
+-#endif
+-         
+-#ifndef G__WIN32
+-      /**********************************************
+-       * try /usr/include/codelibs/filename
+-       **********************************************/
+-      if('\0'!=G__cintsysdir[0]) {
+-         workname.Format("/usr/include/codelibs/%s%s"
+-                         ,filename(),addpost[i2]);
+-         res = stat( workname, statBuf );         
+-         if (res==0) {
+-            if (fullPath) fullPath->Swap(workname);
+-            return res;
+-         }
+-      }
+-#endif
+    }
+    return -1;
+ }
+@@ -1960,107 +1874,6 @@ int G__loadfile(const char *filenamein)
+       }
+       if(G__ifile.fp) break;
+ #endif /* G__EDU_VERSION */
+-
+-#ifdef G__VISUAL
+-      /**********************************************
+-       * try /msdev/include
+-       **********************************************/
+-      if('\0'!=G__cintsysdir[0]) {
+-         G__snprintf(G__ifile.name,G__MAXFILENAME,"/msdev/include/%s%s",filename(),addpost[i2]);
+-#ifndef G__WIN32
+-        G__ifile.fp = fopen(G__ifile.name,"r");
+-#else
+-        G__ifile.fp = fopen(G__ifile.name,"rb");
+-#endif
+-        G__globalcomp=G__store_globalcomp;
+-      }
+-      if(G__ifile.fp) break;
+-#endif /* G__VISUAL */
+-
+-#ifdef G__SYMANTEC
+-      /**********************************************
+-       * try /sc/include
+-       **********************************************/
+-      if('\0'!=G__cintsysdir[0]) {
+-         G__snprintf(G__ifile.name,G__MAXFILENAME,"/sc/include/%s%s",filename(),addpost[i2]);
+-#ifndef G__WIN32
+-        G__ifile.fp = fopen(G__ifile.name,"r");
+-#else
+-        G__ifile.fp = fopen(G__ifile.name,"rb");
+-#endif
+-        G__globalcomp=G__store_globalcomp;
+-      }
+-      if(G__ifile.fp) break;
+-#endif /* G__SYMANTEC */
+-
+-#ifndef G__WIN32
+-      /**********************************************
+-       * try /usr/include/filename
+-       **********************************************/
+-      if('\0'!=G__cintsysdir[0]) {
+-         G__snprintf(G__ifile.name,G__MAXFILENAME,"/usr/include/%s%s",filename(),addpost[i2]);
+-#ifndef G__WIN32
+-        G__ifile.fp = fopen(G__ifile.name,"r");
+-#else
+-        G__ifile.fp = fopen(G__ifile.name,"rb");
+-#endif
+-        G__globalcomp=G__store_globalcomp;
+-      }
+-      if(G__ifile.fp) break;
+-#endif
+-
+-#ifdef __GNUC__
+-      /**********************************************
+-       * try /usr/include/g++/filename
+-       **********************************************/
+-      if('\0'!=G__cintsysdir[0]) {
+-         G__snprintf(G__ifile.name,G__MAXFILENAME,"/usr/include/g++/%s%s",filename(),addpost[i2]);
+-#ifndef G__WIN32
+-        G__ifile.fp = fopen(G__ifile.name,"r");
+-#else
+-        G__ifile.fp = fopen(G__ifile.name,"rb");
+-#endif
+-        G__globalcomp=G__store_globalcomp;
+-      }
+-      if(G__ifile.fp) break;
+-#endif /* __GNUC__ */
+-
+-#ifndef G__WIN32
+-/* #ifdef __hpux */
+-      /**********************************************
+-       * try /usr/include/CC/filename
+-       **********************************************/
+-      if('\0'!=G__cintsysdir[0]) {
+-         G__snprintf(G__ifile.name,G__MAXFILENAME,"/usr/include/CC/%s%s",filename(),addpost[i2]);
+-#ifndef G__WIN32
+-        G__ifile.fp = fopen(G__ifile.name,"r");
+-#else
+-        G__ifile.fp = fopen(G__ifile.name,"rb");
+-#endif
+-        G__globalcomp=G__store_globalcomp;
+-      }
+-      if(G__ifile.fp) break;
+-/* #endif __hpux */
+-#endif
+-
+-#ifndef G__WIN32
+-/* #ifdef __hpux */
+-      /**********************************************
+-       * try /usr/include/codelibs/filename
+-       **********************************************/
+-      if('\0'!=G__cintsysdir[0]) {
+-        G__snprintf(G__ifile.name,G__MAXFILENAME,"/usr/include/codelibs/%s%s"
+-                    ,filename(),addpost[i2]);
+-#ifndef G__WIN32
+-        G__ifile.fp = fopen(G__ifile.name,"r");
+-#else
+-        G__ifile.fp = fopen(G__ifile.name,"rb");
+-#endif
+-        G__globalcomp=G__store_globalcomp;
+-      }
+-      if(G__ifile.fp) break;
+-/* #endif __hpux */
+-#endif
+     }
+   }
+ 
diff --git a/pkgs/by-name/ro/root5/root5-python311-fix.patch b/pkgs/by-name/ro/root5/root5-python311-fix.patch
new file mode 100644
index 000000000000..3005b3a73f9b
--- /dev/null
+++ b/pkgs/by-name/ro/root5/root5-python311-fix.patch
@@ -0,0 +1,17 @@
+diff --git a/bindings/pyroot/src/MethodProxy.cxx b/bindings/pyroot/src/MethodProxy.cxx
+--- a/bindings/pyroot/src/MethodProxy.cxx
++++ b/bindings/pyroot/src/MethodProxy.cxx
+@@ -4,10 +4,10 @@
+ // Bindings
+ #include "PyROOT.h"
+ #include "structmember.h"    // from Python
+-#if PY_VERSION_HEX >= 0x02050000
+-#include "code.h"            // from Python
+-#else
++#if PY_VERSION_HEX < 0x02050000
+ #include "compile.h"         // from Python
++#elif PY_VERSION_HEX < 0x030b0000
++#include "code.h"            // from Python
+ #endif
+ #ifndef CO_NOFREE
+ // python2.2 does not have CO_NOFREE defined
diff --git a/pkgs/by-name/ro/root5/setup-hook.sh b/pkgs/by-name/ro/root5/setup-hook.sh
new file mode 100644
index 000000000000..7affd21012eb
--- /dev/null
+++ b/pkgs/by-name/ro/root5/setup-hook.sh
@@ -0,0 +1,19 @@
+thisroot () {
+    # Workaround thisroot.sh dependency on man
+    if [ -z "${MANPATH-}" ]; then
+        MANPATH=:
+    fi
+    local oldOpts="-u"
+    shopt -qo nounset || oldOpts="+u"
+    set +u
+    source @out@/bin/thisroot.sh
+    set "$oldOpts"
+}
+
+postHooks+=(thisroot)
+
+addRootIncludePath() {
+    addToSearchPath ROOT_INCLUDE_PATH $1/include
+}
+
+addEnvHooks "$targetOffset" addRootIncludePath
diff --git a/pkgs/by-name/ro/root5/sw_vers_root5.patch b/pkgs/by-name/ro/root5/sw_vers_root5.patch
new file mode 100644
index 000000000000..f044bed91f3d
--- /dev/null
+++ b/pkgs/by-name/ro/root5/sw_vers_root5.patch
@@ -0,0 +1,104 @@
+diff --git a/build/unix/compiledata.sh b/build/unix/compiledata.sh
+--- a/build/unix/compiledata.sh
++++ b/build/unix/compiledata.sh
+@@ -49,7 +49,7 @@ fi
+ 
+ if [ "$ARCH" = "macosx" ] || [ "$ARCH" = "macosx64" ] || \
+    [ "$ARCH" = "macosxicc" ]; then
+-   macosx_minor=`sw_vers | sed -n 's/ProductVersion://p' | cut -d . -f 2`
++   macosx_minor=7
+    SOEXT="so"
+    if [ $macosx_minor -ge 5 ]; then
+       if [ "x`echo $SOFLAGS | grep -- '-install_name'`" != "x" ]; then
+diff --git a/cmake/modules/SetUpMacOS.cmake b/cmake/modules/SetUpMacOS.cmake
+--- a/cmake/modules/SetUpMacOS.cmake
++++ b/cmake/modules/SetUpMacOS.cmake
+@@ -12,25 +12,11 @@ set(CMAKE_PREFIX_PATH ${CMAKE_PREFIX_PATH} /usr/X11R6)
+ #---------------------------------------------------------------------------------------------------------
+ 
+ if (CMAKE_SYSTEM_NAME MATCHES Darwin)
+-  EXECUTE_PROCESS(COMMAND sw_vers "-productVersion"
+-                  COMMAND cut -d . -f 1-2
+-                  OUTPUT_VARIABLE MACOSX_VERSION OUTPUT_STRIP_TRAILING_WHITESPACE)
+-  MESSAGE(STATUS "Found a Mac OS X System ${MACOSX_VERSION}")
+-  EXECUTE_PROCESS(COMMAND sw_vers "-productVersion"
+-                  COMMAND cut -d . -f 2
+-                  OUTPUT_VARIABLE MACOSX_MINOR OUTPUT_STRIP_TRAILING_WHITESPACE)
+-
+-  if(MACOSX_VERSION VERSION_GREATER 10.7 AND ${CMAKE_CXX_COMPILER_ID} STREQUAL Clang)
+     set(libcxx ON CACHE BOOL "Build using libc++" FORCE)
+-  endif()
+ 
+-  if(${MACOSX_MINOR} GREATER 4)
+     #TODO: check haveconfig and rpath -> set rpath true
+     #TODO: check Thread, define link command
+     #TODO: more stuff check configure script
+-    execute_process(COMMAND /usr/sbin/sysctl machdep.cpu.extfeatures OUTPUT_VARIABLE SYSCTL_OUTPUT)
+-    if(${SYSCTL_OUTPUT} MATCHES 64)
+-       MESSAGE(STATUS "Found a 64bit system")
+        set(ROOT_ARCHITECTURE macosx64)
+        SET(CMAKE_SHARED_LINKER_FLAGS "${CMAKE_SHARED_LINKER_FLAGS}")
+        SET(CMAKE_SHARED_LIBRARY_CREATE_C_FLAGS "${CMAKE_SHARED_LIBRARY_CREATE_C_FLAGS} -m64")
+@@ -38,28 +24,6 @@ if (CMAKE_SYSTEM_NAME MATCHES Darwin)
+        SET(CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS} -m64")
+        SET(CMAKE_C_FLAGS "${CMAKE_C_FLAGS} -m64")
+        SET(CMAKE_FORTRAN_FLAGS "${CMAKE_FORTRAN_FLAGS} -m64")
+-    else(${SYSCTL_OUTPUT} MATCHES 64)
+-       MESSAGE(STATUS "Found a 32bit system")
+-       SET(CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS} -m32")
+-       SET(CMAKE_C_FLAGS "${CMAKE_C_FLAGS} -m32")
+-       SET(CMAKE_FORTRAN_FLAGS "${CMAKE_FORTRAN_FLAGS} -m32")
+-    endif(${SYSCTL_OUTPUT} MATCHES 64)
+-  endif()
+-
+-  if(MACOSX_VERSION VERSION_GREATER 10.6)
+-    set(MACOSX_SSL_DEPRECATED ON)
+-  endif()
+-  if(MACOSX_VERSION VERSION_GREATER 10.7)
+-    set(MACOSX_ODBC_DEPRECATED ON)
+-  endif()
+-  if(MACOSX_VERSION VERSION_GREATER 10.8)
+-    set(MACOSX_GLU_DEPRECATED ON)
+-    set(MACOSX_KRB5_DEPRECATED ON)
+-    set(MACOSX_TMPNAM_DEPRECATED ON)
+-  endif()
+-  if(MACOSX_VERSION VERSION_GREATER 10.9)
+-    set(MACOSX_LDAP_DEPRECATED ON)
+-  endif()
+ 
+   if (CMAKE_COMPILER_IS_GNUCXX)
+      message(STATUS "Found GNU compiler collection")
+@@ -132,7 +96,7 @@ if (CMAKE_SYSTEM_NAME MATCHES Darwin)
+   endif()
+ 
+   #---Set Linker flags----------------------------------------------------------------------
+-  set(CMAKE_EXE_LINKER_FLAGS "${CMAKE_EXE_LINKER_FLAGS}  -mmacosx-version-min=${MACOSX_VERSION} -Wl,-rpath,@loader_path/../lib")
++  set(CMAKE_EXE_LINKER_FLAGS "${CMAKE_EXE_LINKER_FLAGS} -Wl,-rpath,@loader_path/../lib")
+ 
+ 
+ else (CMAKE_SYSTEM_NAME MATCHES Darwin)
+diff --git a/config/root-config.in b/config/root-config.in
+--- a/config/root-config.in
++++ b/config/root-config.in
+@@ -391,7 +391,7 @@ macosxicc)
+    ;;
+ macosx64)
+    # MacOS X with gcc (GNU cc v4.x) in 64 bit mode
+-   macosx_minor=`sw_vers | sed -n 's/ProductVersion://p' | cut -d . -f 2`
++   macosx_minor=7
+    # cannot find the one linked to libGraf if relocated after built
+    if [ $macosx_minor -le 4 ]; then
+       rootlibs="$rootlibs -lfreetype"
+diff --git a/cint/ROOT/CMakeLists.txt b/cint/ROOT/CMakeLists.txt
+--- a/cint/ROOT/CMakeLists.txt
++++ b/cint/ROOT/CMakeLists.txt
+@@ -232,9 +232,7 @@ foreach(_name ${CINTINCDLLNAMES})
+                        DEPENDS ${HEADER_OUTPUT_PATH}/systypes.h
+                       )
+
+-    if(MACOSX_MINOR GREATER 4)
+       set(_ExtraFlag "-D__DARWIN_UNIX03")
+-    endif()
+
+     add_custom_command(OUTPUT ${OutFileName}
+                        COMMAND cint_tmp -K -w1 -z${_name} -n${OutFileName} -D__MAKECINT__ -DG__MAKECINT ${_ExtraFlag} -c-2 -Z0 ${InFileName} ${AdditionalHeaderFiles} ${CMAKE_BINARY_DIR}/cint/cint/include/sys/types.h ${CMAKE_SOURCE_DIR}/cint/cint/lib/posix/posix.h
\ No newline at end of file
diff --git a/pkgs/development/libraries/physics/hepmc3/default.nix b/pkgs/development/libraries/physics/hepmc3/default.nix
index c622d7562001..f7f281af74f3 100644
--- a/pkgs/development/libraries/physics/hepmc3/default.nix
+++ b/pkgs/development/libraries/physics/hepmc3/default.nix
@@ -11,7 +11,7 @@ let
   pythonVersion = with lib.versions; "${major python.version}${minor python.version}";
   withPython = python != null;
   # ensure that root is built with the same python interpreter, as it links against numpy
-  root_py = if withPython then root.override { inherit python; } else root;
+  root_py = if withPython then root.override { python3 = python; } else root;
 in
 
 stdenv.mkDerivation rec {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 137cafd2e0be..7eec404e3f39 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18249,12 +18249,6 @@ with pkgs;
 
   ns-3 = callPackage ../development/libraries/science/networking/ns-3 { python = python3; };
 
-  root = callPackage ../applications/science/misc/root {
-    python = python3;
-  };
-
-  root5 = lowPrio (callPackage ../applications/science/misc/root/5.nix { });
-
   rink = callPackage ../applications/science/misc/rink {
     inherit (darwin.apple_sdk.frameworks) Security;
   };
