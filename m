From: "mfrischknecht" <mfrischknecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] snapcast: fix build failure due to missing `#include <cstdint>`
Date: Tue, 23 Jan 2024 23:07:29 +0000
Message-ID: <283331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283331
X-GitHub-Login: mfrischknecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`snapcast` fails to build with GCC 13 because of a missing include of `cstdint` (that got transitively included in older versions). This issue has already been fixed upstream some months ago, but there have been no new releases after that, so this change pulls in the upstream commit using `fetchpatch` for now.

Failing Hydra build: https://hydra.nixos.org/build/247256048
Hydra log: https://hydra.nixos.org/build/247256048/nixlog/1

Relevant log excerpt:
```
[  3%] Building CXX object common/CMakeFiles/common.dir/sample_format.cpp.o
In file included from /build/source/common/message/pcm_chunk.hpp:23,
                 from /build/source/common/resampler.hpp:22,
                 from /build/source/common/resampler.cpp:19:
/build/source/common/sample_format.hpp:42:26: error: expected ')' before 'rate'
   42 |     SampleFormat(uint32_t rate, uint16_t bits, uint16_t channels);
      |                 ~        ^~~~~
      |                          )
/build/source/common/sample_format.hpp:47:20: error: 'uint32_t' has not been declared
   47 |     void setFormat(uint32_t rate, uint16_t bits, uint16_t channels);
      |                    ^~~~~~~~
/build/source/common/sample_format.hpp:47:35: error: 'uint16_t' has not been declared
   47 |     void setFormat(uint32_t rate, uint16_t bits, uint16_t channels);
      |                                   ^~~~~~~~
/build/source/common/sample_format.hpp:47:50: error: 'uint16_t' has not been declared
   47 |     void setFormat(uint32_t rate, uint16_t bits, uint16_t channels);
      |                                                  ^~~~~~~~
/build/source/common/sample_format.hpp:54:5: error: 'uint32_t' does not name a type
   54 |     uint32_t rate() const
      |     ^~~~~~~~
/build/source/common/sample_format.hpp:23:1: note: 'uint32_t' is defined in header '<cstdint>'; did you forget to '#include <cstdint>'?
   22 | #include <string>
  +++ |+#include <cstdint>
   23 | 
/build/source/common/sample_format.hpp:59:5: error: 'uint16_t' does not name a type
   59 |     uint16_t bits() const
      |     ^~~~~~~~

...and so on.
```
## Description of changes

Pull in upstream patch to fix build failures.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) (or backporting [23.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md) and [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/283331
base-commit: 43ced8e5d19ead31b7480d235b4c8367531394bc
