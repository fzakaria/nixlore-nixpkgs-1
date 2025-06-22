From: "Arjun31415" <Arjun31415@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: MPD: Fails to Build
Date: Sun, 22 Jun 2025 19:41:04 +0000
Message-ID: <419075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419075
X-GitHub-Login: Arjun31415
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

MPD 0.24.4  fails to build.

### Steps to reproduce

1) Using mpd on nixos-unstable 
2) nixos-rebuild

### Expected behaviour

Build is successful

### Screenshots

_No response_

### Relevant log output

```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/dcvbh401frmfs6xlmc7g3s3ki5mnhdbz-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
mesonConfigurePhase flags: --prefix=/nix/store/rk6mnxkjw8yv918bj0lhjnzdvgmvvl1i-mpd-0.24.4 --libdir=/nix/store/rk6mnxkjw8yv918bj0lhjnzdvgmvvl1i-mpd-0.24.4/lib >
The Meson build system
Version: 1.8.0
Source dir: /build/source
Build dir: /build/source/build
Build type: native build
Project name: mpd
Project version: 0.24.4
C compiler for the host machine: gcc (gcc 14.3.0 "gcc (GCC) 14.3.0")
C linker for the host machine: gcc ld.bfd 2.44
C++ compiler for the host machine: g++ (gcc 14.3.0 "g++ (GCC) 14.3.0")
C++ linker for the host machine: g++ ld.bfd 2.44
Host machine cpu family: x86_64
Host machine cpu: x86_64
Configuring Version.h using configuration
Compiler for C++ supports arguments -fvisibility=hidden: YES 
Compiler for C++ supports arguments -ffunction-sections: YES 
Compiler for C++ supports arguments -fdata-sections: YES 
Compiler for C supports arguments -fvisibility=hidden: YES 
Compiler for C supports arguments -ffunction-sections: YES 
Compiler for C supports arguments -fdata-sections: YES 
Compiler for C++ supports arguments -ffast-math: YES 
Compiler for C++ supports arguments -ftree-vectorize: YES 
Compiler for C++ supports arguments -Wcast-qual: YES 
Compiler for C++ supports arguments -Wdouble-promotion: YES 
Compiler for C++ supports arguments -Wmissing-declarations: YES 
Compiler for C++ supports arguments -Wshadow: YES 
Compiler for C++ supports arguments -Wunused: YES 
...skipping...
                 from ../src/io/uring/Close.cxx:6:
../src/io/uring/Ring.hxx: In member function 'unsigned int Uring::Ring::ForEachCompletion(io_uring_cqe*, auto:1)':
../src/io/uring/Ring.hxx:139:46: error: 'struct io_uring_cqe_iter' has no member named 'dummy'
  139 |                 io_uring_for_each_cqe(&ring, dummy, cqe) {
      |                                              ^~~~~
[68/854] Compiling C++ object src/io/uring/liburing.a.p/Queue.cxx.o
FAILED: src/io/uring/liburing.a.p/Queue.cxx.o 
g++ -Isrc/io/uring/liburing.a.p -Isrc/io/uring -I../src/io/uring -Isrc -I../src -I. -I.. -fdiagnostics-color=always -D_GLIBCXX_ASSERTIONS=1 -D_FILE_OFFSET_BITS>
In file included from ../src/io/uring/Ring.hxx:9,
                 from ../src/io/uring/Queue.hxx:7,
                 from ../src/io/uring/Queue.cxx:5:
../src/io/uring/Ring.hxx: In member function 'unsigned int Uring::Ring::ForEachCompletion(io_uring_cqe*, auto:1)':
../src/io/uring/Ring.hxx:139:46: error: 'struct io_uring_cqe_iter' has no member named 'dummy'
  139 |                 io_uring_for_each_cqe(&ring, dummy, cqe) {
      |                                              ^~~~~
[69/854] Compiling C++ object src/io/uring/liburing.a.p/ReadOperation.cxx.o
FAILED: src/io/uring/liburing.a.p/ReadOperation.cxx.o 
g++ -Isrc/io/uring/liburing.a.p -Isrc/io/uring -I../src/io/uring -Isrc -I../src -I. -I.. -fdiagnostics-color=always -D_GLIBCXX_ASSERTIONS=1 -D_FILE_OFFSET_BITS>
In file included from ../src/io/uring/Ring.hxx:9,
                 from ../src/io/uring/Queue.hxx:7,
                 from ../src/io/uring/ReadOperation.cxx:5:
../src/io/uring/Ring.hxx: In member function 'unsigned int Uring::Ring::ForEachCompletion(io_uring_cqe*, auto:6)':
../src/io/uring/Ring.hxx:139:46: error: 'struct io_uring_cqe_iter' has no member named 'dummy'
  139 |                 io_uring_for_each_cqe(&ring, dummy, cqe) {
      |                                              ^~~~~
[70/854] Compiling C++ object src/system/libsystem.a.p/EventPipe.cxx.o
[71/854] Compiling C++ object src/system/libsystem.a.p/EpollFD.cxx.o
[72/854] Compiling C++ object src/io/libio.a.p/BufferedOutputStream.cxx.o
[73/854] Compiling C++ object src/system/libsystem.a.p/EventFD.cxx.o
[74/854] Compiling C++ object src/fs/libfs.a.p/LookupFile.cxx.o
[75/854] Compiling C++ object src/fs/libfs.a.p/FileSystem.cxx.o
[76/854] Compiling C++ object src/system/libsystem.a.p/SignalFD.cxx.o
[77/854] Compiling C++ object src/io/libio_fs.a.p/FileOutputStream.cxx.o
[78/854] Compiling C++ object src/thread/libthread.a.p/Util.cxx.o
[79/854] Compiling C++ object src/fs/libfs.a.p/DirectoryReader.cxx.o
[80/854] Compiling C++ object src/io/libio_fs.a.p/FileReader.cxx.o
[81/854] Compiling C++ object src/fs/libfs.a.p/FileInfo.cxx.o
ninja: build stopped: subcommand failed.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.12, NixOS, 25.11 (Xantusia), 25.11.20250613.ee930f9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos, nixpkgs"`
 - nixpkgs: `/nix/store/xnr2xjs0clkhlhqfc3vqcmhnnwdk3c5p-source`


### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/419075
