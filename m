From: "EliteAMDGamer" <EliteAMDGamer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mpd: Fails to build during rebuild: x64
Date: Sat, 21 Jun 2025 16:48:38 +0000
Message-ID: <418795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418795
X-GitHub-Login: EliteAMDGamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Running `sudo nixos-rebuild switch` causes error. An then is not completed 

### Steps to reproduce

have mpv and mpd in configuration.nix. 
1. run sudo nixos-rebuild switch
2. wait for it to error out 

### Expected behaviour

compleat the update 

### Screenshots

_No response_

### Relevant log output

```console
╰─󰍟 sudo nixos-rebuild switch --upgrade
building the system configuration...
error: builder for '/nix/store/3kwwna4qr8wlbbl3nh58k1k26nxz1mxx-mpd-0.24.4.drv' failed with exit code 1;
last 25 log lines:
> g++ -Isrc/io/uring/liburing.a.p -Isrc/io/uring -I../src/io/uring -Isrc -I../src -I. -I.. -fdiagnostics-color=always -D_GLIBCXX_ASSERTIONS=1 -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -Wextra -Wpedantic -std=c++20 -ffast-math -ftree-vectorize -Wcast-qual -Wdouble-promotion -Wmissing-declarations -Wshadow -Wunused -Wvla -Wwrite-strings -Wno-stringop-overflow -fno-threadsafe-statics -fmerge-all-constants -Wcomma-subscript -Wextra-semi -Wmismatched-tags -Woverloaded-virtual -Wsign-promo -Wsuggest-override -Wvolatile -Wvirtual-inheritance -Wno-missing-field-initializers -Wno-non-virtual-dtor -fvisibility=hidden -ffunction-sections -fdata-sections -D_GNU_SOURCE -fPIC-MD -MQ src/io/uring/liburing.a.p/Close.cxx.o -MF src/io/uring/liburing.a.p/Close.cxx.o.d -o src/io/uring/liburing.a.p/Close.cxx.o -c ../src/io/uring/Close.cxx
> In file included from ../src/io/uring/Ring.hxx:9,
>                  from ../src/io/uring/Queue.hxx:7,
>                  from ../src/io/uring/Close.cxx:6:
> ../src/io/uring/Ring.hxx: In member function 'unsigned int Uring::Ring::ForEachCompletion(io_uring_cqe*,auto:1)':
> ../src/io/uring/Ring.hxx:139:46: error: 'struct io_uring_cqe_iter' has no member named 'dummy'
>   139 |                 io_uring_for_each_cqe(&ring, dummy, cqe) {
>       |                                              ^~~~~
> [71/854] Compiling C++ object src/system/libsystem.a.p/EventPipe.cxx.o
> [72/854] Compiling C++ object src/fs/libfs.a.p/DirectoryReader.cxx.o
> [73/854] Compiling C++ object src/fs/libfs.a.p/FileSystem.cxx.o
> [74/854] Compiling C++ object src/io/uring/liburing.a.p/ReadOperation.cxx.o
> FAILED: src/io/uring/liburing.a.p/ReadOperation.cxx.o
> g++ -Isrc/io/uring/liburing.a.p -Isrc/io/uring -I../src/io/uring -Isrc -I../src -I. -I.. -fdiagnostics-color=always -D_GLIBCXX_ASSERTIONS=1 -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -Wextra -Wpedantic -std=c++20 -ffast-math -ftree-vectorize -Wcast-qual -Wdouble-promotion -Wmissing-declarations -Wshadow -Wunused -Wvla -Wwrite-strings -Wno-stringop-overflow -fno-threadsafe-statics -fmerge-all-constants -Wcomma-subscript -Wextra-semi -Wmismatched-tags -Woverloaded-virtual -Wsign-promo -Wsuggest-override -Wvolatile -Wvirtual-inheritance -Wno-missing-field-initializers -Wno-non-virtual-dtor -fvisibility=hidden -ffunction-sections -fdata-sections -D_GNU_SOURCE -fPIC-MD -MQ src/io/uring/liburing.a.p/ReadOperation.cxx.o -MF src/io/uring/liburing.a.p/ReadOperation.cxx.o.d -o src/io/uring/liburing.a.p/ReadOperation.cxx.o -c ../src/io/uring/ReadOperation.cxx
> In file included from ../src/io/uring/Ring.hxx:9,
>                  from ../src/io/uring/Queue.hxx:7,
>                  from ../src/io/uring/ReadOperation.cxx:5:
> ../src/io/uring/Ring.hxx: In member function 'unsigned int Uring::Ring::ForEachCompletion(io_uring_cqe*,auto:6)':
> ../src/io/uring/Ring.hxx:139:46: error: 'struct io_uring_cqe_iter' has no member named 'dummy'
>   139 |                 io_uring_for_each_cqe(&ring, dummy, cqe) {
>       |                                              ^~~~~
> [75/854] Compiling C++ object src/io/libio_fs.a.p/FileReader.cxx.o
> [76/854] Compiling C++ object src/io/libio_fs.a.p/FileOutputStream.cxx.o
> [77/854] Compiling C++ object src/fs/libfs.a.p/FileInfo.cxx.o
> ninja: build stopped: subcommand failed.
For full logs, run:
nix log /nix/store/3kwwna4qr8wlbbl3nh58k1k26nxz1mxx-mpd-0.24.4.drv
error (ignored): error: cannot unlink "/tmp/nix-build-python3.14-3.14.0b3-doc.drv-6/build/Python-3.14.0b3": Directory not empty
error: 1 dependencies of derivation '/nix/store/ps6qw7gj63h168hriskvkg7s4sf5z0p7-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ygpgx5qsrcdmw9waz6ppqh0rd8xddixz-mpd-0.24.4_fish-completions.drv'failed to build
error (ignored): error: cannot unlink "/tmp/nix-build-coreutils-9.7.drv-10/build/coreutils-9.7": Directory not empty
error: 1 dependencies of derivation '/nix/store/70xzc8r13j5y9v5ymfnrv6bwd8h3gsyp-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/wyg54dw6r5mbskjxbz0wp755kdq44ar6-nixos-system-nixos-25.11.20250619.08f2208.drv' failed to build
Command '['nix', '--extra-experimental-features', 'nix-command flakes', 'build', '--print-out-paths', '/etc/nixos#nixosConfigurations."nixos".config.system.build.toplevel', '--no-link']' returned non-zero exit status 1.
```

### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
- host os: `Linux 6.16.0-rc1-cachyos, NixOS, 25.11 (Xantusia), 25.11.20250607.3e3afe5`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.28.3`
- channels(root): `""`
- nixpkgs: `/nix/store/syvnmj3hhckkbncm94kfkbl76qsdqqj3-source`

### Notify maintainers

@astsmtl @tobim 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/418795
