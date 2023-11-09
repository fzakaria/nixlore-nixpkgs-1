From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] root5: drop
Date: Thu, 09 Nov 2023 21:59:21 +0000
Message-ID: <266538.patch.b94c2fd4e7e5@nixpkgs.nixlore.dev>
In-Reply-To: <266538@nixpkgs.nixlore.dev>
References: <266538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266538/commits/b94c2fd4e7e54f45d59006ef318d2b2f70d86384
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All packages build with the default root 6 version
---
 pkgs/applications/science/misc/root/5.nix     | 159 --------------
 .../misc/root/disable_libc_dicts_root5.patch  |  27 ---
 .../root/purify_include_paths_root5.patch     | 204 ------------------
 .../science/misc/root/sw_vers_root5.patch     | 104 ---------
 pkgs/top-level/aliases.nix                    |   1 +
 pkgs/top-level/all-packages.nix               |   5 -
 6 files changed, 1 insertion(+), 499 deletions(-)
 delete mode 100644 pkgs/applications/science/misc/root/5.nix
 delete mode 100644 pkgs/applications/science/misc/root/disable_libc_dicts_root5.patch
 delete mode 100644 pkgs/applications/science/misc/root/purify_include_paths_root5.patch
 delete mode 100644 pkgs/applications/science/misc/root/sw_vers_root5.patch

diff --git a/pkgs/applications/science/misc/root/5.nix b/pkgs/applications/science/misc/root/5.nix
deleted file mode 100644
index 4a8411cd34f9..000000000000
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
-, Cocoa
-, OpenGL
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
-    ++ lib.optionals (!stdenv.isDarwin) [ libX11 libXpm libXft libXext libGLU libGL ]
-    ++ lib.optionals (stdenv.isDarwin) [ Cocoa OpenGL ]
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
-  ++ lib.optional stdenv.isDarwin "-DOPENGL_INCLUDE_DIR=${OpenGL}/Library/Frameworks";
-
-  setupHook = ./setup-hook.sh;
-
-  meta = with lib; {
-    homepage = "https://root.cern.ch/";
-    description = "A data analysis framework";
-    platforms = platforms.unix;
-    broken = !stdenv.isx86_64;
-    maintainers = with maintainers; [ veprbl ];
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
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 1a7bc5b7c4d9..78efcafb227e 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -793,6 +793,7 @@ mapAliases ({
   rocm-thunk = throw "'rocm-thunk' has been replaced with 'rocmPackages.rocm-thunk'"; # Added 2023-10-08
   rocr-debug-agent = throw "'rocr-debug-agent' has been replaced with 'rocmPackages.rocr-debug-agent'"; # Added 2023-10-08
   rome = throw "rome is no longer maintained, consider using biome instead"; # Added 2023-09-12
+  root5 = throw "'root5' is no longer supported in Nixpkgs, use 'root' instead"; # Added 2023-11-09
   rpiboot-unstable = rpiboot; # Added 2021-07-30
   rr-unstable = rr; # Added 2022-09-17
   rtl8723bs-firmware = throw "rtl8723bs-firmware was added in mainline kernel version 4.12"; # Added 2023-07-03
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 67b62f9e2e1f..fd4f75b41220 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -39946,11 +39946,6 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Cocoa CoreSymbolication OpenGL;
   };
 
-  root5 = lowPrio (callPackage ../applications/science/misc/root/5.nix {
-    inherit (darwin.apple_sdk.frameworks) Cocoa OpenGL;
-    stdenv = if stdenv.cc.isClang then llvmPackages_5.stdenv else stdenv;
-  });
-
   rinetd = callPackage ../servers/rinetd { };
 
   rink = callPackage ../applications/science/misc/rink {
