From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: mysql-workbench-8.0.36
Date: Thu, 07 Mar 2024 14:54:23 +0000
Message-ID: <294060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294060
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build mysql-workbench-8.0.36

### Build log
```
@nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: unpackPhase
unpacking source archive /nix/store/arnslxi6dmaawzvjhkxq93ryn57y54sw-mysql-workbench-community-8.0.36-src.tar.gz
source root is mysql-workbench-community-8.0.36-src
setting SOURCE_DATE_EPOCH to timestamp 1703103533 of file mysql-workbench-community-8.0.36-src/frontend/windows/sqlide/sqlide.fe.csproj
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: patchPhase
applying patch /nix/store/25b2fpw37ddqz2pb9ri2nx2prxbqg81k-hardcode-paths.patch
patching file frontend/linux/workbench/mysql-workbench.in
patching file plugins/migration/frontend/migration_bulk_copy_data.py
patching file plugins/wb.admin/backend/wb_server_control.py
patching file plugins/wb.admin/backend/wb_server_management.py
applying patch /nix/store/mhmyr1yzgxk0fnjx61087rlpafn2ssj5-fix-swig-build.patch
patching file library/forms/swig/CMakeLists.txt
applying patch /nix/store/3lh2cdi2fhmcf03rs61i910f3y3zdmg6-fix-xml2.patch
patching file library/grt/src/grt.h
patching file library/grt/src/unserializer.cpp
patching script interpreter paths in tools/get_wb_version.sh
tools/get_wb_version.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/087167dfxal194pm54cmcbbxsfy3cjgn-bash-5.2p26/bin/bash"
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: configurePhase
substituteStream(): WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file 'CMakeLists.txt')
fixing cmake files...
cmake flags: -GNinja -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/dbi9hdrkm1ccfdwmx5gkg55rb0hm3vzs-mysql-workbench-8.0.36/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/dbi9hdrkm1ccfdwmx5gkg55rb0hm3vzs-mysql-workbench-8.0.36/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/dbi9hdrkm1ccfdwmx5gkg55rb0hm3vzs-mysql-workbench-8.0.36/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/dbi9hdrkm1ccfdwmx5gkg55rb0hm3vzs-mysql-workbench-8.0.36/share/doc/WORKBENCH -DCMAKE_INSTALL_INFODIR=/nix/store/dbi9hdrkm1ccfdwmx5gkg55rb0hm3vzs-mysql-workbench-8.0.36/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/dbi9hdrkm1ccfdwmx5gkg55rb0hm3vzs-mysql-workbench-8.0.36/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/dbi9hdrkm1ccfdwmx5gkg55rb0hm3vzs-mysql-workbench-8.0.36/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/dbi9hdrkm1ccfdwmx5gkg55rb0hm3vzs-mysql-workbench-8.0.36/include -DCMAKE_INSTALL_SBINDIR=/nix/store/dbi9hdrkm1ccfdwmx5gkg55rb0hm3vzs-mysql-workbench-8.0.36/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/dbi9hdrkm1ccfdwmx5gkg55rb0hm3vzs-mysql-workbench-8.0.36/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/dbi9hdrkm1ccfdwmx5gkg55rb0hm3vzs-mysql-workbench-8.0.36/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_SYSROOT= -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/ln6zld1ia7rxddmxgbpfhrmb42rbxdw8-gcc-wrapper-13.2.0/bin/strip -DCMAKE_RANLIB=/nix/store/ln6zld1ia7rxddmxgbpfhrmb42rbxdw8-gcc-wrapper-13.2.0/bin/ranlib -DCMAKE_AR=/nix/store/ln6zld1ia7rxddmxgbpfhrmb42rbxdw8-gcc-wrapper-13.2.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/dbi9hdrkm1ccfdwmx5gkg55rb0hm3vzs-mysql-workbench-8.0.36 -DMySQL_CONFIG_PATH=/nix/store/wj5rxjf3ys3y0lrc86cxrvw6x7visgk7-mysql-8.0.36/bin/mysql_config -DIODBC_CONFIG_PATH=/nix/store/nshsbqz9ikl28s8sl7nbnc646rhlj7m2-libiodbc-3.52.16/bin/iodbc-config -DWITH_ANTLR_JAR=/nix/store/j9q7qirbgnlbmfd1xnin8mlwjfgp5xm9-antlr-4.12.0-complete.jar -DMySQLCppConn_INCLUDE_DIR=/nix/store/gi9hwpshp603lhk6ah1nah6h9w92nqn6-libmysqlconnectorcpp-8.3.0/include/jdbc 
-- The C compiler identification is GNU 13.2.0
-- The CXX compiler identification is GNU 13.2.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/ln6zld1ia7rxddmxgbpfhrmb42rbxdw8-gcc-wrapper-13.2.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/ln6zld1ia7rxddmxgbpfhrmb42rbxdw8-gcc-wrapper-13.2.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
[0mCMake Deprecation Warning at CMakeLists.txt:48 (cmake_policy):
  The OLD behavior for policy CMP0078 will be removed from a future version
  of CMake.

  The cmake-policies(7) manual explains that the OLD behaviors of all
  policies are deprecated and that a policy should be set to OLD only under
  specific short-term circumstances.  Projects should be ported to the NEW
  behavior and not rely on setting a policy to OLD.

[0m
[0mCMake Deprecation Warning at CMakeLists.txt:51 (cmake_policy):
  The OLD behavior for policy CMP0086 will be removed from a future version
  of CMake.

  The cmake-policies(7) manual explains that the OLD behaviors of all
  policies are deprecated and that a policy should be set to OLD only under
  specific short-term circumstances.  Projects should be ported to the NEW
  behavior and not rely on setting a policy to OLD.

[0m
-- Found PkgConfig: /nix/store/492n7ylp2f9zn0k3vghv1snypgkzznc5-pkg-config-wrapper-0.29.2/bin/pkg-config (found version "0.29.2") 
-- Found X11: /nix/store/hkkwx6m0g0hz87ckjzmyvzxj2gr9fnzn-xorgproto-2023.2/include   
-- Looking for XOpenDisplay in /nix/store/zdvnf6b6w5sdgxbzg7v6yrlijml8y4yq-libX11-1.8.7/lib/libX11.so;/nix/store/7zkcm91ylnlip3xp1kn1xrn7d5zqzq1r-libXext-1.3.6/lib/libXext.so
-- Looking for XOpenDisplay in /nix/store/zdvnf6b6w5sdgxbzg7v6yrlijml8y4yq-libX11-1.8.7/lib/libX11.so;/nix/store/7zkcm91ylnlip3xp1kn1xrn7d5zqzq1r-libXext-1.3.6/lib/libXext.so - found
-- Looking for gethostbyname
-- Looking for gethostbyname - found
-- Looking for connect
-- Looking for connect - found
-- Looking for remove
-- Looking for remove - found
-- Looking for shmat
-- Looking for shmat - found
-- Looking for IceConnectionNumber in ICE
-- Looking for IceConnectionNumber in ICE - found
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE  
-- Found SWIG: /nix/store/n58pgp8z99dq7756wc0dmkx9q2kavpi4-swig-3.0.12/bin/swig (found version "3.0.12")  
-- Found ANTLR4: /nix/store/sq5ffv00q5vfri2gx2gp2dckrs19rpsy-antlr-runtime-cpp-4.12.0/lib/libantlr4-runtime.so  
[0mANTLR4 INCLUDE DIR: /nix/store/5kr8rlkl7d412ia12wmqc0cs6p1jlnvy-antlr-runtime-cpp-4.12.0-dev/include/antlr4-runtime[0m
[0mANTLR4 LIB DIR: -L/nix/store/sq5ffv00q5vfri2gx2gp2dckrs19rpsy-antlr-runtime-cpp-4.12.0/lib -lantlr4-runtime[0m
-- Checking for module 'gtk+-3.0'
--   Found gtk+-3.0, version 3.24.41
Package libpcre2-8 was not found in the pkg-config search path.
Perhaps you should add the directory containing `libpcre2-8.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libpcre2-8', required by 'glib-2.0', not found
Package libpcre2-8 was not found in the pkg-config search path.
Perhaps you should add the directory containing `libpcre2-8.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libpcre2-8', required by 'glib-2.0', not found
Package libpcre2-8 was not found in the pkg-config search path.
Perhaps you should add the directory containing `libpcre2-8.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libpcre2-8', required by 'glib-2.0', not found
Package libpcre2-8 was not found in the pkg-config search path.
Perhaps you should add the directory containing `libpcre2-8.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libpcre2-8', required by 'glib-2.0', not found
-- Checking for module 'gtkmm-3.0'
--   Found gtkmm-3.0, version 3.24.8
Package libpcre2-8 was not found in the pkg-config search path.
Perhaps you should add the directory containing `libpcre2-8.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libpcre2-8', required by 'glib-2.0', not found
Package libpcre2-8 was not found in the pkg-config search path.
Perhaps you should add the directory containing `libpcre2-8.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libpcre2-8', required by 'glib-2.0', not found
Package libpcre2-8 was not found in the pkg-config search path.
Perhaps you should add the directory containing `libpcre2-8.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libpcre2-8', required by 'glib-2.0', not found
Package libpcre2-8 was not found in the pkg-config search path.
Perhaps you should add the directory containing `libpcre2-8.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libpcre2-8', required by 'glib-2.0', not found
-- Checking for module 'gthread-2.0'
--   Found gthread-2.0, version 2.78.4
Package libpcre2-8 was not found in the pkg-config search path.
Perhaps you should add the directory containing `libpcre2-8.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libpcre2-8', required by 'glib-2.0', not found
Package libpcre2-8 was not found in the pkg-config search path.
Perhaps you should add the directory containing `libpcre2-8.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libpcre2-8', required by 'glib-2.0', not found
Package libpcre2-8 was not found in the pkg-config search path.
Perhaps you should add the directory containing `libpcre2-8.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libpcre2-8', required by 'glib-2.0', not found
Package libpcre2-8 was not found in the pkg-config search path.
Perhaps you should add the directory containing `libpcre2-8.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libpcre2-8', required by 'glib-2.0', not found
-- Checking for module 'gmodule-2.0'
--   Found gmodule-2.0, version 2.78.4
Package libpcre2-8 was not found in the pkg-config search path.
Perhaps you should add the directory containing `libpcre2-8.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libpcre2-8', required by 'glib-2.0', not found
Package libpcre2-8 was not found in the pkg-config search path.
Perhaps you should add the directory containing `libpcre2-8.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libpcre2-8', required by 'glib-2.0', not found
Package libpcre2-8 was not found in the pkg-config search path.
Perhaps you should add the directory containing `libpcre2-8.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libpcre2-8', required by 'glib-2.0', not found
Package libpcre2-8 was not found in the pkg-config search path.
Perhaps you should add the directory containing `libpcre2-8.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libpcre2-8', required by 'glib-2.0', not found
-- Checking for module 'glib-2.0>=2.30'
--   Found glib-2.0, version 2.78.4
Package libpcre2-8 was not found in the pkg-config search path.
Perhaps you should add the directory containing `libpcre2-8.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libpcre2-8', required by 'glib-2.0', not found
Package libpcre2-8 was not found in the pkg-config search path.
Perhaps you should add the directory containing `libpcre2-8.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libpcre2-8', required by 'glib-2.0', not found
Package libpcre2-8 was not found in the pkg-config search path.
Perhaps you should add the directory containing `libpcre2-8.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libpcre2-8', required by 'glib-2.0', not found
Package libpcre2-8 was not found in the pkg-config search path.
Perhaps you should add the directory containing `libpcre2-8.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libpcre2-8', required by 'glib-2.0', not found
[33mCMake Warning (dev) at CMakeLists.txt:73 (find_package):
  Policy CMP0148 is not set: The FindPythonInterp and FindPythonLibs modules
  are removed.  Run "cmake --help-policy CMP0148" for policy details.  Use
  the cmake_policy command to set the policy and suppress this warning.

This warning is for project developers.  Use -Wno-dev to suppress it.
[0m
-- Found PythonLibs: /nix/store/sxr2igfkwhxbagri49b8krmcqz168sim-python3-3.11.8/lib/libpython3.11.so (found suitable version "3.11.8", minimum required is "3.7") 
-- Found MySQL: /nix/store/wj5rxjf3ys3y0lrc86cxrvw6x7visgk7-mysql-8.0.36/include/mysql (found suitable version "8.0.36", minimum required is "5.6.0") 
[0mMySQL_INCLUDE_DIRS: /nix/store/wj5rxjf3ys3y0lrc86cxrvw6x7visgk7-mysql-8.0.36/include/mysql[0m
[0mMySQL_LIBRARIES: -L/nix/store/wj5rxjf3ys3y0lrc86cxrvw6x7visgk7-mysql-8.0.36/lib -lmysqlclient -lzstd -lssl -lcrypto -lresolv -lm[0m
-- Found LibXml2: /nix/store/n8dqvi9lp8j8wkfdi0ispkfh2ahhljd1-libxml2-2.12.5/lib/libxml2.so (found version "2.12.5") 
-- Found OpenGL: /nix/store/xav6z6xz0n9bb9zvvvivsjyzyzx4lh9q-libGL-1.7.0/lib/libOpenGL.so   
-- Found MySQLCppConn: /nix/store/gi9hwpshp603lhk6ah1nah6h9w92nqn6-libmysqlconnectorcpp-8.3.0/lib/libmysqlcppconn.so (found suitable version "8.3.0", minimum required is "1.1.8") 
[33mCMake Warning (dev) at /nix/store/paxnwg89pdx4car5fj84mmiprg952459-cmake-3.28.2/share/cmake-3.28/Modules/FindPackageHandleStandardArgs.cmake:438 (message):
  The package name passed to `find_package_handle_standard_args` (VSQLITE)
  does not match the name of the calling package (VSqlite).  This can lead to
  problems in calling code that expects `find_package` result variables
  (e.g., `_FOUND`) to follow a certain pattern.
Call Stack (most recent call first):
  build/cmake/Modules/FindVSqlite.cmake:51 (FIND_PACKAGE_HANDLE_STANDARD_ARGS)
  CMakeLists.txt:85 (find_package)
This warning is for project developers.  Use -Wno-dev to suppress it.
[0m
-- Found VSQLITE: /nix/store/zph2p02n3japa3b8bfzzvianxjj74vg8-vsqlite-0.3.13/lib/libvsqlitepp.so  
[0mVSQLITE INCLUDE DIR: /nix/store/zph2p02n3japa3b8bfzzvianxjj74vg8-vsqlite-0.3.13/include[0m
[0mVSQLITE LIB DIR: -L/nix/store/zph2p02n3japa3b8bfzzvianxjj74vg8-vsqlite-0.3.13/lib -lvsqlitepp[0m
-- Found GDAL: /nix/store/wl3ly2k7gmzsaafqrpv0i2zl6k6vijfp-gdal-3.8.4/lib/libgdal.so (found version "3.8.4") 
-- Found Boost: /nix/store/6d5sjqmrm93jncsmgzlgb7jqi1gwrgag-boost-1.81.0-dev/lib/cmake/Boost-1.81.0/BoostConfig.cmake (found version "1.81.0")  
-- Found OpenSSL: /nix/store/qkfcr92mk15h8hmwzds3g5gkx0vm5l26-openssl-3.0.13/lib/libcrypto.so (found suitable version "3.0.13", minimum required is "1.1.1")  
-- Found Rapidjson: /nix/store/jlzfcwkggfwh5r0yhmirsp6y2r7sdr5j-rapidjson-1.1.0/include (found suitable version "1.1.0", minimum required is "1.1.0") 
[33mCMake Warning (dev) at build/cmake/Modules/FindIODBC.cmake:68 (exec_program):
  Policy CMP0153 is not set: The exec_program command should not be called.
  Run "cmake --help-policy CMP0153" for policy details.  Use the cmake_policy
  command to set the policy and suppress this warning.

  Use execute_process() instead.
Call Stack (most recent call first):
  CMakeLists.txt:94 (find_package)
This warning is for project developers.  Use -Wno-dev to suppress it.
[0m
[33mCMake Warning (dev) at build/cmake/Modules/FindIODBC.cmake:79 (exec_program):
  Policy CMP0153 is not set: The exec_program command should not be called.
  Run "cmake --help-policy CMP0153" for policy details.  Use the cmake_policy
  command to set the policy and suppress this warning.

  Use execute_process() instead.
Call Stack (most recent call first):
  CMakeLists.txt:94 (find_package)
This warning is for project developers.  Use -Wno-dev to suppress it.
[0m
-- Found IODBC: /nix/store/nshsbqz9ikl28s8sl7nbnc646rhlj7m2-libiodbc-3.52.16/bin/iodbc-config  
[0mFound iodbc, using it as ODBC library.[0m
-- Checking for modules 'libpcre;libpcrecpp'
--   Found libpcre, version 8.45
--   Found libpcrecpp, version 8.45
-- Checking for module 'cairo>=1.5.12'
--   Found cairo, version 1.18.0
-- Checking for module 'uuid'
--   Found uuid, version 2.39.3
-- Checking for module 'libzip'
--   Found libzip, version 1.10.1
-- Checking for module 'libsecret-1'
--   Found libsecret-1, version 0.21.3
Package libpcre2-8 was not found in the pkg-config search path.
Perhaps you should add the directory containing `libpcre2-8.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libpcre2-8', required by 'glib-2.0', not found
Package libpcre2-8 was not found in the pkg-config search path.
Perhaps you should add the directory containing `libpcre2-8.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libpcre2-8', required by 'glib-2.0', not found
Package libpcre2-8 was not found in the pkg-config search path.
Perhaps you should add the directory containing `libpcre2-8.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libpcre2-8', required by 'glib-2.0', not found
Package libpcre2-8 was not found in the pkg-config search path.
Perhaps you should add the directory containing `libpcre2-8.pc'
to the PKG_CONFIG_PATH environment variable
Package 'libpcre2-8', required by 'glib-2.0', not found
-- Looking for include file sys/prctl.h
-- Looking for include file sys/prctl.h - found
-- Looking for strtol
-- Looking for strtol - found
-- Looking for strtoll
-- Looking for strtoll - found
-- Looking for strtold
-- Looking for strtold - found
-- Looking for strtoull
-- Looking for strtoull - found
-- Looking for strtoimax
-- Looking for strtoimax - found
-- Looking for strtoumax
-- Looking for strtoumax - found
[0mWITH_ANTLR_JAR: /nix/store/j9q7qirbgnlbmfd1xnin8mlwjfgp5xm9-antlr-4.12.0-complete.jar[0m
[33mCMake Warning at CMakeLists.txt:161 (message):
  antlr-4.12.0-complete.jar or java runtime wasn't found which is required if
  you'd like to rebuild Lexer and Parser files

[0m
[0mFound Scintilla Version: 4.1.5[0m
-- Configuring done (10.3s)
-- Generating done (0.4s)
[33mCMake Warning:
  Manually-specified variables were not used by the project:

    BUILD_TESTING
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_INSTALL_BINDIR
    CMAKE_INSTALL_DOCDIR
    CMAKE_INSTALL_INCLUDEDIR
    CMAKE_INSTALL_INFODIR
    CMAKE_INSTALL_LIBDIR
    CMAKE_INSTALL_LIBEXECDIR
    CMAKE_INSTALL_LOCALEDIR
    CMAKE_INSTALL_MANDIR
    CMAKE_INSTALL_OLDINCLUDEDIR
    CMAKE_INSTALL_SBINDIR
    CMAKE_POLICY_DEFAULT_CMP0025

[0m
-- Build files have been written to: /build/mysql-workbench-community-8.0.36-src/build
cmake: enabled parallel building
cmake: enabled parallel installing
@nix { "action": "setPhase", "phase": "buildPhase" }
Running phase: buildPhase
build flags: -j16
[1/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/src/DBCS.cxx.o
[2/788] Building C object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/scintilla-marshal.c.o
cc1: warning: command-line option '-Wno-deprecated-copy' is valid for C++/ObjC++ but not for C
cc1: warning: command-line option '-Wno-overloaded-virtual=0' is valid for C++/ObjC++ but not for C
[3/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/src/CharClassify.cxx.o
[4/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/src/CaseFolder.cxx.o
[5/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/src/Catalogue.cxx.o
[6/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/src/CaseConvert.cxx.o
[7/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/src/CallTip.cxx.o
[8/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/src/KeyMap.cxx.o
[9/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/src/EditModel.cxx.o
[10/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/src/AutoComplete.cxx.o
[11/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/src/Decoration.cxx.o
[12/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/src/ExternalLexer.cxx.o
[13/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/src/Indicator.cxx.o
[14/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/src/LineMarker.cxx.o
[15/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/src/MarginView.cxx.o
[16/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/src/RESearch.cxx.o
[17/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/PlatGTK.cxx.o
[18/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/src/Selection.cxx.o
[19/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/src/Style.cxx.o
[20/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/src/UniConversion.cxx.o
[21/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/ScintillaGTKAccessible.cxx.o
/build/mysql-workbench-community-8.0.36-src/ext/scintilla/gtk/ScintillaGTKAccessible.cxx:158:20: warning: Deprecated pre-processor symbol: replace with "G_ADD_PRIVATE"
  158 |         return SCINTILLA_OBJECT_ACCESSIBLE_GET_PRIVATE(accessible)->pscin;
      |                    ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~          
/build/mysql-workbench-community-8.0.36-src/ext/scintilla/gtk/ScintillaGTKAccessible.cxx:1170:20: warning: Deprecated pre-processor symbol: replace with "G_ADD_PRIVATE"
 1170 |         ScintillaObjectAccessiblePrivate *priv = SCINTILLA_OBJECT_ACCESSIBLE_GET_PRIVATE(accessible);
      |                    ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/mysql-workbench-community-8.0.36-src/ext/scintilla/gtk/ScintillaGTKAccessible.cxx:1182:20: warning: Deprecated pre-processor symbol: replace with "G_ADD_PRIVATE"
 1182 |         ScintillaObjectAccessiblePrivate *priv = SCINTILLA_OBJECT_ACCESSIBLE_GET_PRIVATE(accessible);
      |                    ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/mysql-workbench-community-8.0.36-src/ext/scintilla/gtk/ScintillaGTKAccessible.cxx:1199:20: warning: Deprecated pre-processor symbol: replace with "G_ADD_PRIVATE"
 1199 |         ScintillaObjectAccessiblePrivate *priv = SCINTILLA_OBJECT_ACCESSIBLE_GET_PRIVATE(object);
      |                    ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/mysql-workbench-community-8.0.36-src/ext/scintilla/gtk/ScintillaGTKAccessible.cxx:1230:20: warning: Deprecated pre-processor symbol: replace with "G_ADD_PRIVATE"
 1230 |         ScintillaObjectAccessiblePrivate *priv = SCINTILLA_OBJECT_ACCESSIBLE_GET_PRIVATE(accessible);
      |                    ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/mysql-workbench-community-8.0.36-src/ext/scintilla/gtk/ScintillaGTKAccessible.cxx: In function 'GType scintilla_object_accessible_get_type(GType)':
/build/mysql-workbench-community-8.0.36-src/ext/scintilla/gtk/ScintillaGTKAccessible.cxx:1020:25: warning: cast between incompatible function types from 'void (*)(ScintillaObjectAccessibleClass*)' {aka 'void (*)(GtkAccessibleClass*)'} to 'GClassInitFunc' {aka 'void (*)(void*, void*)'} [-Wcast-function-type]
 1020 |                         (GClassInitFunc) scintilla_object_accessible_class_init,        /* class init */
      |                         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/mysql-workbench-community-8.0.36-src/ext/scintilla/gtk/ScintillaGTKAccessible.cxx:1025:25: warning: cast between incompatible function types from 'void (*)(ScintillaObjectAccessible*)' {aka 'void (*)(GtkAccessible*)'} to 'GInstanceInitFunc' {aka 'void (*)(GTypeInstance*, void*)'} [-Wcast-function-type]
 1025 |                         (GInstanceInitFunc) scintilla_object_accessible_init,           /* instance init */
      |                         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/mysql-workbench-community-8.0.36-src/ext/scintilla/gtk/ScintillaGTKAccessible.cxx:1030:25: warning: cast between incompatible function types from 'void (*)(AtkTextIface*)' to 'GInterfaceInitFunc' {aka 'void (*)(void*, void*)'} [-Wcast-function-type]
 1030 |                         (GInterfaceInitFunc) ScintillaGTKAccessible::AtkTextIface::init,
      |                         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/mysql-workbench-community-8.0.36-src/ext/scintilla/gtk/ScintillaGTKAccessible.cxx:1036:25: warning: cast between incompatible function types from 'void (*)(AtkEditableTextIface*)' to 'GInterfaceInitFunc' {aka 'void (*)(void*, void*)'} [-Wcast-function-type]
 1036 |                         (GInterfaceInitFunc) ScintillaGTKAccessible::AtkEditableTextIface::init,
      |                         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
[22/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/src/UniqueString.cxx.o
[23/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexlib/Accessor.cxx.o
[24/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexlib/CharacterSet.cxx.o
[25/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexlib/DefaultLexer.cxx.o
[26/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/src/ScintillaBase.cxx.o
[27/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexlib/LexerBase.cxx.o
[28/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexlib/LexerNoExceptions.cxx.o
[29/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/src/CellBuffer.cxx.o
[30/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexlib/CharacterCategory.cxx.o
[31/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/src/EditView.cxx.o
[32/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexlib/StyleContext.cxx.o
[33/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexlib/LexerModule.cxx.o
[34/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexlib/LexerSimple.cxx.o
[35/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/ScintillaGTK.cxx.o
/build/mysql-workbench-community-8.0.36-src/ext/scintilla/gtk/ScintillaGTK.cxx: In function 'std::vector<int> MapImeIndicators(PangoAttrList*, const char*)':
/build/mysql-workbench-community-8.0.36-src/ext/scintilla/gtk/ScintillaGTK.cxx:2290:48: warning: enumeration value 'PANGO_UNDERLINE_SINGLE_LINE' not handled in switch [-Wswitch]
 2290 |                                         switch (uline) {
      |                                                ^
/build/mysql-workbench-community-8.0.36-src/ext/scintilla/gtk/ScintillaGTK.cxx:2290:48: warning: enumeration value 'PANGO_UNDERLINE_DOUBLE_LINE' not handled in switch [-Wswitch]
/build/mysql-workbench-community-8.0.36-src/ext/scintilla/gtk/ScintillaGTK.cxx:2290:48: warning: enumeration value 'PANGO_UNDERLINE_ERROR_LINE' not handled in switch [-Wswitch]
/build/mysql-workbench-community-8.0.36-src/ext/scintilla/gtk/ScintillaGTK.cxx: In member function 'void Scintilla::ScintillaGTK::SetCandidateWindowPos()':
/build/mysql-workbench-community-8.0.36-src/ext/scintilla/gtk/ScintillaGTK.cxx:2328:33: warning: missing initializer for member '_cairo_rectangle_int::y' [-Wmissing-field-initializers]
 2328 |         GdkRectangle imeBox = {0}; // No need to set width
      |                                 ^
/build/mysql-workbench-community-8.0.36-src/ext/scintilla/gtk/ScintillaGTK.cxx:2328:33: warning: missing initializer for member '_cairo_rectangle_int::width' [-Wmissing-field-initializers]
/build/mysql-workbench-community-8.0.36-src/ext/scintilla/gtk/ScintillaGTK.cxx:2328:33: warning: missing initializer for member '_cairo_rectangle_int::height' [-Wmissing-field-initializers]
/build/mysql-workbench-community-8.0.36-src/ext/scintilla/gtk/ScintillaGTK.cxx: In function 'GType scintilla_get_type()':
/build/mysql-workbench-community-8.0.36-src/ext/scintilla/gtk/ScintillaGTK.cxx:3023:41: warning: cast between incompatible function types from 'void (*)(ScintillaClass*)' {aka 'void (*)(_ScintillaClass*)'} to 'GClassInitFunc' {aka 'void (*)(void*, void*)'} [-Wcast-function-type]
 3023 |                                         (GClassInitFunc) scintilla_class_init,
      |                                         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/mysql-workbench-community-8.0.36-src/ext/scintilla/gtk/ScintillaGTK.cxx:3028:41: warning: cast between incompatible function types from 'void (*)(ScintillaObject*)' {aka 'void (*)(_ScintillaObject*)'} to 'GInstanceInitFunc' {aka 'void (*)(GTypeInstance*, void*)'} [-Wcast-function-type]
 3028 |                                         (GInstanceInitFunc) scintilla_init,
      |                                         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
[36/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/src/XPM.cxx.o
[37/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexlib/WordList.cxx.o
[38/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexlib/PropSetSimple.cxx.o
[39/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/src/PositionCache.cxx.o
[40/788] Building CXX object tools/genobj/CMakeFiles/genobj.dir/genobj.cpp.o
[41/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/src/PerLine.cxx.o
[42/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexAPDL.cxx.o
[43/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexA68k.cxx.o
[44/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/src/ContractionState.cxx.o
[45/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/src/ViewStyle.cxx.o
[46/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexAsn1.cxx.o
[47/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/src/RunStyles.cxx.o
[48/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexAVE.cxx.o
[49/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexAda.cxx.o
[50/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexAVS.cxx.o
[51/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexASY.cxx.o
/build/mysql-workbench-community-8.0.36-src/ext/scintilla/lexers/LexASY.cxx: In function 'int ParseASYWord(Sci_PositionU, Scintilla::Accessor&, char*, size_t)':
/build/mysql-workbench-community-8.0.36-src/ext/scintilla/lexers/LexASY.cxx:159:38: warning: comparison of integer expressions of different signedness: 'int' and 'size_t' {aka 'long unsigned int'} [-Wsign-compare]
  159 |   while(isASYidentifier(ch) && length<word_len - 1){
      |                                ~~~~~~^~~~~~~~~~~~~
[52/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexBullant.cxx.o
[53/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexCaml.cxx.o
[54/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexAbaqus.cxx.o
[55/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexAU3.cxx.o
[56/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexAsm.cxx.o
[57/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexBatch.cxx.o
[58/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/src/Editor.cxx.o
[59/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexBibTeX.cxx.o
[60/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexConf.cxx.o
[61/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexBasic.cxx.o
[62/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexCmake.cxx.o
[63/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexCOBOL.cxx.o
[64/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexCsound.cxx.o
[65/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexCLW.cxx.o
[66/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexCrontab.cxx.o
[67/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexCoffeeScript.cxx.o
[68/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexEDIFACT.cxx.o
[69/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexDiff.cxx.o
[70/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexDMIS.cxx.o
[71/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexBaan.cxx.o
[72/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexDMAP.cxx.o
[73/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexErrorList.cxx.o
[74/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexCSS.cxx.o
[75/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexCIL.cxx.o
[76/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexIndent.cxx.o
[77/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexEiffel.cxx.o
[78/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexForth.cxx.o
[79/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexGAP.cxx.o
[80/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexGui4Cli.cxx.o
[81/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexEScript.cxx.o
[82/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexBash.cxx.o
[83/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexECL.cxx.o
[84/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexErlang.cxx.o
[85/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexD.cxx.o
[86/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexFlagship.cxx.o
[87/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexInno.cxx.o
[88/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexKix.cxx.o
[89/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexMake.cxx.o
[90/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexFortran.cxx.o
[91/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexLout.cxx.o
[92/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexKVIrc.cxx.o
[93/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexHaskell.cxx.o
[94/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexHex.cxx.o
[95/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexLisp.cxx.o
[96/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexMaxima.cxx.o
[97/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexMarkdown.cxx.o
[98/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexMagik.cxx.o
[99/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexMPT.cxx.o
[100/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexNull.cxx.o
[101/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexLua.cxx.o
[102/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexJSON.cxx.o
[103/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexCPP.cxx.o
[104/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexMSSQL.cxx.o
[105/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexMMIXAL.cxx.o
/build/mysql-workbench-community-8.0.36-src/ext/scintilla/lexers/LexMMIXAL.cxx: In function 'void ColouriseMMIXALDoc(Sci_PositionU, Sci_Position, int, Scintilla::WordList**, Scintilla::Accessor&)':
/build/mysql-workbench-community-8.0.36-src/ext/scintilla/lexers/LexMMIXAL.cxx:106:56: warning: 'void* __builtin_memmove(void*, const void*, long unsigned int)' forming offset 100 is out of the bounds [0, 100] of object 's' with type 'char [100]' [-Warray-bounds=]
  106 |                                                 *(s+i) = *(s+i+1);
      |                                                 ~~~~~~~^~~~~~~~~~
/build/mysql-workbench-community-8.0.36-src/ext/scintilla/lexers/LexMMIXAL.cxx:102:38: note: 's' declared here
  102 |                                 char s[100];
      |                                      ^
[106/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexLaTeX.cxx.o
[107/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexMatlab.cxx.o
[108/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexNimrod.cxx.o
[109/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexModula.cxx.o
[110/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexMySQL.cxx.o
[111/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexMetapost.cxx.o
/build/mysql-workbench-community-8.0.36-src/ext/scintilla/lexers/LexMetapost.cxx: In function 'int ParseMetapostWord(Sci_PositionU, Scintilla::Accessor&, char*, size_t)':
/build/mysql-workbench-community-8.0.36-src/ext/scintilla/lexers/LexMetapost.cxx:343:58: warning: comparison of integer expressions of different signedness: 'int' and 'long unsigned int' [-Wsign-compare]
  343 |   while(isMETAPOSTidentifier(ch) && isalpha(ch) && length<word_len - 1){
      |                                                    ~~~~~~^~~~~~~~~~~~~
[112/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexPLM.cxx.o
[113/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexOpal.cxx.o
[114/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexPB.cxx.o
[115/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexNsis.cxx.o
[116/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexNim.cxx.o
[117/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexProps.cxx.o
[118/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexPO.cxx.o
[119/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexOScript.cxx.o
[120/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexPascal.cxx.o
[121/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexPOV.cxx.o
[122/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexPowerPro.cxx.o
[123/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/src/Document.cxx.o
[124/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexPowerShell.cxx.o
[125/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexR.cxx.o
[126/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexSAS.cxx.o
[127/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexScriptol.cxx.o
[128/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexRebol.cxx.o
[129/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexSML.cxx.o
[130/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexPS.cxx.o
[131/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexStata.cxx.o
[132/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexSorcus.cxx.o
[133/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexProgress.cxx.o
[134/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexSmalltalk.cxx.o
[135/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexRegistry.cxx.o
[136/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexRuby.cxx.o
[137/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexTACL.cxx.o
[138/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexTAL.cxx.o
[139/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexRust.cxx.o
[140/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexSpice.cxx.o
[141/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexSpecman.cxx.o
[142/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexTxt2tags.cxx.o
[143/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexTCL.cxx.o
[144/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexHTML.cxx.o
[145/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexTeX.cxx.o
/build/mysql-workbench-community-8.0.36-src/ext/scintilla/lexers/LexTeX.cxx: In function 'Sci_Position ParseTeXCommand(Sci_PositionU, Scintilla::Accessor&, char*, size_t)':
/build/mysql-workbench-community-8.0.36-src/ext/scintilla/lexers/LexTeX.cxx:310:75: warning: comparison of integer expressions of different signedness: 'Sci_Position' {aka 'long int'} and 'size_t' {aka 'long unsigned int'} [-Wsign-compare]
  310 |      while(isWordChar(ch) && !isNumber(ch) && ch!='_' && ch!='.' && length<commanr_len - 1){
      |                                                                     ~~~~~~^~~~~~~~~~~~~~~~
[146/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexSTTXT.cxx.o
[147/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexTCMD.cxx.o
[148/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexYAML.cxx.o
[149/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexPython.cxx.o
[150/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexSQL.cxx.o
[151/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexVB.cxx.o
[152/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexVHDL.cxx.o
[153/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexTADS3.cxx.o
[154/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexPerl.cxx.o
[155/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexVisualProlog.cxx.o
[156/788] Building CXX object frontend/linux/linux_utilities/CMakeFiles/linux_utilities.dir/auto_completable.cpp.o
[157/788] Building CXX object ext/scintilla/gtk/CMakeFiles/wbscintilla.dir/__/lexers/LexVerilog.cxx.o
[158/788] Building CXX object frontend/linux/linux_utilities/CMakeFiles/linux_utilities.dir/widgets_auto_cleaner.cpp.o
[159/788] Linking CXX shared library ext/scintilla/gtk/libwbscintilla.so.4.1.5
[160/788] Creating library symlink ext/scintilla/gtk/libwbscintilla.so
[161/788] Building CXX object library/base/CMakeFiles/wbbase.dir/accessibility.cpp.o
[162/788] Building CXX object frontend/linux/linux_utilities/CMakeFiles/linux_utilities.dir/image_cache.cpp.o
[163/788] Building CXX object frontend/linux/linux_utilities/CMakeFiles/linux_utilities.dir/main_app.cpp.o
[164/788] Building CXX object frontend/linux/linux_utilities/CMakeFiles/linux_utilities.dir/editable_iconview.cpp.o
[165/788] Building CXX object frontend/linux/linux_utilities/CMakeFiles/linux_utilities.dir/multi_view.cpp.o
[166/788] Building CXX object library/base/CMakeFiles/wbbase.dir/util_functions.cpp.o
[167/788] Building CXX object frontend/linux/linux_utilities/CMakeFiles/linux_utilities.dir/treemodel_wrapper.cpp.o
[168/788] Building CXX object frontend/linux/linux_utilities/CMakeFiles/linux_utilities.dir/widget_saver.cpp.o
[169/788] Building CXX object frontend/linux/linux_utilities/CMakeFiles/linux_utilities.dir/gtk_helpers.cpp.o
[170/788] Building CXX object library/base/CMakeFiles/wbbase.dir/sqlstring.cpp.o
[171/788] Building CXX object library/base/CMakeFiles/wbbase.dir/geometry.cpp.o
[172/788] Building CXX object frontend/linux/linux_utilities/CMakeFiles/linux_utilities.dir/form_view_base.cpp.o
[173/788] Building CXX object library/base/CMakeFiles/wbbase.dir/threaded_timer.cpp.o
[174/788] Building CXX object library/base/CMakeFiles/wbbase.dir/file_functions.cpp.o
[175/788] Building CXX object library/base/CMakeFiles/wbbase.dir/notifications.cpp.o
[176/788] Building CXX object frontend/linux/linux_utilities/CMakeFiles/linux_utilities.dir/notebook_dockingpoint.cpp.o
[177/788] Building CXX object library/base/CMakeFiles/wbbase.dir/file_utilities.cpp.o
[178/788] Building CXX object library/base/CMakeFiles/wbbase.dir/threading.cpp.o
[179/788] Building CXX object frontend/linux/sqlide/CMakeFiles/sqlide.dir/grid_view.cpp.o
[180/788] Building CXX object frontend/linux/linux_utilities/CMakeFiles/linux_utilities.dir/listmodel_wrapper.cpp.o
[181/788] Building CXX object library/base/CMakeFiles/wbbase.dir/log.cpp.o
[182/788] Building CXX object library/base/CMakeFiles/wbbase.dir/boost_fix.cpp.o
[183/788] Building CXX object frontend/linux/sqlide/CMakeFiles/sqlide.dir/grid_view_model.cpp.o
[184/788] Building CXX object library/base/CMakeFiles/wbbase.dir/profiling.cpp.o
[185/788] Building CXX object library/base/CMakeFiles/wbbase.dir/data_types.cpp.o
[186/788] Building CXX object library/base/CMakeFiles/wbbase.dir/drawing.cpp.o
[187/788] Building CXX object library/base/CMakeFiles/wbbase.dir/xml_functions.cpp.o
[188/788] Building CXX object library/base/CMakeFiles/wbbase.dir/string_utilities.cpp.o
[189/788] Building CXX object library/base/CMakeFiles/wbbase.dir/symbol-info.cpp.o
[190/788] Building CXX object library/base/CMakeFiles/wbbase.dir/utf8string.cpp.o
[191/788] Building CXX object library/base/CMakeFiles/wbbase.dir/config_file.cpp.o
[192/788] Building CXX object library/mysql.canvas/src/CMakeFiles/mdcanvas.dir/mdc_algorithms.cpp.o
[193/788] Building CXX object library/base/CMakeFiles/wbbase.dir/ui_form.cpp.o
[194/788] Building CXX object frontend/linux/linux_utilities/CMakeFiles/linux_utilities.dir/plugin_editor_base.cpp.o
[195/788] Building CXX object library/base/CMakeFiles/wbbase.dir/drawing_gtk.cpp.o
[196/788] Building CXX object library/mysql.canvas/src/CMakeFiles/mdcanvas.dir/mdc_area_group.cpp.o
[197/788] Building CXX object library/mysql.canvas/src/CMakeFiles/mdcanvas.dir/mdc_bounds_magnet.cpp.o
[198/788] Linking CXX shared library library/base/libwbbase.so.8.0.36
[199/788] Creating library symlink library/base/libwbbase.so
[200/788] Building CXX object library/mysql.canvas/src/CMakeFiles/mdcanvas.dir/mdc_box.cpp.o
[201/788] Building CXX object library/mysql.canvas/src/CMakeFiles/mdcanvas.dir/mdc_back_layer.cpp.o
[202/788] Building CXX object library/mysql.canvas/src/CMakeFiles/mdcanvas.dir/mdc_box_handle.cpp.o
[203/788] Building CXX object library/mysql.canvas/src/CMakeFiles/mdcanvas.dir/mdc_draw_util.cpp.o
[204/788] Building CXX object frontend/linux/sqlide/CMakeFiles/sqlide.dir/__/mforms/record_grid_view.cpp.o
[205/788] Building CXX object library/mysql.canvas/src/CMakeFiles/mdcanvas.dir/mdc_canvas_view_opengl.cpp.o
[206/788] Building CXX object library/mysql.canvas/src/CMakeFiles/mdcanvas.dir/mdc_button.cpp.o
[207/788] Building CXX object library/mysql.canvas/src/CMakeFiles/mdcanvas.dir/mdc_common.cpp.o
[208/788] Building CXX object library/mysql.canvas/src/CMakeFiles/mdcanvas.dir/mdc_canvas_view_printing.cpp.o
[209/788] Building CXX object library/mysql.canvas/src/CMakeFiles/mdcanvas.dir/mdc_canvas_view_image.cpp.o
[210/788] Building CXX object frontend/linux/sqlide/CMakeFiles/sqlide.dir/recordset_view.cpp.o
[211/788] Building CXX object library/mysql.canvas/src/CMakeFiles/mdcanvas.dir/mdc_canvas_view_glx.cpp.o
[212/788] Building CXX object library/mysql.canvas/src/CMakeFiles/mdcanvas.dir/mdc_connector.cpp.o
[213/788] Building CXX object library/mysql.canvas/src/CMakeFiles/mdcanvas.dir/mdc_canvas_view_x11.cpp.o
[214/788] Building CXX object library/mysql.canvas/src/CMakeFiles/mdcanvas.dir/mdc_figure.cpp.o
[215/788] Building CXX object library/mysql.canvas/src/CMakeFiles/mdcanvas.dir/mdc_icon_text.cpp.o
[216/788] Building CXX object library/mysql.canvas/src/CMakeFiles/mdcanvas.dir/mdc_vertex_handle.cpp.o
[217/788] Building CXX object library/mysql.canvas/src/CMakeFiles/mdcanvas.dir/mdc_canvas_view.cpp.o
[218/788] Building CXX object library/mysql.canvas/src/CMakeFiles/mdcanvas.dir/mdc_item_handle.cpp.o
[219/788] Building CXX object library/mysql.canvas/src/CMakeFiles/mdcanvas.dir/mdc_layouter.cpp.o
[220/788] Building CXX object library/mysql.canvas/src/CMakeFiles/mdcanvas.dir/mdc_image.cpp.o
[221/788] Building CXX object library/mysql.canvas/src/CMakeFiles/mdcanvas.dir/mdc_line_segment_handle.cpp.o
[222/788] Building CXX object library/mysql.canvas/src/CMakeFiles/mdcanvas.dir/mdc_rectangle.cpp.o
[223/788] Building CXX object library/mysql.canvas/src/CMakeFiles/mdcanvas.dir/mdc_canvas_item.cpp.o
[224/788] Building CXX object library/mysql.canvas/src/CMakeFiles/mdcanvas.dir/mdc_group.cpp.o
[225/788] Building CXX object library/cdbc/CMakeFiles/cdbc.dir/src/sql_batch_exec.cpp.o
[226/788] Building CXX object library/mysql.canvas/src/CMakeFiles/mdcanvas.dir/mdc_interaction_layer.cpp.o
[227/788] Building CXX object library/mysql.canvas/src/CMakeFiles/mdcanvas.dir/mdc_image_manager.cpp.o
[228/788] Building CXX object library/mysql.canvas/src/CMakeFiles/mdcanvas.dir/mdc_layer.cpp.o
[229/788] Building CXX object library/mysql.canvas/src/CMakeFiles/mdcanvas.dir/mdc_magnet.cpp.o
[230/788] Building CXX object library/mysql.canvas/src/CMakeFiles/mdcanvas.dir/mdc_box_side_magnet.cpp.o
[231/788] Building CXX object library/mysql.canvas/src/CMakeFiles/mdcanvas.dir/mdc_line.cpp.o
[232/788] Building CXX object library/mysql.canvas/src/CMakeFiles/mdcanvas.dir/mdc_text.cpp.o
[233/788] Building CXX object library/mysql.canvas/src/CMakeFiles/mdcanvas.dir/mdc_selection.cpp.o
[234/788] Building CXX object library/mysql.canvas/src/CMakeFiles/mdcanvas.dir/mdc_orthogonal_line_layouter.cpp.o
[235/788] Linking CXX shared library library/mysql.canvas/src/libmdcanvas.so.8.0.36
[236/788] Creating library symlink library/mysql.canvas/src/libmdcanvas.so
[237/788] Building CXX object library/forms/CMakeFiles/mforms.dir/app.cpp.o
[238/788] Building CXX object library/forms/CMakeFiles/mforms.dir/base.cpp.o
[239/788] Building CXX object library/forms/CMakeFiles/mforms.dir/box.cpp.o
[240/788] Building CXX object library/forms/CMakeFiles/mforms.dir/appview.cpp.o
[241/788] Building CXX object library/mysql.canvas/src/CMakeFiles/mdcanvasgtk.dir/gtk/mdc_gtk_canvas_scroller.cpp.o
[242/788] Building CXX object library/forms/CMakeFiles/mforms.dir/canvas.cpp.o
[243/788] Building CXX object library/forms/CMakeFiles/mforms.dir/checkbox.cpp.o
[244/788] Building CXX object library/forms/CMakeFiles/mforms.dir/button.cpp.o
[245/788] Building CXX object library/forms/CMakeFiles/mforms.dir/container.cpp.o
[246/788] Building CXX object library/mysql.canvas/src/CMakeFiles/mdcanvasgtk.dir/gtk/mdc_gtk_canvas_view.cpp.o
[247/788] Building CXX object library/forms/CMakeFiles/mforms.dir/drawbox.cpp.o
[248/788] Linking CXX shared library library/mysql.canvas/src/libmdcanvasgtk.so.8.0.36
[249/788] Creating library symlink library/mysql.canvas/src/libmdcanvasgtk.so
[250/788] Building CXX object library/forms/CMakeFiles/mforms.dir/find_panel.cpp.o
[251/788] Building CXX object library/forms/CMakeFiles/mforms.dir/filechooser.cpp.o
[252/788] Building CXX object library/cdbc/CMakeFiles/cdbc.dir/src/driver_manager.cpp.o
[253/788] Linking CXX shared library library/cdbc/libcdbc.so.8.0.36
[254/788] Creating library symlink library/cdbc/libcdbc.so
[255/788] Building CXX object library/forms/CMakeFiles/mforms.dir/dockingpoint.cpp.o
[256/788] Building CXX object library/forms/CMakeFiles/mforms.dir/gtk/src/active_label.cpp.o
[257/788] Building CXX object library/forms/CMakeFiles/mforms.dir/form.cpp.o
[258/788] Building CXX object library/forms/CMakeFiles/mforms.dir/fs_object_selector.cpp.o
[259/788] Building CXX object library/forms/CMakeFiles/mforms.dir/gtk/src/lf_button.cpp.o
[260/788] Building CXX object library/forms/CMakeFiles/mforms.dir/gtk/src/lf_box.cpp.o
[261/788] Building CXX object library/forms/CMakeFiles/mforms.dir/gtk/src/lf_code_editor.cpp.o
[262/788] Building CXX object library/forms/CMakeFiles/mforms.dir/gtk/src/lf_drawbox.cpp.o
[263/788] Building CXX object library/forms/CMakeFiles/mforms.dir/gtk/src/lf_find_panel.cpp.o
[264/788] Building CXX object library/forms/CMakeFiles/mforms.dir/code_editor.cpp.o
[265/788] Building CXX object library/forms/CMakeFiles/mforms.dir/gtk/src/lf_hypertext.cpp.o
[266/788] Building CXX object library/forms/CMakeFiles/mforms.dir/gtk/src/lf_label.cpp.o
[267/788] Building CXX object library/forms/CMakeFiles/mforms.dir/gtk/src/lf_menu.cpp.o
[268/788] Building CXX object library/forms/CMakeFiles/mforms.dir/gtk/src/lf_listbox.cpp.o
[269/788] Building CXX object library/forms/CMakeFiles/mforms.dir/gtk/src/lf_menubar.cpp.o
[270/788] Building CXX object library/forms/CMakeFiles/mforms.dir/gtk/src/lf_form.cpp.o
[271/788] Building CXX object library/forms/CMakeFiles/mforms.dir/gtk/src/lf_native.cpp.o
[272/788] Building CXX object library/forms/CMakeFiles/mforms.dir/gtk/src/lf_panel.cpp.o
[273/788] Building CXX object library/forms/CMakeFiles/mforms.dir/gtk/src/lf_mforms.cpp.o
[274/788] Building CXX object library/forms/CMakeFiles/mforms.dir/gtk/src/lf_popover.cpp.o
[275/788] Building CXX object library/forms/CMakeFiles/mforms.dir/gtk/src/lf_popup.cpp.o
[276/788] Building CXX object library/forms/CMakeFiles/mforms.dir/gtk/src/lf_scrollpanel.cpp.o
[277/788] Building CXX object library/forms/CMakeFiles/mforms.dir/gtk/src/lf_radiobutton.cpp.o
[278/788] Building CXX object library/forms/CMakeFiles/mforms.dir/gtk/src/lf_splitter.cpp.o
[279/788] Building CXX object library/forms/CMakeFiles/mforms.dir/gtk/src/lf_selector.cpp.o
[280/788] Building CXX object library/forms/CMakeFiles/mforms.dir/gtk/src/lf_textbox.cpp.o
[281/788] Building CXX object library/forms/CMakeFiles/mforms.dir/gtk/src/lf_textentry.cpp.o
[282/788] Building CXX object library/forms/CMakeFiles/mforms.dir/imagebox.cpp.o
[283/788] Building CXX object library/forms/CMakeFiles/mforms.dir/gtk/src/lf_tabview.cpp.o
[284/788] Building CXX object library/forms/CMakeFiles/mforms.dir/label.cpp.o
[285/788] Building CXX object library/forms/CMakeFiles/mforms.dir/gtk/src/lf_table.cpp.o
[286/788] Building CXX object library/forms/CMakeFiles/mforms.dir/password_cache.cpp.o
[287/788] Building CXX object library/forms/CMakeFiles/mforms.dir/gtk/src/lf_toolbar.cpp.o
[288/788] Building CXX object library/forms/CMakeFiles/mforms.dir/hypertext.cpp.o
[289/788] Building CXX object library/forms/CMakeFiles/mforms.dir/listbox.cpp.o
[290/788] Building CXX object library/forms/CMakeFiles/mforms.dir/gtk/src/mforms_acc.cpp.o
[291/788] Building CXX object library/forms/CMakeFiles/mforms.dir/native.cpp.o
[292/788] Building CXX object library/forms/CMakeFiles/mforms.dir/gtk/src/lf_utilities.cpp.o
[293/788] Building CXX object library/forms/CMakeFiles/mforms.dir/mforms.cpp.o
[294/788] Building CXX object library/forms/CMakeFiles/mforms.dir/panel.cpp.o
[295/788] Building CXX object library/forms/CMakeFiles/mforms.dir/gtk/src/lf_wizard.cpp.o
[296/788] Building CXX object library/forms/CMakeFiles/mforms.dir/gtk/src/lf_view.cpp.o
[297/788] Building CXX object library/forms/CMakeFiles/mforms.dir/progressbar.cpp.o
[298/788] Building CXX object library/forms/CMakeFiles/mforms.dir/popover.cpp.o
[299/788] Building CXX object library/forms/CMakeFiles/mforms.dir/gtk/src/lf_treeview.cpp.o
[300/788] Building CXX object library/forms/CMakeFiles/mforms.dir/popup.cpp.o
[301/788] Building CXX object library/forms/CMakeFiles/mforms.dir/menu.cpp.o
[302/788] Building CXX object library/forms/CMakeFiles/mforms.dir/sectionbox.cpp.o
[303/788] Building CXX object library/forms/CMakeFiles/mforms.dir/gridview.cpp.o
[304/788] Building CXX object library/forms/CMakeFiles/mforms.dir/scrollpanel.cpp.o
[305/788] Building CXX object library/forms/CMakeFiles/mforms.dir/menubar.cpp.o
[306/788] Building CXX object library/forms/CMakeFiles/mforms.dir/radiobutton.cpp.o
[307/788] Building CXX object library/forms/CMakeFiles/mforms.dir/table.cpp.o
[308/788] Building CXX object library/forms/CMakeFiles/mforms.dir/selector.cpp.o
[309/788] Building CXX object library/forms/CMakeFiles/mforms.dir/tabview_dock.cpp.o
[310/788] Building CXX object library/forms/CMakeFiles/mforms.dir/splitter.cpp.o
[311/788] Building CXX object library/forms/CMakeFiles/mforms.dir/simpleform.cpp.o
[312/788] Building CXX object library/forms/CMakeFiles/mforms.dir/task_sidebar.cpp.o
[313/788] Swig compile cairo.i for python
[314/788] Building CXX object library/forms/CMakeFiles/mforms.dir/toolbar.cpp.o
[315/788] Building CXX object library/forms/CMakeFiles/mforms.dir/tabswitcher.cpp.o
[316/788] Building CXX object library/forms/CMakeFiles/mforms.dir/textentry.cpp.o
[317/788] Building CXX object library/forms/CMakeFiles/mforms.dir/textbox.cpp.o
[318/788] Building CXX object library/forms/CMakeFiles/mforms.dir/home_screen_helpers.cpp.o
[319/788] Building CXX object library/forms/CMakeFiles/mforms.dir/widgets.cpp.o
[320/788] Building CXX object library/forms/CMakeFiles/mforms.dir/tabview.cpp.o
[321/788] Building CXX object library/forms/CMakeFiles/mforms.dir/wizard.cpp.o
[322/788] Building CXX object library/forms/CMakeFiles/mforms.dir/view.cpp.o
[323/788] Building CXX object library/forms/CMakeFiles/mforms.dir/treeview.cpp.o
[324/788] Building CXX object library/forms/CMakeFiles/mforms.dir/home_screen_documents.cpp.o
[325/788] Building CXX object library/forms/CMakeFiles/mforms.dir/home_screen.cpp.o
[326/788] Building CXX object library/forms/CMakeFiles/mforms.dir/utilities.cpp.o
[327/788] Building CXX object library/forms/swig/CMakeFiles/_cairo.dir/CMakeFiles/_cairo.dir/cairoPYTHON_wrap.cxx.o
[328/788] Linking CXX shared module library/forms/swig/_cairo.so
[329/788] Building CXX object library/grt/src/CMakeFiles/grt.dir/grtpp_notifications.cpp.o
[330/788] Building CXX object library/grt/src/CMakeFiles/grt.dir/grtpp_module_cpp.cpp.o
[331/788] Building CXX object library/grt/src/CMakeFiles/grt.dir/grtpp_module.cpp.o
[332/788] Building CXX object library/grt/src/CMakeFiles/grt.dir/serializer.cpp.o
[333/788] Building CXX object library/grt/src/CMakeFiles/grt.dir/grtpp_metaclass.cpp.o
[334/788] Building CXX object library/forms/CMakeFiles/mforms.dir/home_screen_connections.cpp.o
[335/788] Building CXX object library/grt/src/CMakeFiles/grt.dir/unserializer.cpp.o
[336/788] Building CXX object library/grt/src/CMakeFiles/grt.dir/diff/changelistobjects.cpp.o
[337/788] Building CXX object library/grt/src/CMakeFiles/grt.dir/grtpp_helper.cpp.o
[338/788] Building CXX object library/grt/src/CMakeFiles/grt.dir/grtpp_util.cpp.o
[339/788] Building CXX object library/grt/src/CMakeFiles/grt.dir/grt.cpp.o
[340/788] Building CXX object library/grt/src/CMakeFiles/grt.dir/diff/changefactory.cpp.o
[341/788] [mysql] Generating parser files...
FAILED: /build/mysql-workbench-community-8.0.36-src/library/parsers/mysql/MySQLLexer.h /build/mysql-workbench-community-8.0.36-src/library/parsers/mysql/MySQLLexer.tokens /build/mysql-workbench-community-8.0.36-src/library/parsers/mysql/MySQLParserBaseListener.h /build/mysql-workbench-community-8.0.36-src/library/parsers/mysql/MySQLParserBaseVisitor.h /build/mysql-workbench-community-8.0.36-src/library/parsers/mysql/MySQLParser.h /build/mysql-workbench-community-8.0.36-src/library/parsers/mysql/MySQLParserListener.h /build/mysql-workbench-community-8.0.36-src/library/parsers/mysql/MySQLParser.tokens /build/mysql-workbench-community-8.0.36-src/library/parsers/mysql/MySQLParserVisitor.h /build/mysql-workbench-community-8.0.36-src/library/parsers/mysql/MySQLLexer.cpp /build/mysql-workbench-community-8.0.36-src/library/parsers/mysql/MySQLParserBaseListener.cpp /build/mysql-workbench-community-8.0.36-src/library/parsers/mysql/MySQLParserBaseVisitor.cpp /build/mysql-workbench-community-8.0.36-src/library/parsers/mysql/MySQLParser.cpp /build/mysql-workbench-community-8.0.36-src/library/parsers/mysql/MySQLParserListener.cpp /build/mysql-workbench-community-8.0.36-src/library/parsers/mysql/MySQLParserVisitor.cpp 
cd /build/mysql-workbench-community-8.0.36-src/library/parsers/grammars && /nix/store/bc662545zjk7dkcm5mrzpj111hrgzyq1-openjdk-19.0.2+7/bin/java -Xmx1024m -jar ANTLR_JAR_PATH-NOTFOUND -Dlanguage=Cpp -listener -visitor -o ../mysql -package parsers /build/mysql-workbench-community-8.0.36-src/library/parsers/grammars/MySQLLexer.g4 /build/mysql-workbench-community-8.0.36-src/library/parsers/grammars/MySQLParser.g4
Error: Unable to access jarfile ANTLR_JAR_PATH-NOTFOUND
[342/788] Building CXX object library/grt/src/CMakeFiles/grt.dir/grtpp_value.cpp.o
[343/788] Building CXX object library/grt/src/CMakeFiles/grt.dir/diff/diffchange.cpp.o
[344/788] Building CXX object library/grt/src/CMakeFiles/grt.dir/grtpp_shell.cpp.o
[345/788] Building CXX object library/grt/src/CMakeFiles/grt.dir/grtpp_shell_python.cpp.o
[346/788] Building CXX object library/grt/src/CMakeFiles/grt.dir/grtpp_shell_python_help.cpp.o
[347/788] Building CXX object library/grt/src/CMakeFiles/grt.dir/diff/grtdiff.cpp.o
[348/788] Building CXX object library/grt/src/CMakeFiles/grt.dir/grtpp_undo_manager.cpp.o
[349/788] Building CXX object library/grt/src/CMakeFiles/grt.dir/python_grtlist.cpp.o
[350/788] Building CXX object library/grt/src/CMakeFiles/grt.dir/python_grtdict.cpp.o
[351/788] Building CXX object library/grt/src/CMakeFiles/grt.dir/python_module.cpp.o
[352/788] Building CXX object library/grt/src/CMakeFiles/grt.dir/grtpp_module_python.cpp.o
[353/788] Building CXX object library/grt/src/CMakeFiles/grt.dir/diff/grtlistdiff.cpp.o
[354/788] Building CXX object library/grt/src/CMakeFiles/grt.dir/python_grtobject.cpp.o
[355/788] Building CXX object library/grt/src/CMakeFiles/grt.dir/python_context.cpp.o
[356/788] Building CXX object library/forms/CMakeFiles/mforms.dir/jsonview.cpp.o
ninja: build stopped: subcommand failed.

```
### Additional context

Add any other context about the problem here.

### Notify maintainers
@TomaSajt

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.133.1-microsoft-standard-WSL2, NixOS, 24.05 (Uakari), 24.05.20240229.1536926`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.19.3`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/294060
