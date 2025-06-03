From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/13] buildGraalvmNativeImage: switch to lib.extendMkDerivation
Date: Tue, 03 Jun 2025 17:24:02 +0000
Message-ID: <413663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413663
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#412768's eval breaks because `executable ? args.pname` fails due to `buildGraalvmNativeImage` defaulting `meta.mainProgram` to `executable`.
The error message reads:
```console
>        error: attribute 'pname' missing
>        at /nix/store/9shgmyz0h0sn35l4bw782ij1a4kik0k1-source/pkgs/build-support/build-graalvm-native-image/default.nix:8:16:
>             7|   removeReferencesTo,
>             8|   executable ? args.pname,
```
This is surprising, as every package that uses `buildGraalvmNativeImage` supplies the `pname` field, as it is just a wrapper around `stdenv.mkDerivation`.

I suspect the combination of `lib.intersectAttrs` in `callPackage(With)` at https://github.com/NixOS/nixpkgs/blob/054144e516ca1e3cf5706d5c3427d350eaa107af/lib/customisation.nix#L247 and the `buildGraalvmNativeImage = (callPackage ../build-support/build-graalvm-native-image { }.override)` is to blame, but I cannot be sure.

Due to the change in the `buildGraalvmNativeImage` function, I don't think it's possible to make this a 0-rebuild PR.

I tested this PR by
1. observing the failure on #412768
2. cherry-picking this commit onto its branch
3. rebuilding the package that broke in said PR
4. rebuilding all packages that this PR influences

I have also applied `diffoscope` to all of the packages that `nixpkgs-review rev HEAD` printed on my system, and all seem to have remained identical, but I'm not entirely confident, as it seems there are minimal changes in some .JAR files, but all files seem to be present.
If anyone has recommendations for options to tweak in `diffoscope`, let me know 😄

Here is the body of the script
```bash
#! /usr/bin/env nix-shell
#! nix-shell -i bash -p diffoscope

for package in \
  babashka \
  babashka-unwrapped \
  bbin \
  certificate-ripper \
  clj-kondo \
  cljfmt \
  cljstyle \
  clojure-lsp \
  cq \
  jet \
  keylight-cli \
  neil \
  scala-update \
  vscode-extensions.betterthantomorrow.calva \
  yamlscript \
  zprint
do
  echo $package
  diffoscope "$(nix-build -A $package)" $HOME/.cache/nixpkgs-review/rev-7211d31c9a6b6448191643af108b97b93ab0254c/results/$package-aarch64-darwin \
    --html diffs/$package.html \
    --exclude-directory-metadata yes
  # nix-build -A $package
done



```
## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [Nixpkgs 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes/rl-2511.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/doc/manual/release-notes/rl-2505.section.md) Nixpkgs Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
- [NixOS 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2511.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) NixOS Release notes)
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/413663
base-commit: 2a2843774dd77869666e4dedd47daa6b5ee42d40
