From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ci/compare: Bring back nix stats comparison
Date: Tue, 01 Apr 2025 08:30:08 +0000
Message-ID: <395113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395113
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This brings back the comparison report.
We had something like this before the ci was migrated to github actions.

Currently as a lib maintainers we are completely blind if we want to know if any PR has significant impact on performance.
Running two evaluations locally of the checked out branch against the master is at least my painfull workaround currently.

This PR solves this pain.

# Example output:

## Performance comparison

This compares the performance of this branch against its pull request base branch (e.g., 'master')

For further help please refer to: [ci/README.md](https://github.com/NixOS/nixpkgs/blob/master/ci/README.md)

| metric | mean_before | mean_after | mean_diff | mean_%_change | p_value | t_stat |
| - | - | - | - | - | - | - |
| cpuTime | 58.8016 | 58.4629 | -0.3387 | -0.8549 | 0.0147 | -2.5521 |
| time.cpu | 58.8016 | 58.4629 | -0.3387 | -0.8549 | 0.0147 | -2.5521 |
| time.gc | 10.6134 | 10.2701 | -0.3433 | -2.9783 | 0.0859 | -1.7622 |
| time.gcFraction | 0.2152 | 0.2122 | -0.0030 | -2.1246 | 0.1569 | -1.4433 |
| gc.totalBytes | 5297169358.4000 | 5297167934.0000 | -1424.4000 | -0.0000 | 0.2722 | -1.1137 |
| gc.heapSize | 2869566361.6000 | 2869146931.2000 | -419430.4000 | -0.0034 | 0.6604 | -0.4427 |
| envs.bytes | 670459300.4000 | 670459300.4000 | - | - | - | - |
| envs.elements | 48961186.4500 | 48961186.4500 | - | - | - | - |
| envs.number | 34846226.1000 | 34846226.1000 | - | - | - | - |
| gc.cycles | 10.1000 | 10.1000 | - | - | - | - |
| list.bytes | 162198793.4000 | 162198793.4000 | - | - | - | - |
| list.concats | 3238664.7250 | 3238664.7250 | - | - | - | - |
| list.elements | 20274849.1750 | 20274849.1750 | - | - | - | - |
| nrAvoided | 39535563.4000 | 39535563.4000 | - | - | - | - |
| nrExprs | 1779740.3500 | 1779740.3500 | - | - | - | - |
| nrFunctionCalls | 32050464.8500 | 32050464.8500 | - | - | - | - |
| nrLookups | 15310604.6750 | 15310604.6750 | - | - | - | - |
| nrOpUpdateValuesCopied | 85147528.0500 | 85147528.0500 | - | - | - | - |
| nrOpUpdates | 3610425.5750 | 3610425.5750 | - | - | - | - |
| nrPrimOpCalls | 17739664.9250 | 17739664.9250 | - | - | - | - |
| nrThunks | 40878515.2250 | 40878515.2250 | - | - | - | - |
| sets.bytes | 1899523525.6000 | 1899523525.6000 | - | - | - | - |
| sets.elements | 112098741.9250 | 112098741.9250 | - | - | - | - |
| sets.number | 6621478.4250 | 6621478.4250 | - | - | - | - |
| sizes.Attr | 16.0000 | 16.0000 | - | - | - | - |
| sizes.Bindings | 16.0000 | 16.0000 | - | - | - | - |
| sizes.Env | 8.0000 | 8.0000 | - | - | - | - |
| sizes.Value | 24.0000 | 24.0000 | - | - | - | - |
| symbols.bytes | 1543122.0500 | 1543122.0500 | - | - | - | - |
| symbols.number | 119969.5500 | 119969.5500 | - | - | - | - |
| values.bytes | 1345845066.6000 | 1345845066.6000 | - | - | - | - |
| values.number | 56076877.7750 | 56076877.7750 | - | - | - | - |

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
GitHub: https://github.com/NixOS/nixpkgs/pull/395113
base-commit: 65a76e265741f5b229c358e206ff09a4fdad0d39
