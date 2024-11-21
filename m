From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] haskellPackages: fixes for pkgsCross.ucrt64
Date: Thu, 21 Nov 2024 02:19:22 +0000
Message-ID: <357744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357744
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allows building a ton of non-TH libs under `pkgsCross.ucrt64.haskell.packages.ghc910`, with TH libs triggering the same error as in #355543. But linking seems pretty broken for `ucrt64.haskell.packages`.

`pkgsCross.ucrt64.haskell.packages.ghc910.hello` fails with a gazillion `undefined reference to` what look like RTS symbols.
```
Preprocessing executable 'hello' for hello-1.0.0.2...
Building executable 'hello' for hello-1.0.0.2...
[1 of 1] Compiling Main             ( src/hello.hs, dist/build/hello/hello-tmp/Main.o )
[2 of 2] Linking dist/build/hello/hello.exe
/nix/store/gzr1ys4rd4mfrvlx9pl915q3km7asjaf-x86_64-w64-mingw32-binutils-2.43.1/bin/x86_64-w64-mingw32-ld: /nix/store/25nmznm3z4wpvz3l41kxzncrgjxaal9j-x86_64-w64-mingw32-ghc-9.10.1/lib/x86_64-w64-mingw32-ghc-9.10.1/lib/../lib/x86_64-windows-ghc-9.10.1/ghc-internal-9.1001.0-inplace/libHSghc-internal-9.1001.0-inplace.a(Base.o):fake:(.text+0x1b): undefined reference to `__imp_ghczmprim_GHCziTypes_True_closure'
/nix/store/gzr1ys4rd4mfrvlx9pl915q3km7asjaf-x86_64-w64-mingw32-binutils-2.43.1/bin/x86_64-w64-mingw32-ld: /nix/store/25nmznm3z4wpvz3l41kxzncrgjxaal9j-x86_64-w64-mingw32-ghc-9.10.1/lib/x86_64-w64-mingw32-ghc-9.10.1/lib/../lib/x86_64-windows-ghc-9.10.1/ghc-internal-9.1001.0-inplace/libHSghc-internal-9.1001.0-inplace.a(Base.o):fake:(.text+0x43): undefined reference to `__imp_ghczmprim_GHCziTypes_True_closure'
/nix/store/gzr1ys4rd4mfrvlx9pl915q3km7asjaf-x86_64-w64-mingw32-binutils-2.43.1/bin/x86_64-w64-mingw32-ld: /nix/store/25nmznm3z4wpvz3l41kxzncrgjxaal9j-x86_64-w64-mingw32-ghc-9.10.1/lib/x86_64-w64-mingw32-ghc-9.10.1/lib/../lib/x86_64-windows-ghc-9.10.1/ghc-internal-9.1001.0-inplace/libHSghc-internal-9.1001.0-inplace.a(Base.o):fake:(.text+0x6b): undefined reference to `__imp_ghczmprim_GHCziTypes_True_closure'
/nix/store/gzr1ys4rd4mfrvlx9pl915q3km7asjaf-x86_64-w64-mingw32-binutils-2.43.1/bin/x86_64-w64-mingw32-ld: /nix/store/25nmznm3z4wpvz3l41kxzncrgjxaal9j-x86_64-w64-mingw32-ghc-9.10.1/lib/x86_64-w64-mingw32-ghc-9.10.1/lib/../lib/x86_64-windows-ghc-9.10.1/ghc-internal-9.1001.0-inplace/libHSghc-internal-9.1001.0-inplace.a(Base.o):fake:(.text+0xb1): undefined reference to `__imp_newCAF'
/nix/store/gzr1ys4rd4mfrvlx9pl915q3km7asjaf-x86_64-w64-mingw32-binutils-2.43.1/bin/x86_64-w64-mingw32-ld: /nix/store/25nmznm3z4wpvz3l41kxzncrgjxaal9j-x86_64-w64-mingw32-ghc-9.10.1/lib/x86_64-w64-mingw32-ghc-9.10.1/lib/../lib/x86_64-windows-ghc-9.10.1/ghc-internal-9.1001.0-inplace/libHSghc-internal-9.1001.0-inplace.a(Base.o):fake:(.text+0xc3): undefined reference to `__imp_stg_bh_upd_frame_info'
...
~ 50k lines
...
```
## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/357744
base-commit: bfd42933b2f38c35855c5ddb9df521510a3859be
