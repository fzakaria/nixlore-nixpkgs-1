From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: mpd
Date: Fri, 20 Jun 2025 13:21:33 +0000
Message-ID: <418441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418441
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

`nix-build -A mpd`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/300620343

### Relevant log output

```console
[71/854] Compiling C++ object src/io/uring/liburing.a.p/Ring.cxx.o
FAILED: src/io/uring/liburing.a.p/Ring.cxx.o 
g++ -Isrc/io/uring/liburing.a.p -Isrc/io/uring -I../src/io/uring -Isrc -I../src -I. -I.. -fdiagnostics-color=always -D_GLIBCXX_ASSERTIONS=1 -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -Wextra -Wpedantic -std=c++20 -ffast-math -ftree-vectorize -Wcast-qual -Wdouble-promotion -Wmissing-declarations -Wshadow -Wunused -Wvla -Wwrite-strings -Wno-stringop-overflow -fno-threadsafe-statics -fmerge-all-constants -Wcomma-subscript -Wextra-semi -Wmismatched-tags -Woverloaded-virtual -Wsign-promo -Wsuggest-override -Wvolatile -Wvirtual-inheritance -Wno-missing-field-initializers -Wno-non-virtual-dtor -fvisibility=hidden -ffunction-sections -fdata-sections -D_GNU_SOURCE -fPIC -MD -MQ src/io/uring/liburing.a.p/Ring.cxx.o -MF src/io/uring/liburing.a.p/Ring.cxx.o.d -o src/io/uring/liburing.a.p/Ring.cxx.o -c ../src/io/uring/Ring.cxx
In file included from ../src/io/uring/Ring.hxx:9,
                 from ../src/io/uring/Ring.cxx:5:
../src/io/uring/Ring.hxx: In member function 'unsigned int Uring::Ring::ForEachCompletion(io_uring_cqe*, auto:1)':
../src/io/uring/Ring.hxx:139:46: error: 'struct io_uring_cqe_iter' has no member named 'dummy'
  139 |                 io_uring_for_each_cqe(&ring, dummy, cqe) {
      |                                              ^~~~~
[72/854] Compiling C++ object src/io/uring/liburing.a.p/Queue.cxx.o
FAILED: src/io/uring/liburing.a.p/Queue.cxx.o 
g++ -Isrc/io/uring/liburing.a.p -Isrc/io/uring -I../src/io/uring -Isrc -I../src -I. -I.. -fdiagnostics-color=always -D_GLIBCXX_ASSERTIONS=1 -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -Wextra -Wpedantic -std=c++20 -ffast-math -ftree-vectorize -Wcast-qual -Wdouble-promotion -Wmissing-declarations -Wshadow -Wunused -Wvla -Wwrite-strings -Wno-stringop-overflow -fno-threadsafe-statics -fmerge-all-constants -Wcomma-subscript -Wextra-semi -Wmismatched-tags -Woverloaded-virtual -Wsign-promo -Wsuggest-override -Wvolatile -Wvirtual-inheritance -Wno-missing-field-initializers -Wno-non-virtual-dtor -fvisibility=hidden -ffunction-sections -fdata-sections -D_GNU_SOURCE -fPIC -MD -MQ src/io/uring/liburing.a.p/Queue.cxx.o -MF src/io/uring/liburing.a.p/Queue.cxx.o.d -o src/io/uring/liburing.a.p/Queue.cxx.o -c ../src/io/uring/Queue.cxx
In file included from ../src/io/uring/Ring.hxx:9,
                 from ../src/io/uring/Queue.hxx:7,
                 from ../src/io/uring/Queue.cxx:5:
../src/io/uring/Ring.hxx: In member function 'unsigned int Uring::Ring::ForEachCompletion(io_uring_cqe*, auto:1)':
../src/io/uring/Ring.hxx:139:46: error: 'struct io_uring_cqe_iter' has no member named 'dummy'
  139 |                 io_uring_for_each_cqe(&ring, dummy, cqe) {
      |                                              ^~~~~
ninja: build stopped: subcommand failed.
```

### Additional context

_No response_

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.2-cachyos, NixOS, 25.11 (Xantusia), 25.11.20250617.9e83b64`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/ny8c07vsrfwcb1c4i3jcpbi3qi4w9wy6-source`

```

### Notify maintainers

@astsmtl @tobim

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
GitHub: https://github.com/NixOS/nixpkgs/issues/418441
