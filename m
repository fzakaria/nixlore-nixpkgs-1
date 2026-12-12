From: "mimame" <mimame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] veryfasttree: adopt and modernize
Date: Sat, 12 Dec 2026 18:54:29 +0000
Message-ID: <601471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601471
X-GitHub-Login: mimame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212185429.aRZdCL--mXLobSDNiGHPKPR6GyiSQW3Y2x0LW_6uiWE@z>

veryfasttree lost its last maintainer in cd5b7a7ee7e2. I take it over. No version bump: 4.0.5 is still the latest upstream release.

The build fails on both darwin arches. The hydra logs show it dies compiling the vendored zlib: the `fdopen` macro in `libs/zlib/zutil.h` breaks the SDK `stdio.h` under clang 21, see https://hydra.nixos.org/build/310770740 . The same vendored zlib and bzip2 never receive security updates. `-DUSE_SHARED=ON` fixes both problems: the binary links nixpkgs zlib, bzip2, robin-map, xxhash and boost headers instead of the copies under `libs/`, which is also how Debian builds it, https://salsa.debian.org/med-team/veryfasttree . `-DUSE_NATIVE=OFF` drops `-march=native`, which tunes the binary to the build machine. With the vendored objects gone from the build, I removed the darwin `broken` mark.

nixpkgs robin-map is 1.4.x, which does not compile under the C++11 upstream pins. I apply Debian's C++17 bump patch, credited to its author, and remove three obsolete `register` uses in `src/Knuth.cpp` that clang treats as an error under C++17.

On top: the custom installPhase gives way to the upstream install rule, the shipped man page is installed, and the expression gains changelog, updateScript, strictDeps, parallel building and a passthru.tests entry that infers a newick tree from a small test alignment.

Linkage after the change: `otool -L` on aarch64-darwin and `readelf -d` on x86_64-linux show libz and libbz2 from the store, and `strings` finds no bundled zlib or bzip2 version markers in the binary. x86_64-darwin was not built here; its failure sat in the same zutil.c translation unit this change removes from the build.

## AI disclosure

OpenCode (model qwen3.8-flash) drafted the expression changes and this text after measurements taken in the session (hydra logs, source inspection, local builds). I reviewed every line before submitting. The commit carries the `Assisted-by:` trailer.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/601471
base-commit: f12452bee689c98dc78af495aa5c32c9a3e61b5d
