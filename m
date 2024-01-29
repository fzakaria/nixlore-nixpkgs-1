From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] nixos/github-runners: remove single runner module, rework default name, add `noDefaultLabels`
Date: Mon, 29 Jan 2024 18:02:03 +0000
Message-ID: <284814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284814
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Reworks the NixOS module in a few ways:

### Remove `services.github-runner`

Before #176691, the only way to configure a single GitHub Actions Runner was through the module `services.github-runner`.
Now that we have `services.github-runners.<name>` which allows configuration of multiple runners, there's no need to keep the old module around.                                                                                                               The PR removes `services.github-runner` through `mkRemovedOptionModule` which points the user to `services.github-runners.<name>`.
I also added a release notes entry.

### Default runner name

So far, the registration used `networking.hostName` if the configuration does not set `name`.
However, not setting `name` was only possible through `services.github-runner` which this PR removes; when using `services.github-runners.*` the `name` defaults to the attribute name.
Since the runner configuration script defaults to the hostname if the `--name` option is not used, the PR now allows setting `name = null` but still defaults to the attribute name.

### Add module option `noDefaultLabels`

[v2.305.0](https://github.com/actions/runner/releases/tag/v2.305.0) added the configuration option `--no-default-labels` which our module didn't cover so far.
The PR adds the module option `noDefaultLabels` and asserts that the configuration uses `extraLabels` if the option is set to `true`.
### Documentation / Node runtime / Cosmetics

Make the option documentation reflect that changing the `workDir` and the `ephemeral` triggers a new runner registration.
The module option `nodeRuntimes` still accepted `node16` as a value which the package does not accept anymore (since we don't have Node.js 16 in nixpkgs anymore).                                                                                             Also removed some superfluous usages of `lib`.

### Adapt `user` and add `group`

While the documentation tells us that the service would only run as a systemd dynamic user if `user == null`, this was never the case. Even if someone set the `user` option, this would only influence the username but would still use a dynamically allocated user. This PR makes the service reflect the documentation.

Also adds a new `group` option which complements the already existing `user` option. The effect of the `group` option also depends on the value `user` is set to. The option's documentation describes the behavior in detail.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) (or backporting [23.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md) and [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/284814
base-commit: e4bac1087a2b5e66679f682a4126bebc17dc73a0
