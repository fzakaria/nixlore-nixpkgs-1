From: "kjhoerr" <kjhoerr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: libzim
Date: Wed, 26 Feb 2025 18:49:32 +0000
Message-ID: <385351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385351
X-GitHub-Login: kjhoerr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce
```sh
nix profile install nixpkgs/nixpkgs-unstable#libzim
```
### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/290639243

### Relevant log output
```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/nhnb6c301dnglwzwr54ifna3zvw91gla-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
patching script interpreter paths in scripts
scripts/download_test_data.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/26yi95240650jxp5dj78xzch70i1kzlz-python3-3.12.9/bin/python3"
scripts/libzim-compile-resources: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/26yi95240650jxp5dj78xzch70i1kzlz-python3-3.12.9/bin/python3"
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
mesonConfigurePhase flags: --prefix=/nix/store/55azby909kpnilipm0cdjja1b22zg1ws-libzim-9.2.3 --libdir=/nix/store/55azby909kpnilipm0cdjja1b22zg1ws-libzim-9.2.3/lib --libexecdir=/nix/store/55azby909kpnilipm0cdjja1b22zg1ws-libzim-9.2.3/libexec --bindir=/nix/store/55azby909kpnilipm0cdjja1b22zg1ws-libzim-9.2.3/bin --sbindir=/nix/store/55azby909kpnilipm0cdjja1b22zg1ws-libzim-9.2.3/sbin --includedir=/nix/store/55azby909kpnilipm0cdjja1b22zg1ws-libzim-9.2.3/include --mandir=/nix/store/55azby909kpnilipm0cdjja1b22zg1ws-libzim-9.2.3/share/man --infodir=/nix/store/55azby909kpnilipm0cdjja1b22zg1ws-libzim-9.2.3/share/info --localedir=/nix/store/55azby909kpnilipm0cdjja1b22zg1ws-libzim-9.2.3/share/locale -Dauto_features=enabled -Dwrap_mode=nodownload --buildtype=plain -Dtest_data_dir=none
[1mThe Meson build system[0m
Version: 1.7.0
Source dir: [1m/build/source[0m
Build dir: [1m/build/source/build[0m
Build type: [1mnative build[0m
Project name: [1mlibzim[0m
Project version: [1m9.2.3[0m
C compiler for the host machine: [1mgcc[0m (gcc 14.2.1 "gcc (GCC) 14.2.1 20241116")
C linker for the host machine: [1mgcc[0m ld.bfd 2.43.1
C++ compiler for the host machine: [1mg++[0m (gcc 14.2.1 "g++ (GCC) 14.2.1 20241116")
C++ linker for the host machine: [1mg++[0m ld.bfd 2.43.1
Host machine cpu family: [1mx86_64[0m
Host machine cpu: [1mx86_64[0m
Checking for size of "[1moff_t[0m" : [1m8[0m 
Checking for size of "[1msize_t[0m" : [1m8[0m 
Found pkg-config: [1;32mYES[0m [1m(/nix/store/601zbsyxn1zqx22yrif9yxa1x450qfc8-pkg-config-wrapper-0.29.2/bin/pkg-config)[0m [1;34m0.29.2[0m
Run-time dependency [1mliblzma[0m found: [1;32mYES[0m [36m5.6.4[0m
Run-time dependency [1mlibzstd[0m found: [1;32mYES[0m [36m1.5.6[0m
Run-time dependency [1mxapian-core[0m found: [1;32mYES[0m [36m1.4.27[0m
Run-time dependency [1mthreads[0m found: [1;32mYES[0m
Run-time dependency [1micu-i18n[0m found: [1;32mYES[0m [36m76.1[0m
Run-time dependency [1mGTest[0m found: [1;31mNO[0m (tried pkgconfig and system)
Looking for a fallback subproject for the dependency [1mgtest[0m
Automatic wrap-based subproject downloading is disabled
Subproject  [1mgtest[0m is buildable: [1;31mNO[0m (disabling)
Dependency [1mgtest[0m from subproject [1mgtest[0m found: [1;31mNO[0m [1;34m(subproject failed to configure)[0m
Configuring [1mzim_config.h[0m using configuration
Program [1mlibzim-compile-resources[0m found: [1;32mYES[0m (/build/source/scripts/libzim-compile-resources)
Program [1mdownload_test_data.py[0m found: [1;32mYES[0m (/build/source/scripts/download_test_data.py)
Configuring [1mconfig.h[0m using configuration
Build targets in project: [1m3[0m

libzim [36m9.2.3[0m

  [1mSubprojects[0m
    gtest        : [1;31mNO[0m Automatic wrap-based subproject downloading is disabled

  [1mUser defined options[0m
    auto_features: enabled
    bindir       : /nix/store/55azby909kpnilipm0cdjja1b22zg1ws-libzim-9.2.3/bin
    buildtype    : plain
    includedir   : /nix/store/55azby909kpnilipm0cdjja1b22zg1ws-libzim-9.2.3/include
    infodir      : /nix/store/55azby909kpnilipm0cdjja1b22zg1ws-libzim-9.2.3/share/info
    libdir       : /nix/store/55azby909kpnilipm0cdjja1b22zg1ws-libzim-9.2.3/lib
    libexecdir   : /nix/store/55azby909kpnilipm0cdjja1b22zg1ws-libzim-9.2.3/libexec
    localedir    : /nix/store/55azby909kpnilipm0cdjja1b22zg1ws-libzim-9.2.3/share/locale
    mandir       : /nix/store/55azby909kpnilipm0cdjja1b22zg1ws-libzim-9.2.3/share/man
    prefix       : /nix/store/55azby909kpnilipm0cdjja1b22zg1ws-libzim-9.2.3
    sbindir      : /nix/store/55azby909kpnilipm0cdjja1b22zg1ws-libzim-9.2.3/sbin
    test_data_dir: none
    wrap_mode    : nodownload

Found ninja-1.12.1 at /nix/store/24fw7j8585szpxvag9icwm692daa49s3-ninja-1.12.1/bin/ninja
mesonConfigurePhase: enabled\ parallel\ building
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j12
[1/45] Generating static/resources with a custom command
stopwords/af ['stopwords', 'af']
stopwords/ar ['stopwords', 'ar']
stopwords/bg ['stopwords', 'bg']
stopwords/bn ['stopwords', 'bn']
stopwords/br ['stopwords', 'br']
stopwords/ca ['stopwords', 'ca']
stopwords/cs ['stopwords', 'cs']
stopwords/da ['stopwords', 'da']
stopwords/de ['stopwords', 'de']
stopwords/el ['stopwords', 'el']
stopwords/en ['stopwords', 'en']
stopwords/eo ['stopwords', 'eo']
stopwords/es ['stopwords', 'es']
stopwords/et ['stopwords', 'et']
stopwords/eu ['stopwords', 'eu']
stopwords/fa ['stopwords', 'fa']
stopwords/fi ['stopwords', 'fi']
stopwords/fr ['stopwords', 'fr']
stopwords/ga ['stopwords', 'ga']
stopwords/gl ['stopwords', 'gl']
stopwords/gu ['stopwords', 'gu']
stopwords/ha ['stopwords', 'ha']
stopwords/he ['stopwords', 'he']
stopwords/hi ['stopwords', 'hi']
stopwords/hr ['stopwords', 'hr']
stopwords/hu ['stopwords', 'hu']
stopwords/hy ['stopwords', 'hy']
stopwords/id ['stopwords', 'id']
stopwords/it ['stopwords', 'it']
stopwords/ja ['stopwords', 'ja']
stopwords/ko ['stopwords', 'ko']
stopwords/ku ['stopwords', 'ku']
stopwords/la ['stopwords', 'la']
stopwords/lt ['stopwords', 'lt']
stopwords/lv ['stopwords', 'lv']
stopwords/mr ['stopwords', 'mr']
stopwords/ms ['stopwords', 'ms']
stopwords/nl ['stopwords', 'nl']
stopwords/no ['stopwords', 'no']
stopwords/pl ['stopwords', 'pl']
stopwords/pt ['stopwords', 'pt']
stopwords/ro ['stopwords', 'ro']
stopwords/ru ['stopwords', 'ru']
stopwords/sk ['stopwords', 'sk']
stopwords/sl ['stopwords', 'sl']
stopwords/so ['stopwords', 'so']
stopwords/st ['stopwords', 'st']
stopwords/sv ['stopwords', 'sv']
stopwords/sw ['stopwords', 'sw']
stopwords/th ['stopwords', 'th']
stopwords/tl ['stopwords', 'tl']
stopwords/tr ['stopwords', 'tr']
stopwords/uk ['stopwords', 'uk']
stopwords/ur ['stopwords', 'ur']
stopwords/vi ['stopwords', 'vi']
stopwords/yo ['stopwords', 'yo']
stopwords/zh ['stopwords', 'zh']
stopwords/zu ['stopwords', 'zu']
[2/45] Compiling C++ object src/libzim.so.9.2.3.p/envvalue.cpp.o
[3/45] Compiling C++ object src/libzim.so.9.2.3.p/buffer_reader.cpp.o
[4/45] Compiling C++ object examples/createZimExample.p/createZimExample.cpp.o
[5/45] Compiling C++ object src/libzim.so.9.2.3.p/fileheader.cpp.o
[6/45] Compiling C++ object src/libzim.so.9.2.3.p/meson-generated_.._.._static_libzim-resources.cpp.o
[7/45] Compiling C++ object src/libzim.so.9.2.3.p/dirent.cpp.o
[8/45] Compiling C object src/libzim.so.9.2.3.p/md5.c.o
[9/45] Compiling C++ object src/libzim.so.9.2.3.p/file_compound.cpp.o
[10/45] Compiling C++ object src/libzim.so.9.2.3.p/dirent_accessor.cpp.o
[11/45] Compiling C++ object src/libzim.so.9.2.3.p/entry.cpp.o
[12/45] Compiling C++ object src/libzim.so.9.2.3.p/cluster.cpp.o
[13/45] Compiling C++ object src/libzim.so.9.2.3.p/blob.cpp.o
[14/45] Compiling C++ object src/libzim.so.9.2.3.p/buffer.cpp.o
[15/45] Compiling C++ object src/libzim.so.9.2.3.p/uuid.cpp.o
[16/45] Compiling C++ object src/libzim.so.9.2.3.p/file_reader.cpp.o
[17/45] Compiling C++ object src/libzim.so.9.2.3.p/istreamreader.cpp.o
[18/45] Compiling C++ object src/libzim.so.9.2.3.p/item.cpp.o
[19/45] Compiling C++ object src/libzim.so.9.2.3.p/compression.cpp.o
[20/45] Compiling C++ object src/libzim.so.9.2.3.p/writer_contentProvider.cpp.o
[21/45] Compiling C++ object src/libzim.so.9.2.3.p/archive.cpp.o
[22/45] Compiling C++ object src/libzim.so.9.2.3.p/writer_workers.cpp.o
[23/45] Compiling C++ object src/libzim.so.9.2.3.p/writer_dirent.cpp.o
[24/45] Compiling C++ object src/libzim.so.9.2.3.p/writer_clusterWorker.cpp.o
[25/45] Compiling C++ object src/libzim.so.9.2.3.p/writer_item.cpp.o
[26/45] Compiling C++ object src/libzim.so.9.2.3.p/tools.cpp.o
[27/45] Compiling C++ object src/libzim.so.9.2.3.p/writer_cluster.cpp.o
[28/45] Compiling C++ object src/libzim.so.9.2.3.p/writer_titleListingHandler.cpp.o
[29/45] Compiling C++ object src/libzim.so.9.2.3.p/writer_counterHandler.cpp.o
[30/45] Compiling C++ object src/libzim.so.9.2.3.p/fs_unix.cpp.o
[31/45] Compiling C++ object src/libzim.so.9.2.3.p/version.cpp.o
[32/45] Compiling C++ object src/libzim.so.9.2.3.p/fileimpl.cpp.o
[33/45] Compiling C++ object src/libzim.so.9.2.3.p/suggestion_iterator.cpp.o
[34/45] Compiling C++ object src/libzim.so.9.2.3.p/xapian_myhtmlparse.cc.o
[35/45] Compiling C++ object src/libzim.so.9.2.3.p/suggestion.cpp.o
[36/45] Compiling C++ object src/libzim.so.9.2.3.p/search_iterator.cpp.o
[37/45] Compiling C++ object src/libzim.so.9.2.3.p/writer_xapianIndexer.cpp.o
[38/45] Compiling C++ object src/libzim.so.9.2.3.p/xapian_htmlparse.cc.o
[39/45] Compiling C++ object src/libzim.so.9.2.3.p/writer_xapianWorker.cpp.o
[40/45] Compiling C++ object src/libzim.so.9.2.3.p/search.cpp.o
[41/45] Compiling C++ object src/libzim.so.9.2.3.p/writer_xapianHandler.cpp.o
[42/45] Compiling C++ object src/libzim.so.9.2.3.p/writer_creator.cpp.o
[43/45] Linking target src/libzim.so.9.2.3
FAILED: src/libzim.so.9.2.3 
g++  -o src/libzim.so.9.2.3 src/libzim.so.9.2.3.p/meson-generated_.._.._static_libzim-resources.cpp.o src/libzim.so.9.2.3.p/archive.cpp.o src/libzim.so.9.2.3.p/cluster.cpp.o src/libzim.so.9.2.3.p/buffer_reader.cpp.o src/libzim.so.9.2.3.p/dirent.cpp.o src/libzim.so.9.2.3.p/dirent_accessor.cpp.o src/libzim.so.9.2.3.p/entry.cpp.o src/libzim.so.9.2.3.p/envvalue.cpp.o src/libzim.so.9.2.3.p/fileheader.cpp.o src/libzim.so.9.2.3.p/fileimpl.cpp.o src/libzim.so.9.2.3.p/file_compound.cpp.o src/libzim.so.9.2.3.p/file_reader.cpp.o src/libzim.so.9.2.3.p/item.cpp.o src/libzim.so.9.2.3.p/blob.cpp.o src/libzim.so.9.2.3.p/buffer.cpp.o src/libzim.so.9.2.3.p/md5.c.o src/libzim.so.9.2.3.p/uuid.cpp.o src/libzim.so.9.2.3.p/tools.cpp.o src/libzim.so.9.2.3.p/compression.cpp.o src/libzim.so.9.2.3.p/istreamreader.cpp.o src/libzim.so.9.2.3.p/writer_contentProvider.cpp.o src/libzim.so.9.2.3.p/writer_creator.cpp.o src/libzim.so.9.2.3.p/writer_item.cpp.o src/libzim.so.9.2.3.p/writer_cluster.cpp.o src/libzim.so.9.2.3.p/writer_dirent.cpp.o src/libzim.so.9.2.3.p/writer_workers.cpp.o src/libzim.so.9.2.3.p/writer_clusterWorker.cpp.o src/libzim.so.9.2.3.p/writer_titleListingHandler.cpp.o src/libzim.so.9.2.3.p/writer_counterHandler.cpp.o src/libzim.so.9.2.3.p/suggestion.cpp.o src/libzim.so.9.2.3.p/suggestion_iterator.cpp.o src/libzim.so.9.2.3.p/version.cpp.o src/libzim.so.9.2.3.p/fs_unix.cpp.o src/libzim.so.9.2.3.p/search.cpp.o src/libzim.so.9.2.3.p/search_iterator.cpp.o src/libzim.so.9.2.3.p/xapian_htmlparse.cc.o src/libzim.so.9.2.3.p/xapian_myhtmlparse.cc.o src/libzim.so.9.2.3.p/writer_xapianIndexer.cpp.o src/libzim.so.9.2.3.p/writer_xapianWorker.cpp.o src/libzim.so.9.2.3.p/writer_xapianHandler.cpp.o -Wl,--as-needed -Wl,--no-undefined -shared -fPIC -Wl,-soname,libzim.so.9 -pthread -Wl,--start-group /nix/store/j3rkb3rqcss7gld04innkw8rxr29drpz-xz-5.6.4/lib/liblzma.so /nix/store/afrpj8g7i3hvvl1841apa6a7n3viv6pf-zstd-1.5.6/lib/libzstd.so /nix/store/lj6bh92x1w4fbkcm6cdjgdhblalfrnnw-xapian-1.4.27/lib/libxapian.so /nix/store/jbnm36wq89c7iws6xx6xvv75h0drv48x-icu4c-76.1/lib/libicui18n.so -Wl,--end-group
/nix/store/9g4gsby96w4cx1i338kplaap0x37apdf-binutils-2.43.1/bin/ld: src/libzim.so.9.2.3.p/tools.cpp.o: in function `zim::removeAccents(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)':
tools.cpp:(.text+0xf80): undefined reference to `ucnv_setDefaultName_76'
/nix/store/9g4gsby96w4cx1i338kplaap0x37apdf-binutils-2.43.1/bin/ld: tools.cpp:(.text+0xfb3): undefined reference to `icu_76::UnicodeString::UnicodeString(char const*)'
/nix/store/9g4gsby96w4cx1i338kplaap0x37apdf-binutils-2.43.1/bin/ld: tools.cpp:(.text+0x1046): undefined reference to `icu_76::UnicodeString::toUTF8(icu_76::ByteSink&) const'
/nix/store/9g4gsby96w4cx1i338kplaap0x37apdf-binutils-2.43.1/bin/ld: tools.cpp:(.text+0x1057): undefined reference to `icu_76::ByteSink::~ByteSink()'
/nix/store/9g4gsby96w4cx1i338kplaap0x37apdf-binutils-2.43.1/bin/ld: tools.cpp:(.text+0x105f): undefined reference to `icu_76::UnicodeString::~UnicodeString()'
/nix/store/9g4gsby96w4cx1i338kplaap0x37apdf-binutils-2.43.1/bin/ld: tools.cpp:(.text+0x10c6): undefined reference to `vtable for icu_76::UnicodeString'
/nix/store/9g4gsby96w4cx1i338kplaap0x37apdf-binutils-2.43.1/bin/ld: tools.cpp:(.text+0x113e): undefined reference to `icu_76::UnicodeString::toUTF8(icu_76::ByteSink&) const'
/nix/store/9g4gsby96w4cx1i338kplaap0x37apdf-binutils-2.43.1/bin/ld: tools.cpp:(.text+0x114f): undefined reference to `icu_76::ByteSink::~ByteSink()'
/nix/store/9g4gsby96w4cx1i338kplaap0x37apdf-binutils-2.43.1/bin/ld: tools.cpp:(.text+0x116c): undefined reference to `icu_76::UnicodeString::getChar32Limit(int) const'
/nix/store/9g4gsby96w4cx1i338kplaap0x37apdf-binutils-2.43.1/bin/ld: tools.cpp:(.text+0x11a0): undefined reference to `icu_76::UnicodeString::doReplace(int, int, icu_76::UnicodeString const&, int, int)'
/nix/store/9g4gsby96w4cx1i338kplaap0x37apdf-binutils-2.43.1/bin/ld: tools.cpp:(.text+0x11e4): undefined reference to `icu_76::UnicodeString::~UnicodeString()'
/nix/store/9g4gsby96w4cx1i338kplaap0x37apdf-binutils-2.43.1/bin/ld: tools.cpp:(.text+0x1200): undefined reference to `icu_76::UnicodeString::UnicodeString(char const*)'
/nix/store/9g4gsby96w4cx1i338kplaap0x37apdf-binutils-2.43.1/bin/ld: tools.cpp:(.text+0x1242): undefined reference to `icu_76::UnicodeString::~UnicodeString()'
/nix/store/9g4gsby96w4cx1i338kplaap0x37apdf-binutils-2.43.1/bin/ld: src/libzim.so.9.2.3.p/tools.cpp.o: in function `zim::setICUDataDirectory(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&)':
tools.cpp:(.text+0xde4): undefined reference to `u_setDataDirectory_76'
/nix/store/9g4gsby96w4cx1i338kplaap0x37apdf-binutils-2.43.1/bin/ld: src/libzim.so.9.2.3.p/tools.cpp.o: in function `icu_76::StringByteSink<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > >::~StringByteSink()':
tools.cpp:(.text._ZN6icu_7614StringByteSinkINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED2Ev[_ZN6icu_7614StringByteSinkINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED5Ev]+0xf): undefined reference to `icu_76::ByteSink::~ByteSink()'
/nix/store/9g4gsby96w4cx1i338kplaap0x37apdf-binutils-2.43.1/bin/ld: src/libzim.so.9.2.3.p/tools.cpp.o: in function `icu_76::StringByteSink<std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > >::~StringByteSink()':
tools.cpp:(.text._ZN6icu_7614StringByteSinkINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED0Ev[_ZN6icu_7614StringByteSinkINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED5Ev]+0x13): undefined reference to `icu_76::ByteSink::~ByteSink()'
/nix/store/9g4gsby96w4cx1i338kplaap0x37apdf-binutils-2.43.1/bin/ld: tools.cpp:(.text._ZN6icu_7614StringByteSinkINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED0Ev[_ZN6icu_7614StringByteSinkINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEED5Ev]+0x1c): undefined reference to `icu_76::UMemory::operator delete(void*)'
/nix/store/9g4gsby96w4cx1i338kplaap0x37apdf-binutils-2.43.1/bin/ld: src/libzim.so.9.2.3.p/tools.cpp.o: in function `zim::removeAccents(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&) [clone .cold]':
tools.cpp:(.text.unlikely+0x1cf): undefined reference to `icu_76::ByteSink::~ByteSink()'
/nix/store/9g4gsby96w4cx1i338kplaap0x37apdf-binutils-2.43.1/bin/ld: tools.cpp:(.text.unlikely+0x1df): undefined reference to `icu_76::UnicodeString::~UnicodeString()'
/nix/store/9g4gsby96w4cx1i338kplaap0x37apdf-binutils-2.43.1/bin/ld: tools.cpp:(.text.unlikely+0x202): undefined reference to `icu_76::UnicodeString::~UnicodeString()'
/nix/store/9g4gsby96w4cx1i338kplaap0x37apdf-binutils-2.43.1/bin/ld: tools.cpp:(.text.unlikely+0x234): undefined reference to `icu_76::ByteSink::~ByteSink()'
/nix/store/9g4gsby96w4cx1i338kplaap0x37apdf-binutils-2.43.1/bin/ld: tools.cpp:(.text.unlikely+0x23c): undefined reference to `icu_76::UnicodeString::~UnicodeString()'
/nix/store/9g4gsby96w4cx1i338kplaap0x37apdf-binutils-2.43.1/bin/ld: tools.cpp:(.text.unlikely+0x24f): undefined reference to `icu_76::ByteSink::~ByteSink()'
/nix/store/9g4gsby96w4cx1i338kplaap0x37apdf-binutils-2.43.1/bin/ld: tools.cpp:(.text.unlikely+0x26a): undefined reference to `icu_76::ByteSink::~ByteSink()'
/nix/store/9g4gsby96w4cx1i338kplaap0x37apdf-binutils-2.43.1/bin/ld: src/libzim.so.9.2.3.p/tools.cpp.o:(.data.rel.ro._ZTIN6icu_7614StringByteSinkINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEE[_ZTIN6icu_7614StringByteSinkINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEE]+0x10): undefined reference to `typeinfo for icu_76::ByteSink'
/nix/store/9g4gsby96w4cx1i338kplaap0x37apdf-binutils-2.43.1/bin/ld: src/libzim.so.9.2.3.p/tools.cpp.o:(.data.rel.ro._ZTVN6icu_7614StringByteSinkINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEE[_ZTVN6icu_7614StringByteSinkINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEE]+0x28): undefined reference to `icu_76::ByteSink::GetAppendBuffer(int, int, char*, int, int*)'
/nix/store/9g4gsby96w4cx1i338kplaap0x37apdf-binutils-2.43.1/bin/ld: src/libzim.so.9.2.3.p/tools.cpp.o:(.data.rel.ro._ZTVN6icu_7614StringByteSinkINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEE[_ZTVN6icu_7614StringByteSinkINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEEE]+0x30): undefined reference to `icu_76::ByteSink::Flush()'
/nix/store/9g4gsby96w4cx1i338kplaap0x37apdf-binutils-2.43.1/bin/ld: src/libzim.so.9.2.3.p/suggestion.cpp.o: in function `zim::SuggestionDataBase::initXapianDb()':
suggestion.cpp:(.text+0x3aab): undefined reference to `icu_76::Locale::Locale(char const*, char const*, char const*, char const*)'
/nix/store/9g4gsby96w4cx1i338kplaap0x37apdf-binutils-2.43.1/bin/ld: suggestion.cpp:(.text+0x3b5e): undefined reference to `icu_76::Locale::~Locale()'
/nix/store/9g4gsby96w4cx1i338kplaap0x37apdf-binutils-2.43.1/bin/ld: src/libzim.so.9.2.3.p/suggestion.cpp.o: in function `zim::SuggestionDataBase::initXapianDb() [clone .cold]':
suggestion.cpp:(.text.unlikely+0x708): undefined reference to `icu_76::Locale::~Locale()'
/nix/store/9g4gsby96w4cx1i338kplaap0x37apdf-binutils-2.43.1/bin/ld: src/libzim.so.9.2.3.p/search.cpp.o: in function `zim::InternalDataBase::InternalDataBase(std::vector<zim::Archive, std::allocator<zim::Archive> > const&, bool)':
search.cpp:(.text+0x2666): undefined reference to `icu_76::Locale::Locale(char const*, char const*, char const*, char const*)'
/nix/store/9g4gsby96w4cx1i338kplaap0x37apdf-binutils-2.43.1/bin/ld: search.cpp:(.text+0x272f): undefined reference to `icu_76::Locale::~Locale()'
/nix/store/9g4gsby96w4cx1i338kplaap0x37apdf-binutils-2.43.1/bin/ld: src/libzim.so.9.2.3.p/search.cpp.o: in function `zim::InternalDataBase::InternalDataBase(std::vector<zim::Archive, std::allocator<zim::Archive> > const&, bool) [clone .cold]':
search.cpp:(.text.unlikely+0x82a): undefined reference to `icu_76::Locale::~Locale()'
/nix/store/9g4gsby96w4cx1i338kplaap0x37apdf-binutils-2.43.1/bin/ld: src/libzim.so.9.2.3.p/writer_xapianIndexer.cpp.o: in function `zim::writer::XapianIndexer::XapianIndexer(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, zim::writer::IndexingMode, bool)':
xapianIndexer.cpp:(.text+0xb38): undefined reference to `icu_76::Locale::Locale(char const*, char const*, char const*, char const*)'
/nix/store/9g4gsby96w4cx1i338kplaap0x37apdf-binutils-2.43.1/bin/ld: xapianIndexer.cpp:(.text+0x123e): undefined reference to `icu_76::Locale::~Locale()'
/nix/store/9g4gsby96w4cx1i338kplaap0x37apdf-binutils-2.43.1/bin/ld: src/libzim.so.9.2.3.p/writer_xapianIndexer.cpp.o: in function `zim::writer::XapianIndexer::XapianIndexer(std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocator<char> > const&, zim::writer::IndexingMode, bool) [clone .cold]':
xapianIndexer.cpp:(.text.unlikely+0x226): undefined reference to `icu_76::Locale::~Locale()'
collect2: error: ld returned 1 exit status
ninja: build stopped: subcommand failed.
```
### Additional context

Failed as dependency for `kiwix` package install

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.14, NixOS, 24.11 (Vicuna), 24.11.20250219.36864ed`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(khoerr): `"home-manager-22.11.tar.gz"`
 - nixpkgs: `/nix/store/snhf9248vvhvaz8sfjsn9n1h2wlhv4f8-source`

### Notify maintainers

@fabaff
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
GitHub: https://github.com/NixOS/nixpkgs/issues/385351
