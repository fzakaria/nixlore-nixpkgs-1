From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsidplayfp: 2.12.0 -> 2.13.0
Date: Sat, 19 Apr 2025 10:56:44 +0000
Message-ID: <398680.r2779938099@nixpkgs.nixlore.dev>
In-Reply-To: <398680@nixpkgs.nixlore.dev>
References: <398680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398680#pullrequestreview-2779938099
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 398680`

---
### `aarch64-linux`

  :x: 5 packages failed to build:

- audacious
- audacious-plugins
- gjay
- qmmp
- qmplay2 (qmplay2-qt6)

  :white_check_mark: 4 packages built:

- libsidplayfp
- libsidplayfp.doc
- qmplay2-qt5
- sidplayfp

---

Failures look unrelated:

  qmpp
```
In file included from /nix/store/pcscavz7zkvsfqpfgx26gbak4c4m8xar-game-music-emu-0.6.3/include/gme/gme.h:7,
                 from /build/qmmp-2.1.8/src/plugins/Input/gme/gmehelper.h:26,
                 from /build/qmmp-2.1.8/src/plugins/Input/gme/decodergmefactory.cpp:24:
/nix/store/j1pkvfg3a74v2q60qjwgjcmjbvj9s2k8-qtbase-6.9.0/include/QtCore/qiodevice.h:90:44: error: 'byte_' is not a member of 'std'; did you mean 'byte'?
   90 |     QByteArrayView readLineInto(QSpan<std::byte> buffer);
      |                                            ^~~~
```
At `/nix/store/pcscavz7zkvsfqpfgx26gbak4c4m8xar-game-music-emu-0.6.3/include/gme/gme.h:7`:
```c
#include "blargg_source.h"
```
At `/nix/store/pcscavz7zkvsfqpfgx26gbak4c4m8xar-game-music-emu-0.6.3/include/gme/blargg_source.h:60`:
```c
/* TODO: good idea? bad idea? */
#undef byte
#define byte byte_
typedef unsigned char byte;
```
Turns out: bad idea! :melting_face:

  qmplay2-qt6
```
FAILED: src/qmvk/CMakeFiles/QmVk.dir/AbstractInstance.cpp.o 
/nix/store/rpxlridr3yn6mbmd34r0bya9qv91b79s-gcc-wrapper-14.2.1.20250322/bin/g++ -DNOMINMAX -DQMVK_WAIT_TIMEOUT_MS=2500 -DQT_USE_QSTRINGBUILDER -DQ_ENTER_EVENT=QEnterEvent -DUSE_OPENGL -DUSE_VULKAN -DUSE_YOUTUBEDL 
-DVK_NO_PROTOTYPES -DVULKAN_HPP_NO_STRUCT_SETTERS -DVULKAN_HPP_TYPESAFE_CONVERSION -D__STDC_CONSTANT_MACROS -D__STDC_LIMIT_MACROS -I/build/source/build/src/qmvk/QmVk_autogen/include -I/build/source/src/qmplay2/vul
kan/headers/include -Wall -Wno-deprecated-declarations  -g0 -fvisibility=hidden -fvisibility-inlines-hidden -O3 -DNDEBUG -std=gnu++17 -fPIC -MD -MT src/qmvk/CMakeFiles/QmVk.dir/AbstractInstance.cpp.o -MF src/qmvk/
CMakeFiles/QmVk.dir/AbstractInstance.cpp.o.d -o src/qmvk/CMakeFiles/QmVk.dir/AbstractInstance.cpp.o -c /build/source/src/qmvk/AbstractInstance.cpp
In file included from /build/source/src/qmvk/AbstractInstance.cpp:7:
/build/source/src/qmvk/AbstractInstance.hpp:32:22: error: 'DispatchLoaderDynamic' in namespace 'vk' does not name a type
   32 |     static const vk::DispatchLoaderDynamic &getDispatchLoaderDynamic();
      |                      ^~~~~~~~~~~~~~~~~~~~~
/build/source/src/qmvk/AbstractInstance.cpp:10:5: error: 'DispatchLoaderDynamic' in namespace 'vk' does not name a type
   10 | vk::DispatchLoaderDynamic vk::defaultDispatchLoaderDynamic;
      |     ^~~~~~~~~~~~~~~~~~~~~
/build/source/src/qmvk/AbstractInstance.cpp: In static member function 'static void (* (* QmVk::AbstractInstance::loadVulkanLibrary(const std::string&))(VkInstance, const char*))()':
/build/source/src/qmvk/AbstractInstance.cpp:16:27: error: 'DynamicLoader' is not a member of 'vk'; did you mean 'DynamicState'?
   16 |     static unique_ptr<vk::DynamicLoader> g_dyld;
      |                           ^~~~~~~~~~~~~
      |                           DynamicState
/build/source/src/qmvk/AbstractInstance.cpp:16:40: error: template argument 1 is invalid
   16 |     static unique_ptr<vk::DynamicLoader> g_dyld;
      |                                        ^
/build/source/src/qmvk/AbstractInstance.cpp:16:40: error: template argument 2 is invalid
/build/source/src/qmvk/AbstractInstance.cpp:18:12: error: request for member 'reset' in 'g_dyld', which is of non-class type 'int'
   18 |     g_dyld.reset();
      |            ^~~~~
/build/source/src/qmvk/AbstractInstance.cpp:22:34: error: 'DynamicLoader' is not a member of 'vk'; did you mean 'DynamicState'?
   22 |         g_dyld = make_unique<vk::DynamicLoader>(vulkanLibrary);
      |                                  ^~~~~~~~~~~~~
      |                                  DynamicState
/build/source/src/qmvk/AbstractInstance.cpp:22:48: error: no matching function for call to 'make_unique<<expression error> >(const std::string&)'
   22 |         g_dyld = make_unique<vk::DynamicLoader>(vulkanLibrary);
      |                  ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~
```
`libsidplay` shouldn't affect Vulkan stuff.

The rest are propagated failures. In the case of `audacious*`, `vgmstream` is FTBFS:

  vgmstream
```
[ 98%] Linking C static library libvgmstream.a
[ 98%] Built target libvgmstream
[ 98%] Built target ATRAC9_MAKE
checking for a BSD-compatible install... /nix/store/zfwaliz66856jv0dm10b2miy1krnx5p7-coreutils-9.6/bin/install -c
checking whether build environment is sane... yes
checking for a thread-safe mkdir -p... /nix/store/zfwaliz66856jv0dm10b2miy1krnx5p7-coreutils-9.6/bin/mkdir -p
checking for gawk... gawk
checking whether make sets $(MAKE)... yes
checking whether to enable maintainer-specific portions of Makefiles... no
checking build system type... /nix/store/8rj1wz5k781zj2zf1pnvm4ar75gq008l-source/config.guess: unable to guess system type

This script, last modified 2008-01-23, has failed to recognize
the operating system you are using. It is advised that you
download the most up to date version of the config scripts from

  http://git.savannah.gnu.org/gitweb/?p=config.git;a=blob_plain;f=config.guess;hb=HEAD
and
  http://git.savannah.gnu.org/gitweb/?p=config.git;a=blob_plain;f=config.sub;hb=HEAD

If the version you run (/nix/store/8rj1wz5k781zj2zf1pnvm4ar75gq008l-source/config.guess) is already up to date, please
send the following data and any information you think might be
pertinent to <config-patches@gnu.org> in order to provide the needed
information to handle your system.

config.guess timestamp = 2008-01-23

uname -m = aarch64
uname -r = 6.6.51
uname -s = Linux
uname -v = #1-NixOS SMP Tue Jan  1 00:00:00 UTC 1980

/usr/bin/uname -p = 
/bin/uname -X     = 

hostinfo               = 
/bin/universe          = 
/usr/bin/arch -k       = 
/bin/arch              = 
/usr/bin/oslevel       = 
/usr/convex/getsysinfo = 

UNAME_MACHINE = aarch64
UNAME_RELEASE = 6.6.51
UNAME_SYSTEM  = Linux
UNAME_VERSION = #1-NixOS SMP Tue Jan  1 00:00:00 UTC 1980
configure: error: cannot guess build type; you must specify one
make[2]: *** [CMakeFiles/CELT_0061_CONFIGURE.dir/build.make:70: CMakeFiles/CELT_0061_CONFIGURE] Error 1
```

Reviewed-by: OPNA2608 <OPNA2608@users.noreply.github.com>
