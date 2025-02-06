From: "ruro" <ruro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/11] fix `release-cuda` eval errors
Date: Thu, 06 Feb 2025 06:37:28 +0000
Message-ID: <379768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379768
X-GitHub-Login: ruro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, the nix-community CUDA builder has a bunch of Eval Errors. This PR fixes some of the "lower hanging fruit" among those eval errors.

You can see the list of current eval errors by opening [the "Evaluation Errors" tab for the `nixpkgs:cuda` jobset](https://hydra.nix-community.org/jobset/nixpkgs/cuda#tabs-errors). Note that the "Evaluation Errors" tab for individual runs is currently **broken**, so only the jobset-level "Evaluation Errors" tab is populated (which contains evaluation errors for the latest job).

You can reproduce the evaluation errors locally by running
```sh
hydra-eval-jobs pkgs/top-level/release-cuda.nix -I . --arg 'supportedSystems' '[ "x86_64-linux" ]'
```
(`hydra-eval-jobs` is provided by the `hydra` package). When reviewing this PR, I recommend running the above command on each commit starting with the merge base and then `diff`ing the json data printed on `stdout` to verify that each commit does what I claim it does.

## Things done

- a8e9088d1a95b24f3e9557b44f4b1ddaa48ba609 rename the jobs so that they don't repeat the `cudaPackages*` prefix twice

This is mostly a cosmetic change so that the job name matches the nixpkgs attribute path.

The next bunch of commits remove the accidental use of non-standard aliases for package names and then sets `allowAliases = false` to ensure that aliases aren't used in the future.
- e0d45da20395d0f2a2d0173ccb142b82a1bda56f removes `Theano` from the list of evaluated packages (Theano was removed from nixpkgs)
- 108123b38aa5042fd51d728688eff103d49682b7 removes `pytorch` which is a deprecated alias for `torch` which is already being evaluated
- 5c0092eeaf36738c72f2a9932d7eb6aa5a37dfe1 changes `Keras` (deprecated alias) to `keras`
- 0c12821eec1363b9d53a461ed7cca8a967ee3cdf changes `scikitimage` (deprecated alias) to `scikit-image`
- 8027d0b28bbee429af069029cf11c1b7428f21b4 sets `allowAliases = false` (this ensures that aliases aren't used accidentally in the future)

Notably, the last commit also stops trying to evaluate the deprecated `cudaPackages_10_*` package sets and should also automatically stop evaluating CUDA versions prior to 12.0 after 25.05 gets released.

- 7d9676c1b7150f3cb76e1ad5035bd18a63fec4eb some minor refactoring and helpful comments in `release-cuda.nix`

The next few commits disable the evaluation of "known" broken derivations by moving some `brokenConditions` to `badPlatformConditions`:

- 0f7fe9c0043251b05f45b792e977e58beba278f2 `cudnn`
- ebd16a4537b4933486f59d32e028046557f11fa7 `nsight_systems`
- 992b38572f2eace38772b37305a427a9f4fec3f5 `nvidia_driver`

Additionally, the `cudaPackages.tensorrt` package is marked with `hydraPlatforms = none`, because this package is fundamentally impossible to build on Hydra due to `requireFile`d sources and its non-redistributable LICENSE.

- 98e9f51707ea6063b13cbc33dbf1848a78088bf3 `tensorrt`

Applying the above changes should fix 238 out of 259 eval errors that are currently happening in the `nixpkgs:cuda` jobset on the nix-community builders. The remaining 21 errors are slightly more tricky, so I am leaving them for a later PR.

---

- ~Built~ Evaluated on platform(s)
  - [x] x86_64-linux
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
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/379768
base-commit: 76f2ce132c041bef17bc4fec3b59d1adf9686b52
