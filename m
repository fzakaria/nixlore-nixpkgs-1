From: "Masrkai" <Masrkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: flutter: clang++ is not able to compile a simple test program.
Date: Mon, 30 Jun 2025 11:55:03 +0000
Message-ID: <421223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421223
X-GitHub-Login: Masrkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

flutter pkg uses cmake building system, then goes directly to test using clang++ which has this problem

### Steps to reproduce

use ` flutter run` command

### Expected behaviour

compiling as it should and proceeding with the dart code

### Screenshots

_No response_

### Relevant log output

```console
$ flutter run
Launching lib/main.dart on Linux in debug mode...
CMake Error at /nix/store/wphngc22a7aphbp5pi5jqmqlsqmisgn5-cmake-3.31.6/share/cmake-3.31/Modules/CMakeTestCXXCompiler.cmake:73 (message):
  The C++ compiler

    "/run/current-system/sw/bin/clang++"

  is not able to compile a simple test program.

  It fails with the following output:

    Change Dir: '/home/masrkai/Programs/flutter_trial/build/linux/x64/debug/CMakeFiles/CMakeScratch/TryCompile-cY4AMF'

    Run Build Command(s): /run/current-system/sw/bin/ninja -v cmTC_20c38
    [1/2] /run/current-system/sw/bin/clang++   -isystem /nix/store/zllk6n33p6mx8y9cf4vhs2brcbis3na4-libX11-1.8.12-dev/include -isystem /nix/store/18w6fpxmn5px02bpfgk702bs9k7yj5ml-xorgproto-2024.1/include -isystem /nix/store/cbdvjyn19y77m8l06n089x30v7irqz3j-zlib-1.3.1-dev/include -MD -MT CMakeFiles/cmTC_20c38.dir/testCXXCompiler.cxx.o -MF CMakeFiles/cmTC_20c38.dir/testCXXCompiler.cxx.o.d -o CMakeFiles/cmTC_20c38.dir/testCXXCompiler.cxx.o -c /home/masrkai/Programs/flutter_trial/build/linux/x64/debug/CMakeFiles/CMakeScratch/TryCompile-cY4AMF/testCXXCompiler.cxx
    [2/2] : && /run/current-system/sw/bin/clang++ -isystem /nix/store/zllk6n33p6mx8y9cf4vhs2brcbis3na4-libX11-1.8.12-dev/include -isystem /nix/store/18w6fpxmn5px02bpfgk702bs9k7yj5ml-xorgproto-2024.1/include -isystem /nix/store/cbdvjyn19y77m8l06n089x30v7irqz3j-zlib-1.3.1-dev/include -Wl,-rpath,/nix/store/jinw68shm2qwaawr42h0b5ysy5vijv9c-at-spi2-core-2.56.2/lib -Wl,-rpath,/nix/store/41qbms27n02859ja4sc7wsd9mfp3ward-cairo-1.18.2/lib -Wl,-rpath,/nix/store/cdr8agx3ffy086z30wiysnclrc5m8x69-gdk-pixbuf-2.42.12/lib -Wl,-rpath,/nix/store/bkpj51fz88rbyjd60i6lrp0xdax1b24g-glib-2.84.1/lib -Wl,-rpath,/nix/store/42dlyn8qbxdp55gxd35xymik0nhy0hdw-gtk+3-3.24.49/lib -Wl,-rpath,/nix/store/8bsl1vrab2pwj8ilpzfn2iwzbrps8jgq-harfbuzz-10.2.0/lib -Wl,-rpath,/nix/store/n4h6spcy5zwqfxzp5qazxibp0vlbbmph-libepoxy-1.5.10/lib -Wl,-rpath,/nix/store/z0kbsgnma0mijn5ssqfi3dk9z28bqlwj-pango-1.56.3/lib -Wl,-rpath,/nix/store/mpvxc1dbpnk74345lk69dw497iqcjvj0-libX11-1.8.12/lib -Wl,-rpath,/nix/store/amy9kqbm05wv18z5z66a3kprc2ccp390-libdeflate-1.23/lib CMakeFiles/cmTC_20c38.dir/testCXXCompiler.cxx.o -o cmTC_20c38   && :
    FAILED: cmTC_20c38 
    : && /run/current-system/sw/bin/clang++ -isystem /nix/store/zllk6n33p6mx8y9cf4vhs2brcbis3na4-libX11-1.8.12-dev/include -isystem /nix/store/18w6fpxmn5px02bpfgk702bs9k7yj5ml-xorgproto-2024.1/include -isystem /nix/store/cbdvjyn19y77m8l06n089x30v7irqz3j-zlib-1.3.1-dev/include -Wl,-rpath,/nix/store/jinw68shm2qwaawr42h0b5ysy5vijv9c-at-spi2-core-2.56.2/lib -Wl,-rpath,/nix/store/41qbms27n02859ja4sc7wsd9mfp3ward-cairo-1.18.2/lib -Wl,-rpath,/nix/store/cdr8agx3ffy086z30wiysnclrc5m8x69-gdk-pixbuf-2.42.12/lib -Wl,-rpath,/nix/store/bkpj51fz88rbyjd60i6lrp0xdax1b24g-glib-2.84.1/lib -Wl,-rpath,/nix/store/42dlyn8qbxdp55gxd35xymik0nhy0hdw-gtk+3-3.24.49/lib -Wl,-rpath,/nix/store/8bsl1vrab2pwj8ilpzfn2iwzbrps8jgq-harfbuzz-10.2.0/lib -Wl,-rpath,/nix/store/n4h6spcy5zwqfxzp5qazxibp0vlbbmph-libepoxy-1.5.10/lib -Wl,-rpath,/nix/store/z0kbsgnma0mijn5ssqfi3dk9z28bqlwj-pango-1.56.3/lib -Wl,-rpath,/nix/store/mpvxc1dbpnk74345lk69dw497iqcjvj0-libX11-1.8.12/lib -Wl,-rpath,/nix/store/amy9kqbm05wv18z5z66a3kprc2ccp390-libdeflate-1.23/lib CMakeFiles/cmTC_20c38.dir/testCXXCompiler.cxx.o -o cmTC_20c38   && :
    /nix/store/v63bxfiacw082c7ijshf60alvvrpfxsq-binutils-2.44/bin/ld: cannot find -lc++: No such file or directory
    clang++: error: linker command failed with exit code 1 (use -v to see invocation)
    ninja: build stopped: subcommand failed.





  CMake will not be able to correctly generate this project.
Call Stack (most recent call first):
  CMakeLists.txt:3 (project)


Building Linux application...                                           
Error: Unable to generate build files
```

### Additional context

_No response_

### System metadata

$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.12, NixOS, 25.05 (Warbler), 25.05.804745.7284e2decc98`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos-25.05, unstable"`
 - nixpkgs: `/nix/store/f62y3gjs50592xc38f2j4d4irrq5n0i8-nixos-25.05/nixos`


### Notify maintainers

@ericdallo @mkg20001 @RossComputerGuy @FlafyDev @hacker1024 

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/421223
