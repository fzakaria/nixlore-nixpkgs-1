From: "znaniye" <znaniye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] renode: add aarch64-darwin support
Date: Fri, 11 Dec 2026 18:17:58 +0000
Message-ID: <600942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600942
X-GitHub-Login: znaniye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211181758.vPeJzhkeNbJz2LBo93aSv-GjwkSX3D93ERIIJPsWXuA@z>

Build the from-source `renode` on aarch64-darwin. Supersedes #494023, which only packaged the prebuilt `.dmg` for `renode-bin`.

- `buildDotnetModule` uses `stdenvNoCC`, so tlib needs a C compiler on every platform: `gcc` → `stdenv.cc` (same derivation on Linux).
- Use the `.dylib` variant of `libllvm-disas` on darwin (still installed as `libllvm-disas.so`, as upstream `build.sh` does).
- `gtk3` runtime dep and the GIO/`LD_LIBRARY_PATH`/`LOCALE_ARCHIVE` wrapper args are now Linux only.
- The Nix store on darwin is case-insensitive, so:
  - drop the source `renode` dev launcher (it runs `output/bin/Release/Renode.dll`, which does not exist in the installed tree, so it was already broken on Linux) since it would replace the `Renode` apphost;
  - merge the source `lib/` into IronPython's `Lib/` from the publish output (no overlapping names);
  - rename `bin/Renode` → `bin/renode` in two steps.

Tested on aarch64-darwin: `renode --version`, a headless `sifive_fe310.resc` run boots Zephyr to the shell, and `renode-test tests/platforms/STM32F4_Discovery.robot` passes. On x86_64-linux: `renode --version` and the same FE310 run.

AI disclosure: the package changes, testing and this description were produced with Claude Code (Claude Opus 5.5) and are under review by me before this leaves draft.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/600942
base-commit: c9d1119fae3eaf004945deddf5a974e381ff4af3
