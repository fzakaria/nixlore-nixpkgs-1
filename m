From: "mmarsalko" <mmarsalko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: poptracker: Fails to install on linux-x86_64
Date: Mon, 05 May 2025 00:52:07 +0000
Message-ID: <404251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404251
X-GitHub-Login: mmarsalko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Seems to fail looking for Xlib.h. Full log attached

### Steps to reproduce

1) add poptracker to your packages list
2) `sudo nixos-rebuild switch`

### Expected behaviour

poptracker should install normally

### Screenshots

_No response_

### Relevant log output
```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/95nyxrrzz05g6hy05nzydpifmimimnqj-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/5vv7jyi7wyhgykd86njmak8cz7fwn7ph-assets-path.diff
patching file src/poptracker.cpp
Hunk #1 succeeded at 231 with fuzz 2 (offset 14 lines).
substituteStream() in derivation poptracker-0.30.1: WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}. (file 'src/poptracker.cpp')
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j16 SHELL=/nix/store/9nw8b61s8lfdn8fkabxhbz0s775gjhbr-bash-5.2p37/bin/bash native CONF=RELEASE VERSION=v0.30.1
Version v0.30.1
using CC=gcc
using CPP=gcc -E
using CXX=g++
using AR=ar
using std::filesystem
mkdir -p build/linux-x86_64
mkdir -p build/linux-x86_64/src/
mkdir -p build/linux-x86_64/src/ap/
mkdir -p build/linux-x86_64/src/core/
mkdir -p build/linux-x86_64/src/http/
mkdir -p build/linux-x86_64/src/luaconnector/
mkdir -p build/linux-x86_64/src/luasandbox/
mkdir -p build/linux-x86_64/src/packmanager/
mkdir -p build/linux-x86_64/src/uat/
mkdir -p build/linux-x86_64/src/ui/
mkdir -p build/linux-x86_64/src/uilib/
mkdir -p build/linux-x86_64/src/usb2snes/
mkdir -p build/linux-x86_64/test/core/
mkdir -p build/linux-x86_64/test/jsonutil/
mkdir -p build/linux-x86_64/test/lib/
mkdir -p build/linux-x86_64/lib
g++ -std=c++1z -Ilib -Ilib/lua -Ilib/asio/include -DASIO_STANDALONE -Ilib/miniz -Ilib/json/include -Ilib/valijson/include -Ilib/tinyfiledialogs -Ilib/wswrap/include  -Wno-deprecated-declarations -O2 -s -ffunction-sections -fdata-sections -DNDEBUG -flto=8 -pthread -DLUA_CPP `sdl2-config --cflags` -c src/app.cpp -o build/linux-x86_64/src/app.o
g++ -std=c++1z -Ilib -Ilib/lua -Ilib/asio/include -DASIO_STANDALONE -Ilib/miniz -Ilib/json/include -Ilib/valijson/include -Ilib/tinyfiledialogs -Ilib/wswrap/include  -Wno-deprecated-declarations -O2 -s -ffunction-sections -fdata-sections -DNDEBUG -flto=8 -pthread -DLUA_CPP `sdl2-config --cflags` -c src/main.cpp -o build/linux-x86_64/src/main.o
g++ -std=c++1z -Ilib -Ilib/lua -Ilib/asio/include -DASIO_STANDALONE -Ilib/miniz -Ilib/json/include -Ilib/valijson/include -Ilib/tinyfiledialogs -Ilib/wswrap/include  -Wno-deprecated-declarations -O2 -s -ffunction-sections -fdata-sections -DNDEBUG -flto=8 -pthread -DLUA_CPP `sdl2-config --cflags` -c src/poptracker.cpp -o build/linux-x86_64/src/poptracker.o
g++ -std=c++1z -Ilib -Ilib/lua -Ilib/asio/include -DASIO_STANDALONE -Ilib/miniz -Ilib/json/include -Ilib/valijson/include -Ilib/tinyfiledialogs -Ilib/wswrap/include  -Wno-deprecated-declarations -O2 -s -ffunction-sections -fdata-sections -DNDEBUG -flto=8 -pthread -DLUA_CPP `sdl2-config --cflags` -c src/uilib/button.cpp -o build/linux-x86_64/src/uilib/button.o
g++ -std=c++1z -Ilib -Ilib/lua -Ilib/asio/include -DASIO_STANDALONE -Ilib/miniz -Ilib/json/include -Ilib/valijson/include -Ilib/tinyfiledialogs -Ilib/wswrap/include  -Wno-deprecated-declarations -O2 -s -ffunction-sections -fdata-sections -DNDEBUG -flto=8 -pthread -DLUA_CPP `sdl2-config --cflags` -c src/uilib/dlg.cpp -o build/linux-x86_64/src/uilib/dlg.o
g++ -std=c++1z -Ilib -Ilib/lua -Ilib/asio/include -DASIO_STANDALONE -Ilib/miniz -Ilib/json/include -Ilib/valijson/include -Ilib/tinyfiledialogs -Ilib/wswrap/include  -Wno-deprecated-declarations -O2 -s -ffunction-sections -fdata-sections -DNDEBUG -flto=8 -pthread -DLUA_CPP `sdl2-config --cflags` -c src/uilib/dock.cpp -o build/linux-x86_64/src/uilib/dock.o
g++ -std=c++1z -Ilib -Ilib/lua -Ilib/asio/include -DASIO_STANDALONE -Ilib/miniz -Ilib/json/include -Ilib/valijson/include -Ilib/tinyfiledialogs -Ilib/wswrap/include  -Wno-deprecated-declarations -O2 -s -ffunction-sections -fdata-sections -DNDEBUG -flto=8 -pthread -DLUA_CPP `sdl2-config --cflags` -c src/uilib/drawhelper.cpp -o build/linux-x86_64/src/uilib/drawhelper.o
cp -R lib/lua build/linux-x86_64/lib/
g++ -std=c++1z -Ilib -Ilib/lua -Ilib/asio/include -DASIO_STANDALONE -Ilib/miniz -Ilib/json/include -Ilib/valijson/include -Ilib/tinyfiledialogs -Ilib/wswrap/include  -Wno-deprecated-declarations -O2 -s -ffunction-sections -fdata-sections -DNDEBUG -flto=8 -pthread -DLUA_CPP `sdl2-config --cflags` -c src/uilib/fontstore.cpp -o build/linux-x86_64/src/uilib/fontstore.o
g++ -std=c++1z -Ilib -Ilib/lua -Ilib/asio/include -DASIO_STANDALONE -Ilib/miniz -Ilib/json/include -Ilib/valijson/include -Ilib/tinyfiledialogs -Ilib/wswrap/include  -Wno-deprecated-declarations -O2 -s -ffunction-sections -fdata-sections -DNDEBUG -flto=8 -pthread -DLUA_CPP `sdl2-config --cflags` -c src/uilib/group.cpp -o build/linux-x86_64/src/uilib/group.o
g++ -std=c++1z -Ilib -Ilib/lua -Ilib/asio/include -DASIO_STANDALONE -Ilib/miniz -Ilib/json/include -Ilib/valijson/include -Ilib/tinyfiledialogs -Ilib/wswrap/include  -Wno-deprecated-declarations -O2 -s -ffunction-sections -fdata-sections -DNDEBUG -flto=8 -pthread -DLUA_CPP `sdl2-config --cflags` -c src/uilib/image.cpp -o build/linux-x86_64/src/uilib/image.o
g++ -std=c++1z -Ilib -Ilib/lua -Ilib/asio/include -DASIO_STANDALONE -Ilib/miniz -Ilib/json/include -Ilib/valijson/include -Ilib/tinyfiledialogs -Ilib/wswrap/include  -Wno-deprecated-declarations -O2 -s -ffunction-sections -fdata-sections -DNDEBUG -flto=8 -pthread -DLUA_CPP `sdl2-config --cflags` -c src/uilib/imagebutton.cpp -o build/linux-x86_64/src/uilib/imagebutton.o
g++ -std=c++1z -Ilib -Ilib/lua -Ilib/asio/include -DASIO_STANDALONE -Ilib/miniz -Ilib/json/include -Ilib/valijson/include -Ilib/tinyfiledialogs -Ilib/wswrap/include  -Wno-deprecated-declarations -O2 -s -ffunction-sections -fdata-sections -DNDEBUG -flto=8 -pthread -DLUA_CPP `sdl2-config --cflags` -c src/uilib/imagefilter.cpp -o build/linux-x86_64/src/uilib/imagefilter.o
g++ -std=c++1z -Ilib -Ilib/lua -Ilib/asio/include -DASIO_STANDALONE -Ilib/miniz -Ilib/json/include -Ilib/valijson/include -Ilib/tinyfiledialogs -Ilib/wswrap/include  -Wno-deprecated-declarations -O2 -s -ffunction-sections -fdata-sections -DNDEBUG -flto=8 -pthread -DLUA_CPP `sdl2-config --cflags` -c src/uilib/label.cpp -o build/linux-x86_64/src/uilib/label.o
g++ -std=c++1z -Ilib -Ilib/lua -Ilib/asio/include -DASIO_STANDALONE -Ilib/miniz -Ilib/json/include -Ilib/valijson/include -Ilib/tinyfiledialogs -Ilib/wswrap/include  -Wno-deprecated-declarations -O2 -s -ffunction-sections -fdata-sections -DNDEBUG -flto=8 -pthread -DLUA_CPP `sdl2-config --cflags` -c src/uilib/progressbar.cpp -o build/linux-x86_64/src/uilib/progressbar.o
g++ -std=c++1z -Ilib -Ilib/lua -Ilib/asio/include -DASIO_STANDALONE -Ilib/miniz -Ilib/json/include -Ilib/valijson/include -Ilib/tinyfiledialogs -Ilib/wswrap/include  -Wno-deprecated-declarations -O2 -s -ffunction-sections -fdata-sections -DNDEBUG -flto=8 -pthread -DLUA_CPP `sdl2-config --cflags` -c src/uilib/tabs.cpp -o build/linux-x86_64/src/uilib/tabs.o
(cd build/linux-x86_64/lib/lua && make -f makefile a CC=g++ AR="ar rc" CFLAGS="-Wall -D_REENTRANT   -DLUA_USE_READLINE -DLUA_USE_LINUX" MYCFLAGS="" MYLIBS="")
make[1]: Entering directory '/build/source/build/linux-x86_64/lib/lua'
g++ -Wall -D_REENTRANT   -DLUA_USE_READLINE -DLUA_USE_LINUX   -c -o lapi.o lapi.c
g++ -Wall -D_REENTRANT   -DLUA_USE_READLINE -DLUA_USE_LINUX   -c -o lcode.o lcode.c
g++ -std=c++1z -Ilib -Ilib/lua -Ilib/asio/include -DASIO_STANDALONE -Ilib/miniz -Ilib/json/include -Ilib/valijson/include -Ilib/tinyfiledialogs -Ilib/wswrap/include  -Wno-deprecated-declarations -O2 -s -ffunction-sections -fdata-sections -DNDEBUG -flto=8 -pthread -DLUA_CPP `sdl2-config --cflags` -c src/uilib/timer.cpp -o build/linux-x86_64/src/uilib/timer.o
g++ -std=c++1z -Ilib -Ilib/lua -Ilib/asio/include -DASIO_STANDALONE -Ilib/miniz -Ilib/json/include -Ilib/valijson/include -Ilib/tinyfiledialogs -Ilib/wswrap/include  -Wno-deprecated-declarations -O2 -s -ffunction-sections -fdata-sections -DNDEBUG -flto=8 -pthread -DLUA_CPP `sdl2-config --cflags` -c src/uilib/tooltip.cpp -o build/linux-x86_64/src/uilib/tooltip.o
g++ -Wall -D_REENTRANT   -DLUA_USE_READLINE -DLUA_USE_LINUX   -c -o lctype.o lctype.c
g++ -Wall -D_REENTRANT   -DLUA_USE_READLINE -DLUA_USE_LINUX   -c -o ldebug.o ldebug.c
g++ -Wall -D_REENTRANT   -DLUA_USE_READLINE -DLUA_USE_LINUX   -c -o ldo.o ldo.c
g++ -Wall -D_REENTRANT   -DLUA_USE_READLINE -DLUA_USE_LINUX   -c -o ldump.o ldump.c
g++ -std=c++1z -Ilib -Ilib/lua -Ilib/asio/include -DASIO_STANDALONE -Ilib/miniz -Ilib/json/include -Ilib/valijson/include -Ilib/tinyfiledialogs -Ilib/wswrap/include  -Wno-deprecated-declarations -O2 -s -ffunction-sections -fdata-sections -DNDEBUG -flto=8 -pthread -DLUA_CPP `sdl2-config --cflags` -c src/uilib/ui.cpp -o build/linux-x86_64/src/uilib/ui.o
g++ -std=c++1z -Ilib -Ilib/lua -Ilib/asio/include -DASIO_STANDALONE -Ilib/miniz -Ilib/json/include -Ilib/valijson/include -Ilib/tinyfiledialogs -Ilib/wswrap/include  -Wno-deprecated-declarations -O2 -s -ffunction-sections -fdata-sections -DNDEBUG -flto=8 -pthread -DLUA_CPP `sdl2-config --cflags` -c src/uilib/widget.cpp -o build/linux-x86_64/src/uilib/widget.o
g++ -Wall -D_REENTRANT   -DLUA_USE_READLINE -DLUA_USE_LINUX   -c -o lfunc.o lfunc.c
g++ -std=c++1z -Ilib -Ilib/lua -Ilib/asio/include -DASIO_STANDALONE -Ilib/miniz -Ilib/json/include -Ilib/valijson/include -Ilib/tinyfiledialogs -Ilib/wswrap/include  -Wno-deprecated-declarations -O2 -s -ffunction-sections -fdata-sections -DNDEBUG -flto=8 -pthread -DLUA_CPP `sdl2-config --cflags` -c src/uilib/window.cpp -o build/linux-x86_64/src/uilib/window.o
g++ -Wall -D_REENTRANT   -DLUA_USE_READLINE -DLUA_USE_LINUX   -c -o lgc.o lgc.c
g++ -Wall -D_REENTRANT   -DLUA_USE_READLINE -DLUA_USE_LINUX   -c -o llex.o llex.c
g++ -Wall -D_REENTRANT   -DLUA_USE_READLINE -DLUA_USE_LINUX   -c -o lmem.o lmem.c
g++ -std=c++1z -Ilib -Ilib/lua -Ilib/asio/include -DASIO_STANDALONE -Ilib/miniz -Ilib/json/include -Ilib/valijson/include -Ilib/tinyfiledialogs -Ilib/wswrap/include  -Wno-deprecated-declarations -O2 -s -ffunction-sections -fdata-sections -DNDEBUG -flto=8 -pthread -DLUA_CPP `sdl2-config --cflags` -c src/ui/broadcastwindow.cpp -o build/linux-x86_64/src/ui/broadcastwindow.o
g++ -std=c++1z -Ilib -Ilib/lua -Ilib/asio/include -DASIO_STANDALONE -Ilib/miniz -Ilib/json/include -Ilib/valijson/include -Ilib/tinyfiledialogs -Ilib/wswrap/include  -Wno-deprecated-declarations -O2 -s -ffunction-sections -fdata-sections -DNDEBUG -flto=8 -pthread -DLUA_CPP `sdl2-config --cflags` -c src/ui/defaulttrackerwindow.cpp -o build/linux-x86_64/src/ui/defaulttrackerwindow.o
g++ -Wall -D_REENTRANT   -DLUA_USE_READLINE -DLUA_USE_LINUX   -c -o lobject.o lobject.c
g++ -std=c++1z -Ilib -Ilib/lua -Ilib/asio/include -DASIO_STANDALONE -Ilib/miniz -Ilib/json/include -Ilib/valijson/include -Ilib/tinyfiledialogs -Ilib/wswrap/include  -Wno-deprecated-declarations -O2 -s -ffunction-sections -fdata-sections -DNDEBUG -flto=8 -pthread -DLUA_CPP `sdl2-config --cflags` -c src/ui/item.cpp -o build/linux-x86_64/src/ui/item.o
g++ -Wall -D_REENTRANT   -DLUA_USE_READLINE -DLUA_USE_LINUX   -c -o lopcodes.o lopcodes.c
g++ -Wall -D_REENTRANT   -DLUA_USE_READLINE -DLUA_USE_LINUX   -c -o lparser.o lparser.c
In file included from [01m[Ksrc/uilib/window.cpp:5[m[K:
[01m[K/nix/store/vjrb1ayf85l4b7xr21fi9kkdgxrk4fnc-sdl2-compat-2.32.52-dev/include/SDL2/SDL_syswm.h:68:10:[m[K [01;31m[Kfatal error: [m[KX11/Xlib.h: No such file or directory
   68 | #include [01;31m[K<X11/Xlib.h>[m[K
      |          [01;31m[K^~~~~~~~~~~~[m[K
compilation terminated.
make: *** [Makefile:434: build/linux-x86_64/src/uilib/window.o] Error 1
make: *** Waiting for unfinished jobs....
g++ -Wall -D_REENTRANT   -DLUA_USE_READLINE -DLUA_USE_LINUX   -c -o lstate.o lstate.c
g++ -Wall -D_REENTRANT   -DLUA_USE_READLINE -DLUA_USE_LINUX   -c -o lstring.o lstring.c
g++ -Wall -D_REENTRANT   -DLUA_USE_READLINE -DLUA_USE_LINUX   -c -o ltable.o ltable.c
g++ -Wall -D_REENTRANT   -DLUA_USE_READLINE -DLUA_USE_LINUX   -c -o ltm.o ltm.c
g++ -Wall -D_REENTRANT   -DLUA_USE_READLINE -DLUA_USE_LINUX   -c -o lundump.o lundump.c
g++ -Wall -D_REENTRANT   -DLUA_USE_READLINE -DLUA_USE_LINUX   -c -o lvm.o lvm.c
g++ -Wall -D_REENTRANT   -DLUA_USE_READLINE -DLUA_USE_LINUX   -c -o lzio.o lzio.c
g++ -Wall -D_REENTRANT   -DLUA_USE_READLINE -DLUA_USE_LINUX   -c -o ltests.o ltests.c
g++ -Wall -D_REENTRANT   -DLUA_USE_READLINE -DLUA_USE_LINUX   -c -o lauxlib.o lauxlib.c
g++ -Wall -D_REENTRANT   -DLUA_USE_READLINE -DLUA_USE_LINUX   -c -o lbaselib.o lbaselib.c
g++ -Wall -D_REENTRANT   -DLUA_USE_READLINE -DLUA_USE_LINUX   -c -o ldblib.o ldblib.c
g++ -Wall -D_REENTRANT   -DLUA_USE_READLINE -DLUA_USE_LINUX   -c -o liolib.o liolib.c
g++ -Wall -D_REENTRANT   -DLUA_USE_READLINE -DLUA_USE_LINUX   -c -o lmathlib.o lmathlib.c
g++ -Wall -D_REENTRANT   -DLUA_USE_READLINE -DLUA_USE_LINUX   -c -o loslib.o loslib.c
g++ -Wall -D_REENTRANT   -DLUA_USE_READLINE -DLUA_USE_LINUX   -c -o ltablib.o ltablib.c
g++ -Wall -D_REENTRANT   -DLUA_USE_READLINE -DLUA_USE_LINUX   -c -o lstrlib.o lstrlib.c
g++ -Wall -D_REENTRANT   -DLUA_USE_READLINE -DLUA_USE_LINUX   -c -o lutf8lib.o lutf8lib.c
g++ -Wall -D_REENTRANT   -DLUA_USE_READLINE -DLUA_USE_LINUX   -c -o loadlib.o loadlib.c
g++ -Wall -D_REENTRANT   -DLUA_USE_READLINE -DLUA_USE_LINUX   -c -o lcorolib.o lcorolib.c
g++ -Wall -D_REENTRANT   -DLUA_USE_READLINE -DLUA_USE_LINUX   -c -o linit.o linit.c
ar rc liblua.a lapi.o lcode.o lctype.o ldebug.o ldo.o ldump.o lfunc.o lgc.o llex.o lmem.o lobject.o lopcodes.o lparser.o lstate.o lstring.o ltable.o ltm.o lundump.o lvm.o lzio.o ltests.o lauxlib.o lbaselib.o ldblib.o liolib.o lmathlib.o loslib.o ltablib.o lstrlib.o lutf8lib.o loadlib.o lcorolib.o linit.o
ranlib liblua.a
make[1]: Leaving directory '/build/source/build/linux-x86_64/lib/lua'
mv build/linux-x86_64/lib/lua/liblua.a build/linux-x86_64/liblua.a
rm -rf build/linux-x86_64/lib/lua
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.3, NixOS, 25.05 (Warbler), 25.05.20250423.8a2f738`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/2ab9ljvsgkmn3zizflwf61207a23q6q1-source`

### Notify maintainers

@pyrox0 @freyacodes

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/404251
