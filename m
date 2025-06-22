From: "NapoleonWils0n" <NapoleonWils0n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mpd: io_uring_cqe_iter' has no member named 'dummy'
Date: Sun, 22 Jun 2025 21:12:59 +0000
Message-ID: <419098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419098
X-GitHub-Login: NapoleonWils0n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

mpd package failing to build due to io_uring header incompatibility.

nix flake update, home-manager switch --flake '.#djwilcox@castor', but im getting this error home-manager switch --flake '.#djwilcox@castor'

warning: Git tree '/home/djwilcox/git/nixos/nixos-dotfiles-macbook-air' is dirty

error: builder for '/nix/store/3kwwna4qr8wlbbl3nh58k1k26nxz1mxx-mpd-0.24.4.drv' failed with exit code 1;

       last 25 log lines:

       > [66/854] Compiling C++ object src/io/libio.a.p/BufferedReader.cxx.o

       > [67/854] Compiling C++ object src/fs/libfs.a.p/FileInfo.cxx.o

       > [68/854] Compiling C++ object src/io/libio.a.p/BufferedOutputStream.cxx.o

       > [69/854] Compiling C++ object src/io/uring/liburing.a.p/Ring.cxx.o

       > FAILED: src/io/uring/liburing.a.p/Ring.cxx.o

       > g++ -Isrc/io/uring/liburing.a.p -Isrc/io/uring -I../src/io/uring -Isrc -I../src -I. -I.. -fdiagnostics-color=always -D_GLIBCXX_ASSERTIONS=1 -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -Wextra -Wpedantic -std=c++20 -ffast-math -ftree-vectorize -Wcast-qual -Wdouble-promotion -Wmissing-declarations -Wshadow -Wunused -Wvla -Wwrite-strings -Wno-stringop-overflow -fno-threadsafe-statics -fmerge-all-constants -Wcomma-subscript -Wextra-semi -Wmismatched-tags -Woverloaded-virtual -Wsign-promo -Wsuggest-override -Wvolatile -Wvirtual-inheritance -Wno-missing-field-initializers -Wno-non-virtual-dtor -fvisibility=hidden -ffunction-sections -fdata-sections -D_GNU_SOURCE -fPIC -MD -MQ src/io/uring/liburing.a.p/Ring.cxx.o -MF src/io/uring/liburing.a.p/Ring.cxx.o.d -o src/io/uring/liburing.a.p/Ring.cxx.o -c ../src/io/uring/Ring.cxx

       > In file included from ../src/io/uring/Ring.hxx:9,

       >                  from ../src/io/uring/Ring.cxx:5:

       > ../src/io/uring/Ring.hxx: In member function 'unsigned int Uring::Ring::ForEachCompletion(io_uring_cqe*, auto:1)':

       > ../src/io/uring/Ring.hxx:139:46: error: 'struct io_uring_cqe_iter' has no member named 'dummy'

       >   139 |                 io_uring_for_each_cqe(&ring, dummy, cqe) {

       >       |                                              ^~~~~

       > [70/854] Compiling C++ object src/io/uring/liburing.a.p/Queue.cxx.o

       > FAILED: src/io/uring/liburing.a.p/Queue.cxx.o

       > g++ -Isrc/io/uring/liburing.a.p -Isrc/io/uring -I../src/io/uring -Isrc -I../src -I. -I.. -fdiagnostics-color=always -D_GLIBCXX_ASSERTIONS=1 -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -Wextra -Wpedantic -std=c++20 -ffast-math -ftree-vectorize -Wcast-qual -Wdouble-promotion -Wmissing-declarations -Wshadow -Wunused -Wvla -Wwrite-strings -Wno-stringop-overflow -fno-threadsafe-statics -fmerge-all-constants -Wcomma-subscript -Wextra-semi -Wmismatched-tags -Woverloaded-virtual -Wsign-promo -Wsuggest-override -Wvolatile -Wvirtual-inheritance -Wno-missing-field-initializers -Wno-non-virtual-dtor -fvisibility=hidden -ffunction-sections -fdata-sections -D_GNU_SOURCE -fPIC -MD -MQ src/io/uring/liburing.a.p/Queue.cxx.o -MF src/io/uring/liburing.a.p/Queue.cxx.o.d -o src/io/uring/liburing.a.p/Queue.cxx.o -c ../src/io/uring/Queue.cxx

       > In file included from ../src/io/uring/Ring.hxx:9,

       >                  from ../src/io/uring/Queue.hxx:7,

       >                  from ../src/io/uring/Queue.cxx:5:

       > ../src/io/uring/Ring.hxx: In member function 'unsigned int Uring::Ring::ForEachCompletion(io_uring_cqe*, auto:1)':

       > ../src/io/uring/Ring.hxx:139:46: error: 'struct io_uring_cqe_iter' has no member named 'dummy'

       >   139 |                 io_uring_for_each_cqe(&ring, dummy, cqe) {

       >       |                                              ^~~~~

       > [71/854] Compiling C++ object src/io/libio_fs.a.p/FileReader.cxx.o

       > [72/854] Compiling C++ object src/io/libio_fs.a.p/FileOutputStream.cxx.o

       > ninja: build stopped: subcommand failed.

       For full logs, run:

         nix log /nix/store/3kwwna4qr8wlbbl3nh58k1k26nxz1mxx-mpd-0.24.4.drv

error: 1 dependencies of derivation '/nix/store/klsfdvmvf7zg974qn65hnfydv40avx1r-home-manager-path.drv' failed to build

error: 1 dependencies of derivation '/nix/store/zxwwbb2fvnkj6b3jr3h3jriljrmsfa9d-mpd.service.drv' failed to build

error: 1 dependencies of derivation '/nix/store/zbr8i8fianipkjsnk5ycn46fkincqnnn-home-manager-generation.drv' failed to build

this is the error

../src/io/uring/Ring.hxx:139:46: error: 'struct io_uring_cqe_iter' has no member named 'dummy'

gemini says this is the issue
No, do NOT just run home-manager switch --flake '.#djwilcox@castor' again immediately. That will just attempt the exact same build and likely produce the exact same error.

This is a build failure, specifically when compiling mpd-0.24.4.

The key part of the error log is:

../src/io/uring/Ring.hxx:139:46: error: 'struct io_uring_cqe_iter' has no member named 'dummy'
This indicates a version mismatch or incompatibility between the MPD source code (specifically its io_uring related parts) and the version of the liburing headers (or kernel headers) that it's being compiled against in your Nixpkgs.

io_uring is a modern Linux kernel interface for asynchronous I/O.
liburing is the library that wraps this kernel interface.
The error 'struct io_uring_cqe_iter' has no member named 'dummy' strongly suggests that the MPD source code is expecting a certain structure or definition within the liburing headers that is no longer present, or has changed, in the version of liburing provided by the newer Nixpkgs you just updated to.

and this is the commit hash
08f22084e6085d19bcfb4be30d1ca76ecb96fe54

### Steps to reproduce

nix flake update
home-manager switch --flake '.#djwilcox@castor'

### Expected behaviour

mpd should build but its failling

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

nixos system is running unstable using flakes, and home manager is installed standalone using flakes

### System metadata

nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.34, NixOS, 25.11 (Xantusia), 25.11.20250619.08f2208`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `""`
 - nixpkgs: `/nix/store/k948lhivp5zpgswwnikm14hh6hqbjwcg-source`

### Notify maintainers


@astsmtl 
@tobim

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

mpd package failing to build due to io_uring header incompatibility.


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/419098
