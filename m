From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] hugs: fix the library build on FreeBSD,haskell.compiler.microhs: find the path of mhs on FreeBSD,haskell.compiler.ghc622Bootstrap: support x86_64-freebsd
Date: Tue, 08 Dec 2026 20:10:56 +0000
Message-ID: <599558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599558
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208201056.1NfDjH6EGwpoV4AZTlPaKuUY1qN0POlxPVaCETb1QGE@z>

Part of https://github.com/NixOS/nixpkgs/issues/503150
Stacked on https://github.com/NixOS/nixpkgs/pull/595759, so only the last three commits are new

Builds the chain natively on x86_64-freebsd, where the stdenv compiler is clang 21.

- hugs: base's own `execvpe` is renamed.  FreeBSD 14.1 and later declare `execvpe` in unistd.h with a different type.
- microhs: on FreeBSD, mhs takes its own path from `elf_aux_info(AT_EXECPATH)`, so it finds its libraries when run through the `bin/mhs` symlink.  Merged upstream as augustss/MicroHs#589.
- ghc622Bootstrap: configure entries for x86_64-freebsd, the heap mapped with `MAP_FIXED | MAP_EXCL` on FreeBSD, patches for clang's preprocessor and C compiler, the C compiler run as `cc`, GMP configured with the build platform from Nixpkgs instead of its config.guess, and `ulimit -s hard`, since FreeBSD refuses `unlimited`.

`--with-gcc` is `${stdenv.cc}/bin/cc` because `lib.getExe stdenv.cc` is `freebsd-cc` on FreeBSD, which the wrapper does not have.  https://github.com/NixOS/nixpkgs/pull/598641 fixes cc-wrapper's `meta.mainProgram`.

Built with the sandbox on in a FreeBSD 15.0 VM, including `passthru.tests`.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/599558
base-commit: 8323ff4ee0521fbb1728d2043ae44d108c60db48
