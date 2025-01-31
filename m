From: "0x2f2f" <0x2f2f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: dsview
Date: Fri, 31 Jan 2025 13:53:39 +0000
Message-ID: <378275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378275
X-GitHub-Login: 0x2f2f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

Building `dsview` results in the following error:
```
> /build/source/libsigrok4DSL/strutil.c: In function 'sr_parse_sizestring':
> /build/source/libsigrok4DSL/strutil.c:343:19: error: implicit declaration of function 'strcasecmp'; did you mean 'g_strcasecmp'? []
>   343 |         if (*s && strcasecmp(s, "Hz"))
>       |                   ^~~~~~~~~~
>       |                   g_strcasecmp
> make[2]: *** [CMakeFiles/DSView.dir/build.make:3465: CMakeFiles/DSView.dir/libsigrok4DSL/strutil.c.o] Error 1
> make[2]: *** Waiting for unfinished jobs....
> make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/DSView.dir/all] Error 2
> make: *** [Makefile:156: all] Error 2
```
### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/287116478

### Relevant log output

  Nix log
```
Running phase: qtPreHook
@nix { "action": "setPhase", "phase": "qtPreHook" }
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/84anijbgrfj9vpw94vhbqvd1hb0cjb2z-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/d61bl23axj7nrzp4a3fl83cxm83j37br-install.patch
patching file CMakeLists.txt
Hunk #1 succeeded at 666 with fuzz 1 (offset 4 lines).
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
fixing cmake files...
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/h0r09cbxwvkzvpnvpwkxh1l1qvas5w5f-dsview-1.3.2/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/h0r09cbxwvkzvpnvpwkxh1l1qvas5w5f-dsview-1.3.2/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/h0r09cbxwvkzvpnvpwkxh1l1qvas5w5f-dsview-1.3.2/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/h0r09cbxwvkzvpnvpwkxh1l1qvas5w5f-dsview-1.3.2/share/doc/DSView -DCMAKE_INSTALL_INFODIR=/nix/store/h0r09cbxwvkzvpnvpwkxh1l1qvas5w5f-dsview-1.3.2/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/h0r09cbxwvkzvpnvpwkxh1l1qvas5w5f-dsview-1.3.2/share/man -DCMAKE_INSTALL_OLDINCLUDEDIR=/nix/store/h0r09cbxwvkzvpnvpwkxh1l1qvas5w5f-dsview-1.3.2/include -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/h0r09cbxwvkzvpnvpwkxh1l1qvas5w5f-dsview-1.3.2/include -DCMAKE_INSTALL_SBINDIR=/nix/store/h0r09cbxwvkzvpnvpwkxh1l1qvas5w5f-dsview-1.3.2/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/h0r09cbxwvkzvpnvpwkxh1l1qvas5w5f-dsview-1.3.2/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/h0r09cbxwvkzvpnvpwkxh1l1qvas5w5f-dsview-1.3.2/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/591apldfgm1gr238rbfc8ib0y1z8ng2y-gcc-wrapper-14-20241116/bin/strip -DCMAKE_RANLIB=/nix/store/591apldfgm1gr238rbfc8ib0y1z8ng2y-gcc-wrapper-14-20241116/bin/ranlib -DCMAKE_AR=/nix/store/591apldfgm1gr238rbfc8ib0y1z8ng2y-gcc-wrapper-14-20241116/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/h0r09cbxwvkzvpnvpwkxh1l1qvas5w5f-dsview-1.3.2
CMake Deprecation Warning at CMakeLists.txt:22 (cmake_minimum_required):
  Compatibility with CMake < 3.10 will be removed from a future version of
  CMake.

  Update the VERSION argument <min> value.  Or, use the <min>...<max> syntax
  to tell CMake that the project requires at least <min> but has been updated
  to work with policies introduced by <max> or earlier.


-- The C compiler identification is GNU 14.2.1
-- The CXX compiler identification is GNU 14.2.1
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/591apldfgm1gr238rbfc8ib0y1z8ng2y-gcc-wrapper-14-20241116/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/591apldfgm1gr238rbfc8ib0y1z8ng2y-gcc-wrapper-14-20241116/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Found PkgConfig: /nix/store/q5h7fl6q9rza6q300nnpmf5fgg6c73a6-pkg-config-wrapper-0.29.2/bin/pkg-config (found version "0.29.2")
-- Checking for one of the modules 'glib-2.0'
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
----- glib-2.0:
-- 	 includes:/nix/store/jbhdy65rbla5zrkh5rmrsqnrbb5rczzr-glib-2.82.4-dev/include/glib-2.0/nix/store/qap69prdblhm5k4zkrqjk42zifyig2pb-glib-2.82.4/lib/glib-2.0/include
-- 	 libraries:/nix/store/qap69prdblhm5k4zkrqjk42zifyig2pb-glib-2.82.4/lib/libglib-2.0.*
----- python3:
-- 	 includes:/nix/store/qrc496n6fsqp4p5m5h8wmw5d5jwyw5mr-python3-3.12.8/include/python3.12
-- 	 libraries:/nix/store/qrc496n6fsqp4p5m5h8wmw5d5jwyw5mr-python3-3.12.8/lib/libpython3.12.so
----- FFTW:
-- 	 includes:/nix/store/z29pa924kwmvl1j358fmfkkbmj7nks0r-fftw-double-3.3.10-dev/include
-- 	 libraries:/nix/store/2x1jhvnwinqnihll40qvflwn4r8y6qxi-fftw-double-3.3.10/lib/libfftw3.so
----- libusb-1.0:
-- 	 includes:/nix/store/kfy19s288x0w5fbrr73iifd5qk1lq5c7-libusb-1.0.27-dev/include/libusb-1.0
-- 	 libraries:/nix/store/jh4pb94jkb0jvagjvw2v18fi681xq6aw-libusb-1.0.27/lib/libusb-1.0.so
----- zlib:
-- 	 includes:/nix/store/qr0p57jasfpkcacypjsyi62f69vyad3q-zlib-1.3.1-dev/include
-- 	 libraries:/nix/store/zv9shv0566mrq0lvrws448rs52gc56k1-zlib-1.3.1/lib/libz.so
----- Qt5:
-- 	 includes:/nix/store/rriq96lra5fa2fm91q9c2zdswfk05pqi-qtbase-5.15.16-dev/include//nix/store/rriq96lra5fa2fm91q9c2zdswfk05pqi-qtbase-5.15.16-dev/include/QtCore/nix/store/rriq96lra5fa2fm91q9c2zdswfk05pqi-qtbase-5.15.16-dev/.//mkspecs/linux-g++
CMake Warning (dev) at CMakeLists.txt:218 (find_package):
  Policy CMP0167 is not set: The FindBoost module is removed.  Run "cmake
  --help-policy CMP0167" for policy details.  Use the cmake_policy command to
  set the policy and suppress this warning.

This warning is for project developers.  Use -Wno-dev to suppress it.

----- boost:
-- 	 includes:/nix/store/jkwsbly2wga09y64hnx5sckql6vwqhsj-boost-1.87.0-dev/include
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE
-- Output dir: /build/source/build.dir
-- Configuring done (0.9s)
-- Generating done (0.0s)
CMake Warning:
  Manually-specified variables were not used by the project:

    BUILD_TESTING
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY


-- Build files have been written to: /build/source/build
cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j32 SHELL=/nix/store/4fvc5fm8bszmkydng1ivrvr5cbvr1g60-bash-5.2p37/bin/bash
[  2%] Generating DSView/pv/data/moc_decoderstack.cpp
[  2%] Generating DSView/pv/data/decode/moc_decoderstatus.cpp
[  2%] Generating DSView/pv/dialogs/moc_about.cpp
[  3%] Generating DSView/moc_mystyle.cpp
[  3%] Generating qrc_language.cpp
[  4%] Generating DSView/pv/data/decode/moc_annotationrestable.cpp
[  4%] Generating DSView/pv/config/moc_appconfig.cpp
[  4%] Generating DSView/pv/dialogs/moc_applicationpardlg.cpp
[  4%] Generating DSView/pv/data/moc_mathstack.cpp
[  4%] Generating DSView/pv/data/moc_spectrumstack.cpp
[  5%] Generating DSView/pv/dialogs/moc_dsdialog.cpp
[  5%] Generating DSView/pv/dialogs/moc_calibration.cpp
[  5%] Generating DSView/pv/dialogs/moc_deviceoptions.cpp
[  5%] Generating DSView/pv/dialogs/moc_decoderoptionsdlg.cpp
[  5%] Generating DSView/pv/dialogs/moc_dsmessagebox.cpp
[  6%] Generating DSView/pv/dialogs/moc_dsomeasure.cpp
[  7%] Generating DSView/pv/dialogs/moc_mathoptions.cpp
[  7%] Generating DSView/pv/dialogs/moc_lissajousoptions.cpp
[  8%] Generating DSView/pv/dialogs/moc_protocolexp.cpp
[  8%] Generating DSView/pv/dialogs/moc_fftoptions.cpp
[  8%] Generating DSView/pv/dialogs/moc_protocollist.cpp
/build/source/DSView/pv/data/decode/decoderstatus.h:0: Note: No relevant classes found. No output generated.
[  8%] Generating DSView/pv/dialogs/moc_interval.cpp
[  8%] Generating DSView/pv/dialogs/moc_search.cpp
[  8%] Generating DSView/pv/dialogs/moc_regionoptions.cpp
/build/source/DSView/pv/data/decode/annotationrestable.h:0: Note: No relevant classes found. No output generated.
/build/source/DSView/pv/config/appconfig.h:0: Note: No relevant classes found. No output generated.
/build/source/DSView/pv/dialogs/applicationpardlg.h:0: Note: No relevant classes found. No output generated.
[  8%] Generating DSView/pv/dialogs/moc_shadow.cpp
[  9%] Generating DSView/pv/dock/moc_dsotriggerdock.cpp
[ 10%] Generating DSView/pv/dialogs/moc_storeprogress.cpp
[ 10%] Generating DSView/pv/dialogs/moc_waitingdialog.cpp
[ 10%] Generating DSView/pv/dock/moc_keywordlineedit.cpp
[ 10%] Generating DSView/pv/dock/moc_measuredock.cpp
[ 11%] Generating DSView/pv/dock/moc_protocoldock.cpp
[ 11%] Generating DSView/pv/moc_ZipMaker.cpp
[ 11%] Generating DSView/pv/dock/moc_protocolitemlayer.cpp
[ 13%] Generating DSView/pv/dock/moc_searchdock.cpp
[ 13%] Generating DSView/pv/dock/moc_searchcombobox.cpp
[ 13%] Generating DSView/pv/dock/moc_triggerdock.cpp
[ 13%] Generating DSView/pv/moc_appcontrol.cpp
[ 13%] Generating DSView/pv/moc_deviceagent.cpp
[ 13%] Generating DSView/pv/moc_dstimer.cpp
[ 14%] Generating DSView/pv/moc_eventobject.cpp
[ 15%] Generating DSView/pv/moc_dsvdef.cpp
[ 15%] Generating DSView/pv/moc_mainframe.cpp
[ 16%] Generating DSView/pv/moc_mainwindow.cpp
[ 16%] Generating DSView/pv/moc_log.cpp
/build/source/DSView/pv/appcontrol.h:0: Note: No relevant classes found. No output generated.
/build/source/DSView/pv/ZipMaker.h:0: Note: No relevant classes found. No output generated.
[ 16%] Generating DSView/pv/moc_sigsession.cpp
/build/source/DSView/pv/dsvdef.h:0: Note: No relevant classes found. No output generated.
[ 16%] Generating DSView/pv/moc_storesession.cpp
/build/source/DSView/pv/log.h:41: Note: No relevant classes found. No output generated.
[ 17%] Generating DSView/pv/prop/moc_bool.cpp
[ 17%] Generating DSView/pv/prop/moc_double.cpp
[ 18%] Generating DSView/pv/prop/moc_enum.cpp
[ 18%] Generating DSView/pv/prop/moc_int.cpp
[ 18%] Generating DSView/pv/prop/moc_string.cpp
[ 18%] Generating DSView/pv/prop/moc_property.cpp
[ 18%] Generating DSView/pv/toolbars/moc_filebar.cpp
[ 18%] Generating DSView/pv/toolbars/moc_samplingbar.cpp
[ 18%] Generating DSView/pv/toolbars/moc_logobar.cpp
[ 18%] Generating DSView/pv/toolbars/moc_trigbar.cpp
[ 18%] Generating DSView/pv/toolbars/moc_titlebar.cpp
[ 18%] Generating DSView/pv/ui/moc_dscombobox.cpp
/build/source/DSView/pv/ui/dscombobox.h:0: Note: No relevant classes found. No output generated.
[ 19%] Generating DSView/pv/ui/moc_xtoolbutton.cpp
[ 19%] Generating DSView/pv/ui/moc_fn.cpp
[ 19%] Generating DSView/pv/ui/moc_msgbox.cpp
/build/source/DSView/pv/deviceagent.h:238: Note: No relevant classes found. No output generated.
[ 19%] Generating DSView/pv/utility/moc_encoding.cpp
[ 19%] Generating DSView/pv/utility/moc_array.cpp
[ 20%] Generating DSView/pv/view/moc_analogsignal.cpp
[ 20%] Generating DSView/pv/utility/moc_path.cpp
/build/source/DSView/pv/ui/fn.h:54: Note: No relevant classes found. No output generated.
/build/source/DSView/pv/ui/msgbox.h:0: Note: No relevant classes found. No output generated.
[ 20%] Generating DSView/pv/view/moc_decodetrace.cpp
[ 21%] Generating DSView/pv/view/moc_cursor.cpp
/build/source/DSView/pv/utility/encoding.h:34: Note: No relevant classes found. No output generated.
/build/source/DSView/pv/utility/path.h:36: Note: No relevant classes found. No output generated.
[ 21%] Generating DSView/pv/view/moc_devmode.cpp
/build/source/DSView/pv/utility/array.h:35: Note: No relevant classes found. No output generated.
[ 21%] Generating DSView/pv/view/moc_dsosignal.cpp
[ 22%] Generating DSView/pv/view/moc_header.cpp
[ 22%] Generating DSView/pv/view/moc_logicsignal.cpp
[ 23%] Generating DSView/pv/view/moc_mathtrace.cpp
[ 24%] Generating DSView/pv/view/moc_lissajoustrace.cpp
[ 24%] Generating DSView/pv/view/moc_spectrumtrace.cpp
[ 24%] Generating DSView/pv/view/moc_selectableitem.cpp
[ 24%] Generating DSView/pv/view/moc_ruler.cpp
[ 24%] Generating DSView/pv/view/moc_signal.cpp
[ 24%] Generating DSView/pv/view/moc_viewport.cpp
[ 24%] Generating DSView/pv/view/moc_view.cpp
[ 24%] Generating DSView/pv/view/moc_viewstatus.cpp
[ 24%] Generating DSView/pv/view/moc_xcursor.cpp
[ 25%] Generating DSView/pv/view/moc_timemarker.cpp
[ 25%] Generating DSView/pv/view/moc_trace.cpp
[ 26%] Generating DSView/pv/widgets/moc_border.cpp
/build/source/DSView/pv/sigsession.h:0: Note: No relevant classes found. No output generated.
[ 26%] Generating DSView/pv/widgets/moc_decodergroupbox.cpp
[ 27%] Generating DSView/pv/widgets/moc_decodermenu.cpp
[ 27%] Generating DSView/pv/widgets/moc_fakelineedit.cpp
[ 27%] Generating qrc_DSView.cpp
[ 27%] Generating qrc_breeze.cpp
[ 28%] Building C object CMakeFiles/DSView.dir/common/minizip/zip.c.o
[ 28%] Building C object CMakeFiles/DSView.dir/common/minizip/unzip.c.o
[ 28%] Building C object CMakeFiles/DSView.dir/common/minizip/ioapi.c.o
[ 28%] Building CXX object CMakeFiles/DSView.dir/DSView/main.cpp.o
[ 28%] Building C object CMakeFiles/DSView.dir/common/log/xlog.c.o
[ 28%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/sigsession.cpp.o
[ 29%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/data/signaldata.cpp.o
[ 29%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/log.cpp.o
[ 29%] Building CXX object CMakeFiles/DSView.dir/DSView/dsapplication.cpp.o
[ 29%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/mainwindow.cpp.o
[ 30%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/data/snapshot.cpp.o
[ 30%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/prop/enum.cpp.o
[ 30%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/data/logicsnapshot.cpp.o
[ 31%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/data/analogsnapshot.cpp.o
[ 31%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/dialogs/deviceoptions.cpp.o
[ 32%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/prop/bool.cpp.o
[ 32%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/prop/property.cpp.o
[ 33%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/prop/int.cpp.o
[ 33%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/toolbars/samplingbar.cpp.o
[ 33%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/prop/double.cpp.o
[ 34%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/view/view.cpp.o
[ 34%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/view/timemarker.cpp.o
[ 34%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/prop/binding/binding.cpp.o
[ 34%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/view/viewport.cpp.o
[ 35%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/view/signal.cpp.o
[ 35%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/view/cursor.cpp.o
[ 35%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/view/analogsignal.cpp.o
[ 35%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/view/logicsignal.cpp.o
[ 36%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/view/header.cpp.o
[ 36%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/view/ruler.cpp.o
[ 37%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/toolbars/trigbar.cpp.o
[ 37%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/prop/binding/deviceoptions.cpp.o
/build/source/common/minizip/ioapi.c: In function 'fopen_file_func':
/build/source/common/minizip/ioapi.c:99:49: warning: unused parameter 'opaque' https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-unused-parameter
   99 | static voidpf ZCALLBACK fopen_file_func (voidpf opaque, const char* filename, int mode)
      |                                          ~~~~~~~^~~~~~
/build/source/common/minizip/ioapi.c: In function 'fopen64_file_func':
/build/source/common/minizip/ioapi.c:117:51: warning: unused parameter 'opaque' https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-unused-parameter
  117 | static voidpf ZCALLBACK fopen64_file_func (voidpf opaque, const void* filename, int mode)
      |                                            ~~~~~~~^~~~~~
/build/source/common/minizip/ioapi.c: In function 'fread_file_func':
/build/source/common/minizip/ioapi.c:165:48: warning: unused parameter 'opaque' https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-unused-parameter
  165 | static uLong ZCALLBACK fread_file_func (voidpf opaque, voidpf stream, void* buf, uLong size)
      |                                         ~~~~~~~^~~~~~
/build/source/common/minizip/ioapi.c: In function 'fwrite_file_func':
/build/source/common/minizip/ioapi.c:172:49: warning: unused parameter 'opaque' https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-unused-parameter
  172 | static uLong ZCALLBACK fwrite_file_func (voidpf opaque, voidpf stream, const void* buf, uLong size)
      |                                          ~~~~~~~^~~~~~
/build/source/common/minizip/ioapi.c: In function 'ftell_file_func':
/build/source/common/minizip/ioapi.c:179:47: warning: unused parameter 'opaque' https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-unused-parameter
  179 | static long ZCALLBACK ftell_file_func (voidpf opaque, voidpf stream)
      |                                        ~~~~~~~^~~~~~
/build/source/common/minizip/ioapi.c: In function 'ftell64_file_func':
/build/source/common/minizip/ioapi.c:187:53: warning: unused parameter 'opaque' https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-unused-parameter
  187 | static ZPOS64_T ZCALLBACK ftell64_file_func (voidpf opaque, voidpf stream)
      |                                              ~~~~~~~^~~~~~
/build/source/common/minizip/ioapi.c: In function 'fseek_file_func':
/build/source/common/minizip/ioapi.c:194:48: warning: unused parameter 'opaque' https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-unused-parameter
  194 | static long ZCALLBACK fseek_file_func (voidpf  opaque, voidpf stream, uLong offset, int origin)
      |                                        ~~~~~~~~^~~~~~
/build/source/common/minizip/ioapi.c: In function 'fseek64_file_func':
/build/source/common/minizip/ioapi.c:217:50: warning: unused parameter 'opaque' https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-unused-parameter
  217 | static long ZCALLBACK fseek64_file_func (voidpf  opaque, voidpf stream, ZPOS64_T offset, int origin)
      |                                          ~~~~~~~~^~~~~~
/build/source/common/minizip/ioapi.c: In function 'fclose_file_func':
/build/source/common/minizip/ioapi.c:243:47: warning: unused parameter 'opaque' https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-unused-parameter
  243 | static int ZCALLBACK fclose_file_func (voidpf opaque, voidpf stream)
      |                                        ~~~~~~~^~~~~~
/build/source/common/minizip/ioapi.c: In function 'ferror_file_func':
/build/source/common/minizip/ioapi.c:250:47: warning: unused parameter 'opaque' https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-unused-parameter
  250 | static int ZCALLBACK ferror_file_func (voidpf opaque, voidpf stream)
      |                                        ~~~~~~~^~~~~~
In file included from /build/source/common/minizip/zip.c:186:
/build/source/common/minizip/crypt.h: In function 'decrypt_byte':
/build/source/common/minizip/crypt.h:35:62: warning: unused parameter 'pcrc_32_tab' https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-unused-parameter
   35 | static int decrypt_byte(unsigned long* pkeys, const z_crc_t* pcrc_32_tab)
      |                                               ~~~~~~~~~~~~~~~^~~~~~~~~~~
/build/source/common/minizip/zip.c: In function 'zip64local_SearchCentralDir':
/build/source/common/minizip/zip.c:521:5: warning: this 'for' clause does not guard... https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wmisleading-indentation
  521 |     for (i=(int)uReadSize-3; (i--)>0;)
      |     ^~~
/build/source/common/minizip/zip.c:529:7: note: ...this statement, but the latter is misleadingly indented as if it were guarded by the 'for'
  529 |       if (uPosFound!=0)
      |       ^~
[ 37%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/toolbars/filebar.cpp.o
[ 37%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/dock/protocoldock.cpp.o
[ 37%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/dock/triggerdock.cpp.o
[ 38%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/dock/measuredock.cpp.o
[ 38%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/dock/searchdock.cpp.o
[ 38%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/toolbars/logobar.cpp.o
[ 39%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/dialogs/about.cpp.o
In file included from include/boost/bind.hpp:30,
                 from /build/source/DSView/pv/toolbars/filebar.cpp:22:
include/boost/bind.hpp:36:1: note: '#pragma message: The practice of declaring the Bind placeholders (_1, _2, ...) in the global namespace is deprecated. Please use <boost/bind/bind.hpp> + using namespace boost::placeholders, or define BOOST_BIND_GLOBAL_PLACEHOLDERS to retain the current behavior.'
In file included from include/boost/none_t.hpp:17,
                 from include/boost/none.hpp:17,
                 from include/boost/optional/optional.hpp:53,
                 from include/boost/optional.hpp:15,
                 from /build/source/DSView/pv/prop/binding/deviceoptions.h:28,
                 from /build/source/DSView/pv/prop/binding/deviceoptions.cpp:23:
include/boost/bind.hpp:36:1: note: '#pragma message: The practice of declaring the Bind placeholders (_1, _2, ...) in the global namespace is deprecated. Please use <boost/bind/bind.hpp> + using namespace boost::placeholders, or define BOOST_BIND_GLOBAL_PLACEHOLDERS to retain the current behavior.'
[ 39%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/dialogs/search.cpp.o
/build/source/DSView/pv/view/cursor.cpp: In constructor 'pv::view::Cursor::Cursor(pv::view::View&, int, uint64_t)':
/build/source/DSView/pv/view/cursor.cpp:49:32: warning: unused parameter 'order' https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-unused-parameter
   49 | Cursor::Cursor(View &view, int order, uint64_t sampleIndex) :
      |                            ~~~~^~~~~
[ 39%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/data/dsosnapshot.cpp.o
In file included from include/boost/bind.hpp:30,
                 from /build/source/DSView/pv/toolbars/logobar.cpp:22:
include/boost/bind.hpp:36:1: note: '#pragma message: The practice of declaring the Bind placeholders (_1, _2, ...) in the global namespace is deprecated. Please use <boost/bind/bind.hpp> + using namespace boost::placeholders, or define BOOST_BIND_GLOBAL_PLACEHOLDERS to retain the current behavior.'
[ 40%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/view/dsosignal.cpp.o
[ 40%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/view/dsldial.cpp.o
[ 40%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/dock/dsotriggerdock.cpp.o
/build/source/DSView/pv/view/ruler.cpp: In member function 'void pv::view::Ruler::draw_cursor_sel(QPainter&)':
/build/source/DSView/pv/view/ruler.cpp:728:14: warning: variable 'i' set but not used https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-unused-but-set-variable
  728 |         auto i = cursor_list.begin();
      |              ^
[ 40%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/view/trace.cpp.o
/build/source/DSView/pv/view/view.cpp: In member function 'void pv::view::View::add_cursor(QColor, uint64_t)':
/build/source/DSView/pv/view/view.cpp:1047:30: warning: unused parameter 'color' https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-unused-parameter
 1047 | void View::add_cursor(QColor color, uint64_t sampleIndex)
      |                       ~~~~~~~^~~~~
[ 41%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/view/selectableitem.cpp.o
/build/source/DSView/pv/view/header.cpp: In member function 'virtual void pv::view::Header::wheelEvent(QWheelEvent*)':
/build/source/DSView/pv/view/header.cpp:332:17: warning: 'int QWheelEvent::x() const' is deprecated: Use position() https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations
  332 |     x = event->x();
      |         ~~~~~~~~^~
In file included from /nix/store/rriq96lra5fa2fm91q9c2zdswfk05pqi-qtbase-5.15.16-dev/include/QtGui/QMouseEvent:1,
                 from /build/source/DSView/pv/view/../dock/keywordlineedit.h:27,
                 from /build/source/DSView/pv/view/header.h:31,
                 from /build/source/DSView/pv/view/header.cpp:23:
/nix/store/rriq96lra5fa2fm91q9c2zdswfk05pqi-qtbase-5.15.16-dev/include/QtGui/qevent.h:229:16: note: declared here
  229 |     inline int x() const { return int(p.x()); }
      |                ^
/build/source/DSView/pv/view/header.cpp:333:25: warning: 'int QWheelEvent::delta() const' is deprecated: Use angleDelta() https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations
  333 |     delta = event->delta();
      |             ~~~~~~~~~~~~^~
/nix/store/rriq96lra5fa2fm91q9c2zdswfk05pqi-qtbase-5.15.16-dev/include/QtGui/qevent.h:219:16: note: declared here
  219 |     inline int delta() const  { return qt4D; }
      |                ^~~~~
/build/source/DSView/pv/view/header.cpp:334:36: warning: 'Qt::Orientation QWheelEvent::orientation() const' is deprecated: Use angleDelta() https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations
  334 |     isVertical = event->orientation() == Qt::Vertical;
      |                  ~~~~~~~~~~~~~~~~~~^~
/nix/store/rriq96lra5fa2fm91q9c2zdswfk05pqi-qtbase-5.15.16-dev/include/QtGui/qevent.h:222:28: note: declared here
  222 |     inline Qt::Orientation orientation() const { return qt4O; }
      |                            ^~~~~~~~~~~
/build/source/DSView/pv/view/header.cpp:335:21: warning: 'QPoint QWheelEvent::pos() const' is deprecated: Use position() https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations
  335 |     pos = event->pos();
      |           ~~~~~~~~~~^~
/nix/store/rriq96lra5fa2fm91q9c2zdswfk05pqi-qtbase-5.15.16-dev/include/QtGui/qevent.h:225:19: note: declared here
  225 |     inline QPoint pos() const { return p.toPoint(); }
      |                   ^~~
[ 41%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/data/decoderstack.cpp.o
[ 41%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/data/decode/rowdata.cpp.o
[ 42%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/data/decode/row.cpp.o
[ 42%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/data/decode/decoder.cpp.o
/build/source/DSView/pv/dialogs/deviceoptions.cpp: In member function 'void pv::dialogs::DeviceOptions::analog_probes(QGridLayout&)':
/build/source/DSView/pv/dialogs/deviceoptions.cpp:691:20: warning: comparison of integer expressions of different signedness: 'int' and 'std::vector<bool>::size_type' {aka 'long unsigned int'} https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-sign-compare
  691 |         if (ch_dex < _lst_probe_enabled_status.size()){
      |             ~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
[ 42%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/data/decode/annotation.cpp.o
/build/source/DSView/pv/dock/measuredock.cpp: In member function 'void pv::dock::MeasureDock::update_dist()':
/build/source/DSView/pv/dock/measuredock.cpp:641:12: warning: variable 'bkColor' set but not used https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-unused-but-set-variable
  641 |     QColor bkColor = AppConfig::Instance().GetStyleColor();
      |            ^~~~~~~
[ 43%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/view/decodetrace.cpp.o
/build/source/DSView/pv/view/viewport.cpp: In member function 'virtual void pv::view::Viewport::mousePressEvent(QMouseEvent*)':
/build/source/DSView/pv/view/viewport.cpp:659:23: warning: unused variable 'cursor_list' https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-unused-variable
  659 |                 auto &cursor_list = _view.get_cursorList();
      |                       ^~~~~~~~~~~
/build/source/DSView/pv/view/viewport.cpp: In member function 'void pv::view::Viewport::onLogicMouseRelease(QMouseEvent*)':
/build/source/DSView/pv/view/viewport.cpp:949:12: warning: enumeration value 'CURS_MOVE' not handled in switch https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-switch
  949 |     switch (_action_type)
      |            ^
/build/source/DSView/pv/view/viewport.cpp:949:12: warning: enumeration value 'DSO_XM_STEP0' not handled in switch https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-switch
/build/source/DSView/pv/view/viewport.cpp:949:12: warning: enumeration value 'DSO_XM_STEP1' not handled in switch https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-switch
/build/source/DSView/pv/view/viewport.cpp:949:12: warning: enumeration value 'DSO_XM_STEP2' not handled in switch https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-switch
/build/source/DSView/pv/view/viewport.cpp:949:12: warning: enumeration value 'DSO_YM' not handled in switch https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-switch
/build/source/DSView/pv/view/viewport.cpp:949:12: warning: enumeration value 'DSO_TRIG_MOVE' not handled in switch https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-switch
/build/source/DSView/pv/view/viewport.cpp: In member function 'void pv::view::Viewport::onDsoMouseRelease(QMouseEvent*)':
/build/source/DSView/pv/view/viewport.cpp:1092:12: warning: enumeration value 'CURS_MOVE' not handled in switch https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-switch
 1092 |     switch (_action_type)
      |            ^
/build/source/DSView/pv/view/viewport.cpp:1092:12: warning: enumeration value 'LOGIC_EDGE' not handled in switch https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-switch
/build/source/DSView/pv/view/viewport.cpp:1092:12: warning: enumeration value 'LOGIC_MOVE' not handled in switch https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-switch
/build/source/DSView/pv/view/viewport.cpp:1092:12: warning: enumeration value 'LOGIC_ZOOM' not handled in switch https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-switch
/build/source/DSView/pv/view/viewport.cpp:1092:12: warning: enumeration value 'LOGIC_JUMP' not handled in switch https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-switch
/build/source/DSView/pv/view/viewport.cpp: In member function 'void pv::view::Viewport::onAnalogMouseRelease(QMouseEvent*)':
/build/source/DSView/pv/view/viewport.cpp:1182:50: warning: unused parameter 'event' https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-unused-parameter
 1182 | void Viewport::onAnalogMouseRelease(QMouseEvent *event)
      |                                     ~~~~~~~~~~~~~^~~~~
/build/source/DSView/pv/view/viewport.cpp: In member function 'virtual void pv::view::Viewport::mouseDoubleClickEvent(QMouseEvent*)':
/build/source/DSView/pv/view/viewport.cpp:1292:19: warning: unused variable 'cursor_list' https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-unused-variable
 1292 |             auto &cursor_list = _view.get_cursorList();
      |                   ^~~~~~~~~~~
/build/source/DSView/pv/view/viewport.cpp:1322:19: warning: unused variable 'cursor_list' https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-unused-variable
 1322 |             auto &cursor_list = _view.get_cursorList();
      |                   ^~~~~~~~~~~
/build/source/DSView/pv/view/viewport.cpp: In member function 'virtual void pv::view::Viewport::wheelEvent(QWheelEvent*)':
/build/source/DSView/pv/view/viewport.cpp:1355:17: warning: 'int QWheelEvent::x() const' is deprecated: Use position() https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations
 1355 |     x = event->x();
      |         ~~~~~~~~^~
In file included from /nix/store/rriq96lra5fa2fm91q9c2zdswfk05pqi-qtbase-5.15.16-dev/include/QtGui/QNativeGestureEvent:1,
                 from /build/source/DSView/pv/view/viewport.h:32,
                 from /build/source/DSView/pv/view/viewport.cpp:23:
/nix/store/rriq96lra5fa2fm91q9c2zdswfk05pqi-qtbase-5.15.16-dev/include/QtGui/qevent.h:229:16: note: declared here
  229 |     inline int x() const { return int(p.x()); }
      |                ^
/build/source/DSView/pv/view/viewport.cpp:1356:25: warning: 'int QWheelEvent::delta() const' is deprecated: Use angleDelta() https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations
 1356 |     delta = event->delta();
      |             ~~~~~~~~~~~~^~
/nix/store/rriq96lra5fa2fm91q9c2zdswfk05pqi-qtbase-5.15.16-dev/include/QtGui/qevent.h:219:16: note: declared here
  219 |     inline int delta() const  { return qt4D; }
      |                ^~~~~
/build/source/DSView/pv/view/viewport.cpp:1357:36: warning: 'Qt::Orientation QWheelEvent::orientation() const' is deprecated: Use angleDelta() https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations
 1357 |     isVertical = event->orientation() == Qt::Vertical;
      |                  ~~~~~~~~~~~~~~~~~~^~
/nix/store/rriq96lra5fa2fm91q9c2zdswfk05pqi-qtbase-5.15.16-dev/include/QtGui/qevent.h:222:28: note: declared here
  222 |     inline Qt::Orientation orientation() const { return qt4O; }
      |                            ^~~~~~~~~~~
/build/source/DSView/pv/view/viewport.cpp: In member function 'void pv::view::Viewport::update(int)':
/build/source/DSView/pv/view/viewport.cpp:1559:27: warning: unused parameter 'event' https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-unused-parameter
 1559 | void Viewport::update(int event)
      |                       ~~~~^~~~~
[ 43%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/prop/binding/decoderoptions.cpp.o
[ 43%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/widgets/fakelineedit.cpp.o
[ 44%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/widgets/decodermenu.cpp.o
[ 44%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/widgets/decodergroupbox.cpp.o
[ 44%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/prop/string.cpp.o
[ 44%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/dialogs/storeprogress.cpp.o
[ 45%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/storesession.cpp.o
[ 45%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/view/devmode.cpp.o
In file included from /nix/store/gnf3mv68i5g6jmabnbbncsar3kbg13zd-gcc-14-20241116/include/c++/14-20241116/cassert:44,
                 from /build/source/DSView/pv/view/dsldial.cpp:24:
/build/source/DSView/pv/view/dsldial.cpp: In member function 'void pv::view::dslDial::paint(QPainter&, QRectF, QColor, QPoint, QString&)':
/build/source/DSView/pv/view/dsldial.cpp:102:25: warning: comparison of integer expressions of different signedness: 'uint64_t' {aka 'long unsigned int'} and 'int' https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-sign-compare
  102 |     assert(displayIndex < _unit.count());
      |            ~~~~~~~~~~~~~^~~~~~~~~~~~~~~
[ 45%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/dialogs/waitingdialog.cpp.o
[ 46%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/dialogs/dsomeasure.cpp.o
[ 46%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/dialogs/calibration.cpp.o
[ 46%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/data/decodermodel.cpp.o
[ 47%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/dialogs/protocollist.cpp.o
[ 47%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/dialogs/protocolexp.cpp.o
[ 47%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/dialogs/fftoptions.cpp.o
[ 48%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/data/mathstack.cpp.o
[ 48%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/view/mathtrace.cpp.o
[ 48%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/toolbars/titlebar.cpp.o
[ 48%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/mainframe.cpp.o
[ 49%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/widgets/border.cpp.o
[ 49%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/dialogs/dsmessagebox.cpp.o
[ 49%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/dialogs/shadow.cpp.o
[ 50%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/dialogs/dsdialog.cpp.o
In file included from include/boost/bind.hpp:30,
                 from /build/source/DSView/pv/prop/binding/decoderoptions.cpp:25:
include/boost/bind.hpp:36:1: note: '#pragma message: The practice of declaring the Bind placeholders (_1, _2, ...) in the global namespace is deprecated. Please use <boost/bind/bind.hpp> + using namespace boost::placeholders, or define BOOST_BIND_GLOBAL_PLACEHOLDERS to retain the current behavior.'
[ 50%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/dialogs/interval.cpp.o
[ 50%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/prop/binding/probeoptions.cpp.o
[ 51%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/view/viewstatus.cpp.o
[ 51%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/dialogs/lissajousoptions.cpp.o
[ 51%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/view/lissajoustrace.cpp.o
[ 51%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/view/spectrumtrace.cpp.o
/build/source/DSView/pv/dialogs/storeprogress.cpp: In member function 'virtual void pv::dialogs::StoreProgress::accept()':
/build/source/DSView/pv/dialogs/storeprogress.cpp:208:29: warning: comparison of integer expressions of different signedness: 'uint64_t' {aka 'long unsigned int'} and 'int' https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-sign-compare
  208 |             if (start_index > total_count && end_index > total_count)
      |                 ~~~~~~~~~~~~^~~~~~~~~~~~~
/build/source/DSView/pv/dialogs/storeprogress.cpp:208:56: warning: comparison of integer expressions of different signedness: 'uint64_t' {aka 'long unsigned int'} and 'int' https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-sign-compare
  208 |             if (start_index > total_count && end_index > total_count)
      |                                              ~~~~~~~~~~^~~~~~~~~~~~~
/build/source/DSView/pv/dialogs/storeprogress.cpp:180:15: warning: unused variable 'cursor_list' https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-unused-variable
  180 |         auto &cursor_list = _view->get_cursorList();
      |               ^~~~~~~~~~~
/build/source/DSView/pv/dialogs/storeprogress.cpp: In member function 'void pv::dialogs::StoreProgress::save_run(ISessionDataGetter*)':
/build/source/DSView/pv/dialogs/storeprogress.cpp:280:24: warning: comparison of integer expressions of different signedness: 'int' and 'std::__cxx11::list<pv::view::Cursor*>::size_type' {aka 'long unsigned int'} https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-sign-compare
  280 |         for (int i=0; i<cursor_list.size(); i++){
      |                       ~^~~~~~~~~~~~~~~~~~~
/build/source/DSView/pv/dialogs/storeprogress.cpp: In member function 'void pv::dialogs::StoreProgress::export_run()':
/build/source/DSView/pv/dialogs/storeprogress.cpp:320:24: warning: comparison of integer expressions of different signedness: 'int' and 'std::__cxx11::list<pv::view::Cursor*>::size_type' {aka 'long unsigned int'} https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-sign-compare
  320 |         for (int i=0; i<cursor_list.size(); i++){
      |                       ~^~~~~~~~~~~~~~~~~~~
[ 52%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/data/spectrumstack.cpp.o
[ 52%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/dialogs/mathoptions.cpp.o
[ 52%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/dialogs/regionoptions.cpp.o
[ 53%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/view/xcursor.cpp.o
[ 53%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/config/appconfig.cpp.o
/build/source/DSView/pv/storesession.cpp: In member function 'bool pv::StoreSession::meta_gen(pv::data::Snapshot*, std::string&)':
/build/source/DSView/pv/storesession.cpp:548:22: warning: unused variable 'status' https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-unused-variable
  548 |     struct sr_status status;
      |                      ^~~~~~
/build/source/DSView/pv/mainframe.cpp: In member function 'void pv::MainFrame::OnParentNaitveWindowEvent(int)':
/build/source/DSView/pv/mainframe.cpp:252:47: warning: unused parameter 'msg' https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-unused-parameter
  252 | void MainFrame::OnParentNaitveWindowEvent(int msg)
      |                                           ~~~~^~~
/build/source/DSView/pv/storesession.cpp: In member function 'void pv::StoreSession::export_exec(pv::data::Snapshot*)':
/build/source/DSView/pv/storesession.cpp:1159:24: warning: unused variable 'read_buf' https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-unused-variable
 1159 |         unsigned char* read_buf = (unsigned char*)data_buffer;
      |                        ^~~~~~~~
/build/source/DSView/pv/mainframe.cpp: In member function 'virtual bool pv::MainFrame::eventFilter(QObject*, QEvent*)':
/build/source/DSView/pv/mainframe.cpp:411:9: warning: unused variable 'newWidth' https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-unused-variable
  411 |     int newWidth = 0;
      |         ^~~~~~~~
/build/source/DSView/pv/mainframe.cpp:412:9: warning: unused variable 'newHeight' https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-unused-variable
  412 |     int newHeight = 0;
      |         ^~~~~~~~~
/build/source/DSView/pv/mainframe.cpp:413:9: warning: unused variable 'newLeft' https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-unused-variable
  413 |     int newLeft = 0;
      |         ^~~~~~~
/build/source/DSView/pv/mainframe.cpp:414:9: warning: unused variable 'newTop' https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-unused-variable
  414 |     int newTop = 0;
      |         ^~~~~~
[ 53%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/appcontrol.cpp.o
[ 54%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/dstimer.cpp.o
[ 54%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/eventobject.cpp.o
[ 55%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/data/decode/annotationrestable.cpp.o
[ 55%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/ZipMaker.cpp.o
In file included from include/boost/none_t.hpp:17,
                 from include/boost/none.hpp:17,
                 from include/boost/optional/optional.hpp:53,
                 from include/boost/optional.hpp:15,
                 from /build/source/DSView/pv/prop/binding/probeoptions.h:27,
                 from /build/source/DSView/pv/prop/binding/probeoptions.cpp:22:
include/boost/bind.hpp:36:1: note: '#pragma message: The practice of declaring the Bind placeholders (_1, _2, ...) in the global namespace is deprecated. Please use <boost/bind/bind.hpp> + using namespace boost::placeholders, or define BOOST_BIND_GLOBAL_PLACEHOLDERS to retain the current behavior.'
[ 55%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/data/decode/decoderstatus.cpp.o
[ 55%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/ui/msgbox.cpp.o
[ 55%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/dock/protocolitemlayer.cpp.o
[ 56%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/ui/dscombobox.cpp.o
[ 56%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/dsvdef.cpp.o
[ 56%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/dialogs/applicationpardlg.cpp.o
[ 57%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/dock/keywordlineedit.cpp.o
[ 57%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/dock/searchcombobox.cpp.o
[ 57%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/dialogs/decoderoptionsdlg.cpp.o
[ 58%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/utility/encoding.cpp.o
[ 58%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/utility/path.cpp.o
[ 58%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/utility/array.cpp.o
[ 59%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/deviceagent.cpp.o
[ 59%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/ui/langresource.cpp.o
[ 59%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/ui/fn.cpp.o
[ 59%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/ui/xtoolbutton.cpp.o
/build/source/DSView/pv/config/appconfig.cpp: In function 'QString GetDecodeScriptDir()':
/build/source/DSView/pv/config/appconfig.cpp:534:47: warning: empty parentheses were disambiguated as a function declaration https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/C_002b_002b-Dialect-Options.html#index-Wno-vexing-parse
  534 |          return path;     QColor GetStyleColor();
      |                                               ^~
/build/source/DSView/pv/config/appconfig.cpp:534:47: note: remove parentheses to default-initialize a variable
  534 |          return path;     QColor GetStyleColor();
      |                                               ^~
      |                                               --
/build/source/DSView/pv/config/appconfig.cpp:534:47: note: or replace parentheses with braces to value-initialize a variable
[ 60%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/ui/uimanager.cpp.o
[ 60%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/ui/popupdlglist.cpp.o
[ 60%] Building CXX object CMakeFiles/DSView.dir/DSView/moc_mystyle.cpp.o
/build/source/DSView/pv/data/decode/annotationrestable.cpp: In member function 'const char* AnnotationResTable::format_numberic(const char*, int)':
/build/source/DSView/pv/data/decode/annotationrestable.cpp:295:34: warning: 'char* __builtin_strncpy(char*, const char*, long unsigned int)' output truncated before terminating nul copying as many bytes from a string as its length https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-stringop-truncation-Wstringop-truncation
  295 |                           strncpy(all_wr, sub_str, sublen);
      |                                  ^
/build/source/DSView/pv/data/decode/annotationrestable.cpp:288:69: note: length computed here
  288 |                           unsigned int sublen = (unsigned int)strlen(sub_str);
      |                                                               ~~~~~~^~~~~~~~~
/build/source/DSView/pv/data/decode/annotationrestable.cpp:323:25: warning: 'char* __builtin_strncpy(char*, const char*, long unsigned int)' output truncated before terminating nul copying as many bytes from a string as its length https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-stringop-truncation-Wstringop-truncation
  323 |                  strncpy(all_wr, sub_str, sublen);
      |                         ^
/build/source/DSView/pv/data/decode/annotationrestable.cpp:315:60: note: length computed here
  315 |                  unsigned int sublen = (unsigned int)strlen(sub_str);
      |                                                      ~~~~~~^~~~~~~~~
[ 61%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/moc_log.cpp.o
[ 61%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/moc_sigsession.cpp.o
[ 61%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/moc_mainwindow.cpp.o
[ 62%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/dialogs/moc_deviceoptions.cpp.o
[ 62%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/prop/moc_property.cpp.o
[ 62%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/prop/moc_int.cpp.o
[ 62%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/prop/moc_enum.cpp.o
[ 63%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/prop/moc_double.cpp.o
[ 63%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/prop/moc_bool.cpp.o
[ 63%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/toolbars/moc_samplingbar.cpp.o
[ 64%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/view/moc_viewport.cpp.o
[ 64%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/view/moc_view.cpp.o
[ 64%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/view/moc_timemarker.cpp.o
[ 65%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/view/moc_ruler.cpp.o
[ 65%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/view/moc_header.cpp.o
[ 65%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/view/moc_cursor.cpp.o
/build/source/DSView/pv/dock/keywordlineedit.cpp: In member function 'virtual void KeyLineEdit::wheelEvent(QWheelEvent*)':
/build/source/DSView/pv/dock/keywordlineedit.cpp:123:29: warning: 'int QWheelEvent::delta() const' is deprecated: Use angleDelta() https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations
  123 |             if (event->delta() > 0){
      |                 ~~~~~~~~~~~~^~
In file included from /nix/store/rriq96lra5fa2fm91q9c2zdswfk05pqi-qtbase-5.15.16-dev/include/QtGui/QMouseEvent:1,
                 from /build/source/DSView/pv/dock/keywordlineedit.h:27,
                 from /build/source/DSView/pv/dock/keywordlineedit.cpp:22:
/nix/store/rriq96lra5fa2fm91q9c2zdswfk05pqi-qtbase-5.15.16-dev/include/QtGui/qevent.h:219:16: note: declared here
  219 |     inline int delta() const  { return qt4D; }
      |                ^~~~~
/build/source/DSView/pv/dock/keywordlineedit.cpp: In member function 'void PopupLineEditInput::Popup(QWidget*)':
/build/source/DSView/pv/dock/keywordlineedit.cpp:262:12: warning: variable 'pt' set but not used https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-unused-but-set-variable
  262 |     QPoint pt = mapToGlobal(editline->rect().bottomLeft());
      |            ^~
[ 66%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/toolbars/moc_trigbar.cpp.o
[ 66%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/toolbars/moc_filebar.cpp.o
[ 66%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/dock/moc_protocoldock.cpp.o
[ 66%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/dock/moc_triggerdock.cpp.o
[ 67%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/dock/moc_measuredock.cpp.o
[ 67%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/dock/moc_searchdock.cpp.o
[ 67%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/toolbars/moc_logobar.cpp.o
[ 68%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/dialogs/moc_about.cpp.o
[ 68%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/dialogs/moc_search.cpp.o
[ 68%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/dock/moc_dsotriggerdock.cpp.o
[ 69%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/view/moc_trace.cpp.o
[ 69%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/view/moc_selectableitem.cpp.o
[ 69%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/data/moc_decoderstack.cpp.o
[ 70%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/view/moc_decodetrace.cpp.o
[ 70%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/widgets/moc_fakelineedit.cpp.o
[ 70%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/widgets/moc_decodermenu.cpp.o
[ 70%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/widgets/moc_decodergroupbox.cpp.o
[ 71%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/prop/moc_string.cpp.o
[ 71%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/dialogs/moc_storeprogress.cpp.o
[ 71%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/moc_storesession.cpp.o
[ 72%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/view/moc_devmode.cpp.o
[ 72%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/dialogs/moc_waitingdialog.cpp.o
[ 72%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/dialogs/moc_dsomeasure.cpp.o
[ 73%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/dialogs/moc_calibration.cpp.o
[ 73%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/dialogs/moc_protocollist.cpp.o
[ 73%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/dialogs/moc_protocolexp.cpp.o
[ 74%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/dialogs/moc_fftoptions.cpp.o
[ 74%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/data/moc_mathstack.cpp.o
[ 74%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/view/moc_mathtrace.cpp.o
[ 74%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/view/moc_viewstatus.cpp.o
[ 75%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/toolbars/moc_titlebar.cpp.o
[ 75%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/moc_mainframe.cpp.o
[ 75%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/widgets/moc_border.cpp.o
[ 76%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/dialogs/moc_dsmessagebox.cpp.o
[ 76%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/dialogs/moc_shadow.cpp.o
[ 76%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/dialogs/moc_dsdialog.cpp.o
[ 77%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/dialogs/moc_interval.cpp.o
[ 77%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/dialogs/moc_lissajousoptions.cpp.o
[ 77%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/view/moc_lissajoustrace.cpp.o
[ 77%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/view/moc_spectrumtrace.cpp.o
[ 78%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/data/moc_spectrumstack.cpp.o
[ 78%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/dialogs/moc_regionoptions.cpp.o
[ 78%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/dialogs/moc_mathoptions.cpp.o
[ 79%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/view/moc_xcursor.cpp.o
[ 79%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/view/moc_signal.cpp.o
[ 79%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/view/moc_logicsignal.cpp.o
[ 80%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/view/moc_analogsignal.cpp.o
[ 80%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/view/moc_dsosignal.cpp.o
[ 80%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/config/moc_appconfig.cpp.o
[ 81%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/moc_appcontrol.cpp.o
[ 81%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/moc_dstimer.cpp.o
[ 81%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/moc_eventobject.cpp.o
[ 82%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/data/decode/moc_annotationrestable.cpp.o
[ 82%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/moc_ZipMaker.cpp.o
[ 82%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/data/decode/moc_decoderstatus.cpp.o
[ 82%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/dock/moc_protocolitemlayer.cpp.o
[ 83%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/ui/moc_msgbox.cpp.o
[ 83%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/ui/moc_dscombobox.cpp.o
[ 83%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/moc_dsvdef.cpp.o
[ 84%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/dialogs/moc_applicationpardlg.cpp.o
[ 84%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/dock/moc_keywordlineedit.cpp.o
[ 84%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/dock/moc_searchcombobox.cpp.o
[ 85%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/dialogs/moc_decoderoptionsdlg.cpp.o
[ 85%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/utility/moc_encoding.cpp.o
[ 85%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/utility/moc_path.cpp.o
[ 85%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/utility/moc_array.cpp.o
[ 86%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/moc_deviceagent.cpp.o
[ 86%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/ui/moc_fn.cpp.o
[ 86%] Building CXX object CMakeFiles/DSView.dir/DSView/pv/ui/moc_xtoolbutton.cpp.o
[ 87%] Building CXX object CMakeFiles/DSView.dir/qrc_DSView.cpp.o
[ 87%] Building CXX object CMakeFiles/DSView.dir/qrc_breeze.cpp.o
[ 87%] Building CXX object CMakeFiles/DSView.dir/qrc_language.cpp.o
[ 88%] Building C object CMakeFiles/DSView.dir/libsigrok4DSL/version.c.o
[ 88%] Building C object CMakeFiles/DSView.dir/libsigrok4DSL/strutil.c.o
[ 88%] Building C object CMakeFiles/DSView.dir/libsigrok4DSL/std.c.o
[ 89%] Building C object CMakeFiles/DSView.dir/libsigrok4DSL/session_driver.c.o
[ 89%] Building C object CMakeFiles/DSView.dir/libsigrok4DSL/session.c.o
[ 89%] Building C object CMakeFiles/DSView.dir/libsigrok4DSL/log.c.o
[ 89%] Building C object CMakeFiles/DSView.dir/libsigrok4DSL/hwdriver.c.o
/build/source/libsigrok4DSL/strutil.c: In function 'sr_parse_sizestring':
/build/source/libsigrok4DSL/strutil.c:343:19: error: implicit declaration of function 'strcasecmp'; did you mean 'g_strcasecmp'? https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration
  343 |         if (*s && strcasecmp(s, "Hz"))
      |                   ^~~~~~~~~~
      |                   g_strcasecmp
make[2]: *** [CMakeFiles/DSView.dir/build.make:3465: CMakeFiles/DSView.dir/libsigrok4DSL/strutil.c.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:87: CMakeFiles/DSView.dir/all] Error 2
make: *** [Makefile:156: all] Error 2
```
### Additional context

In order to debug this error, I added an overlay in my `configuration.nix` to replace all occurrences of `strcasecmp()` by `g_strcasecmp()` in `libsigrok4DSL/strutil.c`. This then gave me the same build error, but for `libsigrok4DSL/input/in_wav.c`, which I also added to my patch.
```nix
nixpkgs.overlays = [
  (self: super: {
    dsview = super.dsview.overrideAttrs (oldAttrs: {
      postPatch = (oldAttrs.postPatch or "") + ''
        substituteInPlace libsigrok4DSL/strutil.c \
          --replace 'strcasecmp(' 'g_strcasecmp('
        substituteInPlace libsigrok4DSL/input/in_wav.c \
          --replace 'strcasecmp(' 'g_strcasecmp('
      '';
    });
  })
];
```
This then gave me a new build error related to the use of `usleep()`, as seen in this excerpt of `nix log`:
```
[...]
/build/source/libsigrok4DSL/lib_main.c: In function 'xsleep':
/build/source/libsigrok4DSL/lib_main.c:1696:9: error: implicit declaration of function 'usleep'; did you mean 'sleep'? [-Wimplicit-function-declaration]
 1696 |         usleep(ms * 1000);
      |         ^~~~~~
      |         sleep
[...]
```This error is mentioned in the issue https://github.com/DreamSourceLab/DSView/issues/831 , and the suggested fix is to replace `usleep()` with `nanosleep()`, which I tried implementing in my patch as well.
```nix
  nixpkgs.overlays = [
    (self: super: {
      dsview = super.dsview.overrideAttrs (oldAttrs: {
        postPatch = (oldAttrs.postPatch or "") + ''
          substituteInPlace libsigrok4DSL/strutil.c \
            --replace 'strcasecmp(' 'g_strcasecmp('
          substituteInPlace libsigrok4DSL/input/in_wav.c \
            --replace 'strcasecmp(' 'g_strcasecmp('

          substituteInPlace libsigrok4DSL/lib_main.c \
            --replace '#include "libsigrok-internal.h"' $'#define _POSIX_C_SOURCE 200809L\n#include <time.h>\n#include "libsigrok-internal.h"' \
            --replace 'usleep(ms * 1000)' $'{ struct timespec ts = {0, (ms) * 1000000L}; nanosleep(&ts, NULL); }'
        '';
      });
    })
  ];
```
With this final patch, the `dsview` package can be successfully built on my system.

Unfortunately, I don't know how viable it is, and how to proceed to fix the issue upstream (is this a `nixpkgs` or a `dsview` fix? is there an easier way to do it? does this introduce other latent issues?).

#### Related Github issues
- https://github.com/DreamSourceLab/DSView/issues/830
Adding `#include <strings.h>` to `strutil.c` and `input/in_wav.c` also fixes the first build error.
- https://github.com/DreamSourceLab/DSView/issues/806
Mention of the first build error happening with Qt5 and not Qt6.
- https://github.com/DreamSourceLab/DSView/issues/831
Mention of the `usleep()` error and the `nanosleep()` fix.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.71, NixOS, 25.05 (Warbler), 25.05.20250129.9d3ae80`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/pgg4vm83q0kr4hxzcwhdgdiv2yfnh3dw-source`

### Notify maintainers

@bachp @carlossless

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
GitHub: https://github.com/NixOS/nixpkgs/issues/378275
