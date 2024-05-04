From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: htcondor
Date: Sat, 04 May 2024 13:01:03 +0000
Message-ID: <309035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309035
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *htcondor*

### Build log
```
htcondor> [ 13%] Building C object src/condor_utils/CMakeFiles/condor_safe_objects.dir/__/safefile/safe_fopen.c.o   
htcondor> [ 13%] Building C object src/condor_utils/CMakeFiles/condor_safe_objects.dir/__/safefile/safe_is_path_trusted.c.o                                                   
htcondor> [ 13%] Linking CXX executable condor_urlfetch
htcondor> [ 13%] Building C object src/condor_utils/CMakeFiles/condor_safe_objects.dir/__/safefile/safe_id_range_list.c.o                                                     
htcondor> [ 13%] Building CXX object src/condor_procd/CMakeFiles/procdutils.dir/__/condor_procapi/procapi_killfamily.cpp.o                                                    
htcondor> [ 13%] Built target condor_urlfetch
htcondor> [ 13%] Built target condor_safe_objects
htcondor> [ 13%] Building CXX object src/condor_utils/CMakeFiles/condor_api_objects.dir/libcondorapi_stubs.cpp.o    
htcondor> [ 14%] Building CXX object src/classad/CMakeFiles/classads_objects.dir/jsonSink.cpp.o                     
htcondor> /build/source/src/classad/fnCall.cpp: In function 'bool classad::regexp_helper(const char*, const char*, const char*, bool, std::string, Value&)':
htcondor> /build/source/src/classad/fnCall.cpp:3180:51: error: invalid conversion from 'const PCRE2_UCHAR8**' {aka 'const unsigned char**'} to 'PCRE2_UCHAR8**' {aka 'unsigned char**'} [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-fpermissive-fpermissive8;;]             
htcondor>  3180 |                         pcre2_substring_list_free((PCRE2_SPTR *) groups_pcre2);
htcondor>       |                                                   ^~~~~~~~~~~~~~~~~~~~~~~~~~~
htcondor>       |                                                   |
htcondor>       |                                                   const PCRE2_UCHAR8** {aka const unsigned char**}
htcondor> In file included from /build/source/src/classad/fnCall.cpp:41:
htcondor> /nix/store/jrqfmy2g5cvvhn5bdqm8bz59mq4f4z9h-pcre2-10.43-dev/include/pcre2.h:949:1: note:   initializing argument 1 of 'void pcre2_substring_list_free_8(PCRE2_UCHAR8**)'
htcondor>   949 | PCRE2_TYPES_STRUCTURES_AND_FUNCTIONS
htcondor>       | ^
htcondor> [ 14%] Building CXX object src/condor_procd/CMakeFiles/procdutils.dir/__/condor_starter.V6.1/cgroup.linux.cpp.o                                                     
htcondor> make[2]: *** [src/classad/CMakeFiles/classads_objects.dir/build.make:202: src/classad/CMakeFiles/classads_objects.dir/fnCall.cpp.o] Error 1
htcondor> make[2]: *** Waiting for unfinished jobs....
htcondor> [ 14%] Building CXX object src/condor_utils/CMakeFiles/condor_api_objects.dir/__/condor_sysapi/kernel_version.cpp.o                                                 
htcondor> [ 14%] Building CXX object src/condor_utils/CMakeFiles/condor_api_objects.dir/__/condor_sysapi/reconfig.cpp.o
```
  Full build log
<pre>
@nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: unpackPhase
unpacking source archive /nix/store/x1sd75z5z8bjnv014vwd6wwa0n7z9357-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: configurePhase
fixing cmake files...
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/axf0m8k4gry342cbz167s9174h46yk83-htcondor-23.4.0/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/axf0m8k4gry342cbz167s9174h46yk83-htcondor-23.4.0/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/axf0m8k4gry342cbz167s9174h46yk83-htcondor-23.4.0/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/axf0m8k4gry342cbz167s9174h46yk83-htcondor-23.4.0/share/doc/CONDOR -DCMAKE_INSTALL_INFODIR=/nix/store/axf0m8k4gry342cbz167s9174h46yk83-htcondor-23.4.0/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/axf0m8k4gry342cbz167s9174h46yk83-htcondor-23.4.0/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/axf0m8k4gry342cbz167s9174h46yk83-htcondor-23.4.0/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/axf0m8k4gry342cbz167s9174h46yk83-htcondor-23.4.0/include -DCMAKE_INSTALL_SBINDIR=/nix/store/axf0m8k4gry342cbz167s9174h46yk83-htcondor-23.4.0/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/axf0m8k4gry342cbz167s9174h46yk83-htcondor-23.4.0/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/axf0m8k4gry342cbz167s9174h46yk83-htcondor-23.4.0/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_OSX_SYSROOT= -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/ac1hb5dc2z4biwgy8mjrhlifffkkrvdq-gcc-wrapper-13.2.0/bin/strip -DCMAKE_RANLIB=/nix/store/ac1hb5dc2z4biwgy8mjrhlifffkkrvdq-gcc-wrapper-13.2.0/bin/ranlib -DCMAKE_AR=/nix/store/ac1hb5dc2z4biwgy8mjrhlifffkkrvdq-gcc-wrapper-13.2.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/axf0m8k4gry342cbz167s9174h46yk83-htcondor-23.4.0 -DSYSTEM_NAME=NixOS -DWITH_PYTHON_BINDINGS=false
-- The C compiler identification is GNU 13.2.0
-- The CXX compiler identification is GNU 13.2.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/ac1hb5dc2z4biwgy8mjrhlifffkkrvdq-gcc-wrapper-13.2.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/ac1hb5dc2z4biwgy8mjrhlifffkkrvdq-gcc-wrapper-13.2.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- LINUX_NAME=Unknown, LINUX_VER=, SYSTEM_NAME=NixOS
-- ***********************************************************
-- System(unknown): LINUX(6.1.84) Arch=X86_64 BitMode= BUILDID:
-- install prefix:/nix/store/axf0m8k4gry342cbz167s9174h46yk83-htcondor-23.4.0 cmake version: 3.28.3
-- ********* BEGINNING CONFIGURATION *********
-- Could NOT find Python2 (missing: Python2_EXECUTABLE Python2_INCLUDE_DIRS Python2_LIBRARIES Interpreter Development Development.Module Development.Embed)
    Reason given by package:
        Interpreter: Wrong major version for the interpreter "/nix/store/gd3shnza1i50zn8zs04fa729ribr88m9-python3-3.11.8/bin/python"

-- Found Python3: /nix/store/gd3shnza1i50zn8zs04fa729ribr88m9-python3-3.11.8/bin/python3.11 (found version "3.11.8") found components: Interpreter Development Development.Module Development.Embed
-- Python3 library found at /nix/store/gd3shnza1i50zn8zs04fa729ribr88m9-python3-3.11.8/lib/libpython3.11.so
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE
-- Found OpenMP_C: -fopenmp (found version "4.5")
-- Found OpenMP_CXX: -fopenmp (found version "4.5")
-- Found OpenMP: TRUE (found version "4.5")
-- Looking for include file sqlite3.h
-- Looking for include file sqlite3.h - found
-- Looking for res_init
-- Looking for res_init - found
-- Looking for TCP_KEEPIDLE
-- Looking for TCP_KEEPIDLE - found
-- Looking for TCP_KEEPALIVE
-- Looking for TCP_KEEPALIVE - not found
-- Looking for TCP_KEEPCNT
-- Looking for TCP_KEEPCNT - found
-- Looking for TCP_KEEPINTVL,
-- Looking for TCP_KEEPINTVL, - not found
-- Looking for include file linux/tcp.h
-- Looking for include file linux/tcp.h - found
-- Looking for TCP_USER_TIMEOUT,
-- Looking for TCP_USER_TIMEOUT, - not found
-- Looking for MS_PRIVATE
-- Looking for MS_PRIVATE - found
-- Looking for MS_SHARED
-- Looking for MS_SHARED - found
-- Looking for MS_SLAVE
-- Looking for MS_SLAVE - found
-- Looking for MS_REC
-- Looking for MS_REC - found
-- Looking for epoll_create1
-- Looking for epoll_create1 - found
-- Looking for fdatasync
-- Looking for fdatasync - found
-- Looking for clock_nanosleep
-- Looking for clock_nanosleep - found
-- Looking for clone
-- Looking for clone - found
-- Looking for euidaccess
-- Looking for euidaccess - found
-- Looking for fstat64
-- Looking for fstat64 - found
-- Looking for _fstati64
-- Looking for _fstati64 - not found
-- Looking for getdtablesize
-- Looking for getdtablesize - found
-- Looking for lstat
-- Looking for lstat - found
-- Looking for lstat64
-- Looking for lstat64 - found
-- Looking for _lstati64
-- Looking for _lstati64 - not found
-- Looking for include file sys/eventfd.h
-- Looking for include file sys/eventfd.h - found
-- Looking for innetgr
-- Looking for innetgr - found
-- Looking for stat64
-- Looking for stat64 - found
-- Looking for _stati64
-- Looking for _stati64 - not found
-- Looking for statfs
-- Looking for statfs - found
-- Looking for strcasestr
-- Looking for strcasestr - found
-- Looking for strsignal
-- Looking for strsignal - found
-- Looking for vasprintf
-- Looking for vasprintf - found
-- Looking for getifaddrs
-- Looking for getifaddrs - found
-- Looking for readdir64
-- Looking for readdir64 - found
-- Looking for backtrace
-- Looking for backtrace - found
-- Looking for unshare
-- Looking for unshare - found
-- Looking for include file inttypes.h
-- Looking for include file inttypes.h - found
-- Looking for include file net/if.h
-- Looking for include file net/if.h - found
-- Looking for include file os_types.h
-- Looking for include file os_types.h - not found
-- Looking for include file resolv.h
-- Looking for include file resolv.h - found
-- Looking for include file sys/param.h
-- Looking for include file sys/param.h - found
-- Looking for include file sys/types.h
-- Looking for include file sys/types.h - found
-- Looking for include file procfs.h
-- Looking for include file procfs.h - not found
-- Looking for include file sys/procfs.h
-- Looking for include file sys/procfs.h - found
-- Performing Test HAVE_INOTIFY
-- Performing Test HAVE_INOTIFY - Success
-- Performing Test HAVE_STRUCT_IFCONF
-- Performing Test HAVE_STRUCT_IFCONF - Success
-- Performing Test HAVE_STRUCT_IFREQ
-- Performing Test HAVE_STRUCT_IFREQ - Success
-- Performing Test HAVE_STRUCT_IFREQ_IFR_HWADDR
-- Performing Test HAVE_STRUCT_IFREQ_IFR_HWADDR - Success
-- Performing Test HAVE_STRUCT_SOCKADDR_IN_SIN_LEN
-- Performing Test HAVE_STRUCT_SOCKADDR_IN_SIN_LEN - Failed
-- Performing Test HAVE_STRUCT_STATFS_F_FSTYPENAME
-- Performing Test HAVE_STRUCT_STATFS_F_FSTYPENAME - Failed
-- Looking for sched_setaffinity
-- Looking for sched_setaffinity - found
-- Looking for stdint.h
-- Looking for stdint.h - found
-- Looking for stddef.h
-- Looking for stddef.h - found
-- Check size of id_t
-- Check size of id_t - done
-- Check size of __int64
-- Check size of __int64 - failed
-- Check size of int64_t
-- Check size of int64_t - done
-- Check size of long
-- Check size of long - done
-- Check size of long long
-- Check size of long long - done
-- Looking for SIOCETHTOOL
-- Looking for SIOCETHTOOL - found
-- Looking for SIOCGIFCONF
-- Looking for SIOCGIFCONF - found
-- Looking for include file linux/types.h
-- Looking for include file linux/types.h - found
-- Looking for include files linux/types.h, linux/ethtool.h
-- Looking for include files linux/types.h, linux/ethtool.h - found
-- Looking for include file linux/sockios.h
-- Looking for include file linux/sockios.h - found
-- Looking for include file X11/Xlib.h
-- Looking for include file X11/Xlib.h - not found
-- Looking for include file X11/extensions/scrnsaver.h
-- Looking for include file X11/extensions/scrnsaver.h - not found
-- Looking for include file systemd/sd-daemon.h
-- Looking for include file systemd/sd-daemon.h - not found
-- SYSTEM_NAME: NixOS
-- Boost components:
-- Found Boost: /nix/store/12lq9ln40bjh22mc5nls90qaw6w7ipcw-boost-1.81.0-dev/lib/cmake/Boost-1.81.0/BoostConfig.cmake (found suitable version "1.81.0", minimum required is "1.66")
-- external configured (BOOST_INCLUDE=/nix/store/12lq9ln40bjh22mc5nls90qaw6w7ipcw-boost-1.81.0-dev/include) version:(1.81.0) link directories ()
-- external configured (CURL_FOUND=/nix/store/2v59zbb6i773c1b0mwwdqhw3nghfm6d9-curl-8.6.0/lib/libcurl.so)
-- openssl external configured
-- external configured (PCRE2_FOUND=/nix/store/5sqdrc4jpr4vjiiqycyw8q4v3zchpdka-pcre2-10.43/lib/libpcre2-8.so)
-- Could not find libs(krb5_64;comerr64;gssapi64;xpprof64)
-- dlopen /nix/store/li8plf2qixrlrlny7qhw5ylgq01h3z7q-libkrb5-1.21.2/lib/libcom_err.so, /nix/store/li8plf2qixrlrlny7qhw5ylgq01h3z7q-libkrb5-1.21.2/lib/libkrb5support.so, /nix/store/li8plf2qixrlrlny7qhw5ylgq01h3z7q-libkrb5-1.21.2/lib/libk5crypto.so, /nix/store/li8plf2qixrlrlny7qhw5ylgq01h3z7q-libkrb5-1.21.2/lib/libkrb5.so
-- external configured (KRB5_FOUND=)
-- configured (CLASSADS_FOUND= classad)
-- external configured (LIBXML2_FOUND=/nix/store/ii7r1shwrbl9rcv6nn6mfvih5qcb742p-libxml2-2.12.6/lib/libxml2.so)
-- external configured (LIBVIRT_FOUND=/nix/store/f8d57vbfv75aywqf7d96qv0x1irwv3k7-libvirt-10.0.0/lib/libvirt.so)
-- external configured (MUNGE_FOUND=/nix/store/3r01dgxc373h4iir55rd7sh3xi34md13-munge-0.5.16/lib/libmunge.so)
-- external configured (VOMS_FOUND=/nix/store/45m2h6m0385120glq6w3isra0y6686jy-voms-unstable-2022-06-14/lib/libvomsapi.so)
-- safe_open done
-- /build/source/src/safefile/safe_open.c/build/source/src/safefile/safe_fopen.c/build/source/src/safefile/safe_is_path_trusted.c/build/source/src/safefile/safe_id_range_list.c
-- Version: 10.1.0
-- Build type: RelWithDebInfo
-- ********* External configuration complete (dropping config.h) *********
-- ----- Begin compiler options/flags check -----
-- Performing Test c_Wall
-- Performing Test c_Wall - Success
-- Performing Test c_W
-- Performing Test c_W - Success
-- Performing Test c_Wextra
-- Performing Test c_Wextra - Success
-- Performing Test c_Wfloat_equal
-- Performing Test c_Wfloat_equal - Success
-- Performing Test c_Wendif_labels
-- Performing Test c_Wendif_labels - Success
-- Performing Test c_Wpointer_arith
-- Performing Test c_Wpointer_arith - Success
-- Performing Test c_Wcast_qual
-- Performing Test c_Wcast_qual - Success
-- Performing Test c_Wcast_align
-- Performing Test c_Wcast_align - Success
-- Performing Test c_Wvolatile_register_var
-- Performing Test c_Wvolatile_register_var - Success
-- Performing Test c_Wunused_local_typedefs
-- Performing Test c_Wunused_local_typedefs - Success
-- Performing Test c_Wdeprecated_declarations
-- Performing Test c_Wdeprecated_declarations - Success
-- Performing Test c_Wnonnull_compare
-- Performing Test c_Wnonnull_compare - Success
-- Performing Test c_fstack_protector
-- Performing Test c_fstack_protector - Success
-- Performing Test c_rdynamic
-- Performing Test c_rdynamic - Success
-- Performing Test HAVE_CC_SHARED
-- Performing Test HAVE_CC_SHARED - Success
-- Looking for C++ include coroutine
-- Looking for C++ include coroutine - found
-- Looking for C++ include coroutine
-- Looking for C++ include coroutine - found
-- No additional flags needed for coroutines
-- ----- End compiler options/flags check -----
-- ----- Begin CMake Var DUMP -----
-- CMAKE_STRIP: /nix/store/ac1hb5dc2z4biwgy8mjrhlifffkkrvdq-gcc-wrapper-13.2.0/bin/strip
-- LN: /nix/store/ifzwv2xqwdnv1gz87rxkizi67py5p3vj-coreutils-9.4/bin/ln
-- SPHINXBUILD: SPHINXBUILD-NOTFOUND
-- ----- Begin CMake Var DUMP -----
-- ********* ENDING CONFIGURATION *********
-- NOTE: *birdwatcher* targets will not be built WINDOWS=
-- NOTE: *condor_kbdd* will not be built, HAVE_KBDD doesn't exist
-- NOTE: Skipping man-pages
-- Configuring done (10.6s)
-- Generating done (0.3s)
[33mCMake Warning:
  Manually-specified variables were not used by the project:

    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_POLICY_DEFAULT_CMP0025

[0m
-- Build files have been written to: /build/source/build
cmake: enabled parallel building
cmake: enabled parallel installing
@nix { "action": "setPhase", "phase": "buildPhase" }
Running phase: buildPhase
build flags: -j8 SHELL=/nix/store/a1s263pmsci9zykm5xcdf7x9rv26w6d5-bash-5.2p26/bin/bash
[  2%] [32mBuilding CXX object src/classad/CMakeFiles/classads_objects.dir/attrrefs.cpp.o[0m
[  2%] [32mBuilding C object src/blahp/build/CMakeFiles/libbfunctions.dir/Bfunctions.c.o[0m
[  2%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_api_and_utils_objects.dir/basename.cpp.o[0m
[  2%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_version_obj.dir/condor_version.cpp.o[0m
[  2%] [32mBuilding C object src/blahp/build/CMakeFiles/libblahp.dir/blah_utils.c.o[0m
[  2%] [34m[1mGenerating param_info_tables.h[0m
[  2%] [32mBuilding CXX object src/vendor/fmt-10.1.0/CMakeFiles/fmt.dir/src/format.cc.o[0m
[  2%] [32mBuilding C object src/condor_utils/CMakeFiles/condor_extra_objects.dir/__/safefile/safe_open.c.o[0m
[  2%] [32m[1mLinking CXX static library libcondor_version_obj.a[0m
[  2%] Built target condor_version_obj
[  2%] [32mBuilding CXX object src/classad/CMakeFiles/classads_objects.dir/classadCache.cpp.o[0m
[  2%] [32mBuilding CXX object src/blahp/build/CMakeFiles/libblahp.dir/classad_binary_op_unwind.C.o[0m
[  2%] [32mBuilding C object src/condor_utils/CMakeFiles/condor_extra_objects.dir/__/safefile/safe_fopen.c.o[0m
[  3%] [32mBuilding C object src/condor_utils/CMakeFiles/condor_extra_objects.dir/__/safefile/safe_is_path_trusted.c.o[0m
generating param_info for platform=[generic]
[  3%] [32m[1mLinking C static library liblibbfunctions.a[0m
[  3%] Built target libbfunctions
[  3%] [32mBuilding C object src/condor_chirp/CMakeFiles/chirp_client.dir/chirp_client.c.o[0m
[  3%] [32mBuilding C object src/condor_utils/CMakeFiles/condor_extra_objects.dir/__/safefile/safe_id_range_list.c.o[0m
[  3%] Built target utils_genparams
[  3%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_extra_objects.dir/__/ccb/ccb_client.cpp.o[0m
[  3%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_extra_objects.dir/__/ccb/ccb_listener.cpp.o[0m
[  3%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_api_and_utils_objects.dir/chomp.cpp.o[0m
[  3%] [32m[1mLinking C static library libchirp_client.a[0m
[  3%] Built target chirp_client
[  3%] [32mBuilding C object src/condor_chirp/CMakeFiles/chirp_client_shared.dir/chirp_client.c.o[0m
[  4%] [32m[1mLinking C shared library libchirp_client.so[0m
[  4%] Built target chirp_client_shared
[  4%] [32mBuilding CXX object src/condor_chirp/CMakeFiles/condor_chirp.dir/condor_chirp.cpp.o[0m
[  5%] [32mBuilding CXX object src/classad/CMakeFiles/classads_objects.dir/classad.cpp.o[0m
[  5%] [32mBuilding CXX object src/classad/CMakeFiles/classads_objects.dir/collectionBase.cpp.o[0m
[  5%] [32mBuilding CXX object src/blahp/build/CMakeFiles/libblahp.dir/classad_c_helper.C.o[0m
[  6%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_api_and_utils_objects.dir/classad_merge.cpp.o[0m
[  6%] [32mBuilding C object src/condor_chirp/CMakeFiles/condor_chirp.dir/__/safefile/safe_open.c.o[0m
[  6%] [32mBuilding C object src/condor_chirp/CMakeFiles/condor_chirp.dir/__/safefile/safe_fopen.c.o[0m
[  6%] [32mBuilding C object src/condor_chirp/CMakeFiles/condor_chirp.dir/__/safefile/safe_is_path_trusted.c.o[0m
[  6%] [32mBuilding C object src/condor_chirp/CMakeFiles/condor_chirp.dir/__/safefile/safe_id_range_list.c.o[0m
[  6%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_extra_objects.dir/__/ccb/ccb_server.cpp.o[0m
[  6%] [32m[1mLinking CXX executable condor_chirp[0m
[  6%] Built target condor_chirp
[  6%] [32mBuilding C object src/condor_filetransfer_plugins/CMakeFiles/data_plugin.dir/data_plugin.c.o[0m
[  6%] [32m[1mLinking CXX executable data_plugin[0m
[  6%] Built target data_plugin
[  6%] [32mBuilding CXX object src/condor_negotiator.V6/CMakeFiles/accountant_log_fixer.dir/accountant_log_fixer.cpp.o[0m
[  6%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_extra_objects.dir/__/condor_io/authentication.cpp.o[0m
[  6%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_api_and_utils_objects.dir/compat_classad.cpp.o[0m
[  6%] [32mBuilding C object src/blahp/build/CMakeFiles/libblahp.dir/cmdbuffer.c.o[0m
[  6%] [32mBuilding C object src/blahp/build/CMakeFiles/libblahp.dir/commands.c.o[0m
[  7%] [32mBuilding C object src/blahp/build/CMakeFiles/libblahp.dir/config.c.o[0m
[  7%] [32mBuilding C object src/blahp/build/CMakeFiles/libblahp.dir/console.c.o[0m
[  7%] [32mBuilding C object src/blahp/build/CMakeFiles/libblahp.dir/env_helper.c.o[0m
[  7%] [32m[1mLinking CXX executable accountant_log_fixer[0m
[  7%] [32mBuilding C object src/blahp/build/CMakeFiles/libblahp.dir/job_registry.c.o[0m
[  7%] Built target accountant_log_fixer
[  7%] [32mBuilding C object src/condor_procd/CMakeFiles/procdutils.dir/__/safefile/safe_open.c.o[0m
[  7%] [32mBuilding C object src/condor_procd/CMakeFiles/procdutils.dir/__/safefile/safe_fopen.c.o[0m
[  7%] [32mBuilding C object src/condor_procd/CMakeFiles/procdutils.dir/__/safefile/safe_is_path_trusted.c.o[0m
[  7%] [32mBuilding CXX object src/classad/CMakeFiles/classads_objects.dir/collection.cpp.o[0m
[  7%] [32mBuilding C object src/condor_procd/CMakeFiles/procdutils.dir/__/safefile/safe_id_range_list.c.o[0m
[  7%] [32mBuilding CXX object src/condor_procd/CMakeFiles/procdutils.dir/__/condor_utils/condor_pidenvid.cpp.o[0m
[  7%] [32mBuilding C object src/blahp/build/CMakeFiles/libblahp.dir/job_registry_updater.c.o[0m
[  7%] [32mBuilding C object src/blahp/build/CMakeFiles/libblahp.dir/job_status.c.o[0m
[  7%] [32mBuilding C object src/blahp/build/CMakeFiles/libblahp.dir/mapped_exec.c.o[0m
[  7%] [32mBuilding CXX object src/vendor/fmt-10.1.0/CMakeFiles/fmt.dir/src/os.cc.o[0m
[  7%] [32mBuilding C object src/blahp/build/CMakeFiles/libblahp.dir/md5.c.o[0m
[  7%] [32mBuilding C object src/blahp/build/CMakeFiles/libblahp.dir/proxy_hashcontainer.c.o[0m
[  7%] [32mBuilding C object src/blahp/build/CMakeFiles/libblahp.dir/resbuffer.c.o[0m
[  7%] [32mBuilding CXX object src/condor_procd/CMakeFiles/procdutils.dir/__/condor_utils/condor_blkng_full_disk_io.cpp.o[0m
[  8%] [32mBuilding C object src/blahp/build/CMakeFiles/libblahp.dir/server.c.o[0m
[  8%] [32mBuilding CXX object src/classad/CMakeFiles/classads_objects.dir/common.cpp.o[0m
[  9%] [32mBuilding CXX object src/condor_procd/CMakeFiles/procdutils.dir/__/condor_utils/selector.cpp.o[0m
[  9%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_extra_objects.dir/__/condor_io/buffers.cpp.o[0m
[  9%] [32m[1mLinking CXX static library libfmt.a[0m
[  9%] [32m[1mLinking CXX static library liblibblahp.a[0m
[  9%] Built target fmt
[ 10%] [32mBuilding CXX object src/condor_procd/CMakeFiles/gidd_alloc.dir/gidd_alloc.cpp.o[0m
[ 10%] Built target libblahp
[ 10%] [32mBuilding CXX object src/condor_starter.V6.1/CMakeFiles/condor_pid_ns_init.dir/condor_pid_ns_init.cpp.o[0m
[ 10%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_extra_objects.dir/__/condor_io/ca_utils.cpp.o[0m
[ 10%] [32mBuilding CXX object src/classad/CMakeFiles/classads_objects.dir/debug.cpp.o[0m
[ 11%] [32m[1mLinking CXX executable condor_pid_ns_init[0m
[ 11%] Built target condor_pid_ns_init
[ 11%] [32mBuilding C object src/condor_starter.V6.1/CMakeFiles/exit_37.dir/exit_37.c.o[0m
[ 11%] [32m[1mLinking C executable exit_37[0m
[ 11%] Built target exit_37
[ 12%] [32mBuilding CXX object src/condor_sysapi/CMakeFiles/condor_kflops.dir/kflops_main.cpp.o[0m
[ 12%] [32mBuilding CXX object src/classad/CMakeFiles/classads_objects.dir/exprList.cpp.o[0m
[ 12%] [32mBuilding CXX object src/classad/CMakeFiles/classads_objects.dir/exprTree.cpp.o[0m
[ 12%] [32m[1mLinking CXX executable gidd_alloc[0m
[ 12%] Built target gidd_alloc
[ 12%] [32mBuilding CXX object src/condor_sysapi/CMakeFiles/condor_mips.dir/mips_main.cpp.o[0m
[ 12%] [32mBuilding CXX object src/condor_procd/CMakeFiles/procdutils.dir/__/condor_procapi/procapi.cpp.o[0m
[ 12%] [32mBuilding CXX object src/condor_sysapi/CMakeFiles/condor_kflops.dir/clinpack.cpp.o[0m
[ 12%] [32mBuilding CXX object src/condor_sysapi/CMakeFiles/condor_mips.dir/dhry21a.cpp.o[0m
[ 12%] [32mBuilding CXX object src/condor_sysapi/CMakeFiles/condor_mips.dir/__/condor_utils/utc_time.cpp.o[0m
[ 12%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_extra_objects.dir/__/condor_io/cedar_no_ckpt.cpp.o[0m
[ 12%] [32mBuilding CXX object src/condor_sysapi/CMakeFiles/condor_kflops.dir/__/condor_utils/utc_time.cpp.o[0m
[ 12%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_api_and_utils_objects.dir/compat_classad_util.cpp.o[0m
[ 12%] [32m[1mLinking CXX executable condor_mips[0m
[ 12%] [32mBuilding CXX object src/classad/CMakeFiles/classads_objects.dir/fnCall.cpp.o[0m
[ 12%] Built target condor_mips
[ 12%] [32mBuilding CXX object src/condor_tools/CMakeFiles/condor_urlfetch.dir/condor_urlfetch.cpp.o[0m
[ 12%] [32m[1mLinking CXX executable condor_kflops[0m
[ 12%] [32mBuilding CXX object src/classad/CMakeFiles/classads_objects.dir/indexfile.cpp.o[0m
[ 12%] Built target condor_kflops
[ 12%] [32mBuilding CXX object src/condor_tools/CMakeFiles/libgetpwnam.dir/getpwnam.cpp.o[0m
[ 12%] [32m[1mLinking CXX shared library libgetpwnam.so[0m
[ 12%] Built target libgetpwnam
[ 12%] [32mBuilding C object src/condor_utils/CMakeFiles/condor_safe_objects.dir/__/safefile/safe_open.c.o[0m
[ 12%] [32mBuilding CXX object src/condor_procd/CMakeFiles/procdutils.dir/__/condor_procapi/processid.cpp.o[0m
[ 13%] [32mBuilding C object src/condor_utils/CMakeFiles/condor_safe_objects.dir/__/safefile/safe_fopen.c.o[0m
[ 13%] [32mBuilding C object src/condor_utils/CMakeFiles/condor_safe_objects.dir/__/safefile/safe_is_path_trusted.c.o[0m
[ 13%] [32m[1mLinking CXX executable condor_urlfetch[0m
[ 13%] [32mBuilding C object src/condor_utils/CMakeFiles/condor_safe_objects.dir/__/safefile/safe_id_range_list.c.o[0m
[ 13%] [32mBuilding CXX object src/condor_procd/CMakeFiles/procdutils.dir/__/condor_procapi/procapi_killfamily.cpp.o[0m
[ 13%] Built target condor_urlfetch
[ 13%] Built target condor_safe_objects
[ 13%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_api_objects.dir/libcondorapi_stubs.cpp.o[0m
[ 14%] [32mBuilding CXX object src/classad/CMakeFiles/classads_objects.dir/jsonSink.cpp.o[0m
[01m[K/build/source/src/classad/fnCall.cpp:[m[K In function '[01m[Kbool classad::[01;32m[Kregexp_helper[m[K(const char*, const char*, const char*, bool, std::string, Value&)[m[K':
[01m[K/build/source/src/classad/fnCall.cpp:3180:51:[m[K [01;31m[Kerror: [m[Kinvalid conversion from '[01m[Kconst PCRE2_UCHAR8**[m[K' {aka '[01m[Kconst unsigned char**[m[K'} to '[01m[KPCRE2_UCHAR8**[m[K' {aka '[01m[Kunsigned char**[m[K'} [[01;31m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-fpermissive-fpermissive]8;;[m[K]
 3180 |                         pcre2_substring_list_free([01;31m[K(PCRE2_SPTR *) groups_pcre2[m[K);
      |                                                   [01;31m[K^~~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
      |                                                   [01;31m[K|[m[K
      |                                                   [01;31m[Kconst PCRE2_UCHAR8** {aka const unsigned char**}[m[K
In file included from [01m[K/build/source/src/classad/fnCall.cpp:41[m[K:
[01m[K/nix/store/jrqfmy2g5cvvhn5bdqm8bz59mq4f4z9h-pcre2-10.43-dev/include/pcre2.h:949:1:[m[K [01;36m[Knote: [m[K  initializing argument 1 of '[01m[Kvoid[01;32m[K pcre2_substring_list_free_8[m[K(PCRE2_UCHAR8**)[m[K'
  949 | [01;36m[KP[m[KCRE2_TYPES_STRUCTURES_AND_FUNCTIONS
      | [01;36m[K^[m[K
[ 14%] [32mBuilding CXX object src/condor_procd/CMakeFiles/procdutils.dir/__/condor_starter.V6.1/cgroup.linux.cpp.o[0m
make[2]: *** [src/classad/CMakeFiles/classads_objects.dir/build.make:202: src/classad/CMakeFiles/classads_objects.dir/fnCall.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
[ 14%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_api_objects.dir/__/condor_sysapi/kernel_version.cpp.o[0m
[ 14%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_api_objects.dir/__/condor_sysapi/reconfig.cpp.o[0m
[ 15%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_extra_objects.dir/__/condor_io/condor_auth_anonymous.cpp.o[0m
[ 15%] [32m[1mLinking CXX static library libprocdutils.a[0m
[ 15%] Built target procdutils
[ 15%] [32mBuilding CXX object src/gpu/CMakeFiles/condor_gpu_utilization.dir/condor_gpu_utilization.cpp.o[0m
[ 15%] [32mBuilding CXX object src/gpu/CMakeFiles/condor_gpu_utilization.dir/cuda_device_enumeration.cpp.o[0m
[ 15%] [32mBuilding CXX object src/gpu/CMakeFiles/condor_gpu_utilization.dir/print_error.cpp.o[0m
[ 15%] [32mBuilding CXX object src/gpu/CMakeFiles/condor_gpu_discovery.dir/condor_gpu_discovery.cpp.o[0m
[ 15%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_api_and_utils_objects.dir/condor_arglist.cpp.o[0m
[ 15%] [32mBuilding CXX object src/gpu/CMakeFiles/condor_gpu_discovery.dir/cuda_device_enumeration.cpp.o[0m
[ 15%] [32mBuilding CXX object src/gpu/CMakeFiles/condor_gpu_discovery.dir/opencl_device_enumeration.cpp.o[0m
[ 15%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_extra_objects.dir/__/condor_io/condor_auth_claim.cpp.o[0m
make[1]: *** [CMakeFiles/Makefile2:1652: src/classad/CMakeFiles/classads_objects.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 15%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_extra_objects.dir/__/condor_io/condor_auth.cpp.o[0m
[ 15%] Built target condor_api_objects
[ 15%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_extra_objects.dir/__/condor_io/condor_auth_fs.cpp.o[0m
[ 15%] [32m[1mLinking CXX executable condor_gpu_utilization[0m
[ 15%] Built target condor_gpu_utilization
[ 15%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_extra_objects.dir/__/condor_io/condor_auth_kerberos.cpp.o[0m
[ 16%] [32mBuilding CXX object src/gpu/CMakeFiles/condor_gpu_discovery.dir/simulated_device_enumeration.cpp.o[0m
[ 16%] [32mBuilding CXX object src/gpu/CMakeFiles/condor_gpu_discovery.dir/print_error.cpp.o[0m
[ 16%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_extra_objects.dir/__/condor_io/condor_auth_munge.cpp.o[0m
[ 16%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_extra_objects.dir/__/condor_io/condor_auth_passwd.cpp.o[0m
[ 16%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_extra_objects.dir/__/condor_io/condor_auth_ssl.cpp.o[0m
[ 16%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_extra_objects.dir/__/condor_io/condor_auth_sspi.cpp.o[0m
[ 17%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_extra_objects.dir/__/condor_io/condor_crypt_3des.cpp.o[0m
[ 17%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_extra_objects.dir/__/condor_io/condor_crypt_blowfish.cpp.o[0m
[ 17%] [32m[1mLinking CXX executable condor_gpu_discovery[0m
[ 17%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_api_and_utils_objects.dir/condor_event.cpp.o[0m
[ 17%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_api_and_utils_objects.dir/condor_snutils.cpp.o[0m
[ 17%] Built target condor_gpu_discovery
[ 17%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_api_and_utils_objects.dir/condor_ver_info.cpp.o[0m
[ 17%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_extra_objects.dir/__/condor_io/condor_crypt_aesgcm.cpp.o[0m
[ 17%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_extra_objects.dir/__/condor_io/condor_crypt.cpp.o[0m
[ 17%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_api_and_utils_objects.dir/condor_version.cpp.o[0m
[ 17%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_api_and_utils_objects.dir/directory_util.cpp.o[0m
[ 17%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_extra_objects.dir/__/condor_io/condor_ipverify.cpp.o[0m
[ 18%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_api_and_utils_objects.dir/env.cpp.o[0m
[ 18%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_extra_objects.dir/__/condor_io/condor_rw.cpp.o[0m
[ 18%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_extra_objects.dir/__/condor_io/condor_secman.cpp.o[0m
[ 18%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_api_and_utils_objects.dir/except.cpp.o[0m
[ 18%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_extra_objects.dir/__/condor_io/CryptKey.cpp.o[0m
[ 18%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_api_and_utils_objects.dir/file_lock.cpp.o[0m
[ 18%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_api_and_utils_objects.dir/filename_tools.cpp.o[0m
[ 18%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_extra_objects.dir/__/condor_io/errno_num.cpp.o[0m
[ 18%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_api_and_utils_objects.dir/get_random_num.cpp.o[0m
[ 18%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_extra_objects.dir/__/condor_io/open_flags.cpp.o[0m
[ 18%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_api_and_utils_objects.dir/HashTable.cpp.o[0m
[ 19%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_extra_objects.dir/__/condor_io/reli_sock.cpp.o[0m
[ 19%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_api_and_utils_objects.dir/iso_dates.cpp.o[0m
[ 19%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_api_and_utils_objects.dir/MyString.cpp.o[0m
[ 19%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_api_and_utils_objects.dir/read_user_log.cpp.o[0m
[ 19%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_extra_objects.dir/__/condor_io/SafeMsg.cpp.o[0m
[ 19%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_api_and_utils_objects.dir/read_user_log_state.cpp.o[0m
[ 20%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_api_and_utils_objects.dir/setenv.cpp.o[0m
[ 20%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_api_and_utils_objects.dir/stat_wrapper.cpp.o[0m
[ 20%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_api_and_utils_objects.dir/stl_string_utils.cpp.o[0m
[ 20%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_extra_objects.dir/__/condor_io/safe_sock.cpp.o[0m
[ 20%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_extra_objects.dir/__/condor_io/shared_port_client.cpp.o[0m
[ 20%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_extra_objects.dir/__/condor_io/shared_port_endpoint.cpp.o[0m
[ 20%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_api_and_utils_objects.dir/strcasestr.cpp.o[0m
[ 20%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_api_and_utils_objects.dir/string_list.cpp.o[0m
[ 20%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_api_and_utils_objects.dir/strupr.cpp.o[0m
[ 20%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_api_and_utils_objects.dir/subsystem_info.cpp.o[0m
[ 20%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_api_and_utils_objects.dir/ToE.cpp.o[0m
[ 20%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_api_and_utils_objects.dir/user_log_header.cpp.o[0m
[ 20%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_extra_objects.dir/__/condor_io/shared_port_server.cpp.o[0m
[ 21%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_api_and_utils_objects.dir/utc_time.cpp.o[0m
[ 21%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_api_and_utils_objects.dir/dprintf_syslog.cpp.o[0m
[ 21%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_api_and_utils_objects.dir/largestOpenFD.cpp.o[0m
[ 21%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_extra_objects.dir/__/condor_io/sockCache.cpp.o[0m
[ 21%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_api_and_utils_objects.dir/lock_file.unix.cpp.o[0m
[ 21%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_extra_objects.dir/__/condor_io/sock.cpp.o[0m
[ 21%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_extra_objects.dir/__/condor_io/stream.cpp.o[0m
[ 22%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_extra_objects.dir/__/condor_daemon_client/daemon.cpp.o[0m
[ 22%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_extra_objects.dir/__/condor_daemon_client/dc_annexd.cpp.o[0m
[ 22%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_extra_objects.dir/__/condor_daemon_client/dc_message.cpp.o[0m
[ 22%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_extra_objects.dir/__/condor_daemon_client/dc_shadow.cpp.o[0m
[ 22%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_extra_objects.dir/__/condor_daemon_client/dc_transfer_queue.cpp.o[0m
[ 22%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_extra_objects.dir/__/condor_daemon_client/daemon_list.cpp.o[0m
[ 22%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_extra_objects.dir/__/condor_daemon_client/daemon_types.cpp.o[0m
[ 22%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_extra_objects.dir/__/condor_daemon_client/dc_collector.cpp.o[0m
[ 22%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_extra_objects.dir/__/condor_daemon_client/dc_master.cpp.o[0m
[ 22%] Built target condor_api_and_utils_objects
[ 23%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_extra_objects.dir/__/condor_daemon_client/dc_schedd.cpp.o[0m
[ 23%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_extra_objects.dir/__/condor_daemon_client/dc_startd.cpp.o[0m
[ 23%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_extra_objects.dir/__/condor_daemon_client/dc_starter.cpp.o[0m
[ 23%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_extra_objects.dir/__/condor_daemon_core.V6/condor_lock_base.cpp.o[0m
[ 23%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_extra_objects.dir/__/condor_daemon_core.V6/condor_lock.cpp.o[0m
[ 23%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_extra_objects.dir/__/condor_daemon_core.V6/condor_lock_file.cpp.o[0m
[01m[K/build/source/src/condor_daemon_client/dc_schedd.cpp:[m[K In member function '[01m[Kclassad::ClassAd* DCSchedd::[01;32m[KenableUsers[m[K(const char**, int, bool, CondorError*)[m[K':
[01m[K/build/source/src/condor_daemon_client/dc_schedd.cpp:2333:14:[m[K [01;35m[Kwarning: [m[Kunused parameter '[01m[Kcreate_if[m[K' [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wunused-parameter-Wunused-parameter]8;;[m[K]
 2333 |         [01;35m[Kbool create_if[m[K,           // true if we want to create users that don't already exist
      |         [01;35m[K~~~~~^~~~~~~~~[m[K
[01m[K/build/source/src/condor_daemon_client/dc_schedd.cpp:[m[K In member function '[01m[Kclassad::ClassAd* DCSchedd::[01;32m[KupdateUserAds[m[K(ClassAdList&, CondorError*)[m[K':
[01m[K/build/source/src/condor_daemon_client/dc_schedd.cpp:2396:23:[m[K [01;35m[Kwarning: [m[Kunused parameter '[01m[Kuser_ads[m[K' [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wunused-parameter-Wunused-parameter]8;;[m[K]
 2396 |         [01;35m[KClassAdList & user_ads[m[K,  // ads must have ATTR_USER attribute at a minimum
      |         [01;35m[K~~~~~~~~~~~~~~^~~~~~~~[m[K
[01m[K/build/source/src/condor_daemon_client/dc_schedd.cpp:2397:22:[m[K [01;35m[Kwarning: [m[Kunused parameter '[01m[Kerrstack[m[K' [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wunused-parameter-Wunused-parameter]8;;[m[K]
 2397 |         [01;35m[KCondorError *errstack[m[K)
      |         [01;35m[K~~~~~~~~~~~~~^~~~~~~~[m[K
[ 23%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_extra_objects.dir/__/condor_daemon_core.V6/condor_lock_implementation.cpp.o[0m
[ 23%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_extra_objects.dir/__/condor_daemon_core.V6/daemon_command.cpp.o[0m
[ 23%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_extra_objects.dir/__/condor_daemon_core.V6/daemon_core.cpp.o[0m
[ 24%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_extra_objects.dir/__/condor_daemon_core.V6/daemon_core_main.cpp.o[0m
[ 24%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_extra_objects.dir/__/condor_daemon_core.V6/daemon_keep_alive.cpp.o[0m
[ 24%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_extra_objects.dir/__/condor_daemon_core.V6/datathread.cpp.o[0m
[ 24%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_extra_objects.dir/__/condor_daemon_core.V6/HookClient.cpp.o[0m
[ 24%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_extra_objects.dir/__/condor_daemon_core.V6/HookClientMgr.cpp.o[0m
[ 24%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_extra_objects.dir/__/condor_daemon_core.V6/self_draining_queue.cpp.o[0m
[ 24%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_extra_objects.dir/__/condor_daemon_core.V6/self_monitor.cpp.o[0m
[ 24%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_extra_objects.dir/__/condor_daemon_core.V6/timer_manager.cpp.o[0m
[ 24%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_extra_objects.dir/__/condor_procapi/procapi.cpp.o[0m
[ 25%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_extra_objects.dir/__/condor_procapi/processid.cpp.o[0m
[ 25%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_extra_objects.dir/__/condor_procapi/procapi_killfamily.cpp.o[0m
[ 25%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_extra_objects.dir/__/condor_procd/proc_family_client.cpp.o[0m
[ 25%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_extra_objects.dir/__/condor_procd/proc_family_io.cpp.o[0m
[ 25%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_extra_objects.dir/__/condor_procd/named_pipe_reader.unix.cpp.o[0m
[ 25%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_extra_objects.dir/__/condor_procd/named_pipe_writer.unix.cpp.o[0m
[ 25%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_extra_objects.dir/__/condor_procd/named_pipe_util.unix.cpp.o[0m
[ 25%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_extra_objects.dir/__/condor_procd/named_pipe_watchdog.unix.cpp.o[0m
[ 25%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_extra_objects.dir/__/condor_procd/named_pipe_watchdog_server.unix.cpp.o[0m
[ 25%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_extra_objects.dir/__/condor_procd/local_server.UNIX.cpp.o[0m
[ 26%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_extra_objects.dir/__/condor_procd/local_client.UNIX.cpp.o[0m
[ 26%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_extra_objects.dir/__/condor_schedd.V6/qmgmt_send_stubs.cpp.o[0m
[ 26%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_extra_objects.dir/__/condor_schedd.V6/qmgr_lib_support.cpp.o[0m
[ 26%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_extra_objects.dir/__/condor_schedd.V6/qmgr_job_updater.cpp.o[0m
[ 26%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_extra_objects.dir/__/condor_schedd.V6/qmgmt_common.cpp.o[0m
[ 26%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_extra_objects.dir/__/condor_sysapi/arch.cpp.o[0m
[ 26%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_extra_objects.dir/__/condor_sysapi/free_fs_blocks.cpp.o[0m
[ 26%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_extra_objects.dir/__/condor_sysapi/idle_time.cpp.o[0m
[ 26%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_extra_objects.dir/__/condor_sysapi/kernel_version.cpp.o[0m
[ 27%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_extra_objects.dir/__/condor_sysapi/last_x_event.cpp.o[0m
[ 27%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_extra_objects.dir/__/condor_sysapi/load_avg.cpp.o[0m
[ 27%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_extra_objects.dir/__/condor_sysapi/ncpus.cpp.o[0m
[ 27%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_extra_objects.dir/__/condor_sysapi/net_dev_info.cpp.o[0m
[ 27%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_extra_objects.dir/__/condor_sysapi/partition_id.cpp.o[0m
[ 27%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_extra_objects.dir/__/condor_sysapi/phys_mem.cpp.o[0m
[ 27%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_extra_objects.dir/__/condor_sysapi/processor_flags.cpp.o[0m
[ 27%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_extra_objects.dir/__/condor_sysapi/reconfig.cpp.o[0m
[ 27%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_extra_objects.dir/__/condor_sysapi/resource_limits.cpp.o[0m
[ 28%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_extra_objects.dir/__/condor_sysapi/virt_mem.cpp.o[0m
[ 28%] [32mBuilding CXX object src/condor_utils/CMakeFiles/condor_extra_objects.dir/__/condor_sysapi/process_capabilities.cpp.o[0m
[ 28%] Built target condor_extra_objects
make: *** [Makefile:156: all] Error 2
</pre>

### Additional context

Add any other context about the problem here.

### Notify maintainers

@lub-dub

### Metadata

Built on `nixos-unstable` commit 1042fd8b148a9105f3c0aca3a6177fd1d9360ba5.

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.84, NixOS, 23.11 (Tapir), 23.11.20240410.b2cf36f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/store/66iqv889530b6dnymabx41g9bhq0sijv-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/309035
