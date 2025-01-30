From: "positiveEV" <positiveEV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ovn: fix more missing ovs binaries
Date: Thu, 30 Jan 2025 15:53:35 +0000
Message-ID: <378038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378038
X-GitHub-Login: positiveEV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @adamcstephens,

Here are some additional changes for the ovn package:
* Added `--with-dbdir=/var/lib/openvswitch` to configure OVS, as it is the traditional location for OVS DB. In the Open vSwitch module, it is set as `/var/db/openvswitch`. I guess that we can do the same for consistency, if you think it is better.
* Moved the OVS binaries to `$out/bin` to match the file tree of the Open vSwitch package. This also helps with running the `ovn-ctl` and `ovs-ctl` scripts.
* Added more OVS binaries needed by `ovs-ctl`.
* We have to keep the `system-id.conf` file between reboots and package upgrades, so I set the sysconfig directory to `var/lib` because it seems to me that nixpkgs should not create files in `/etc`.

These changes allowed me to successfully set up Incus with a standalone OVN network. I was able to create an OVN network, attach a container to it, and ping the internet. To do so, I used this Nix module that I wrote: [nixos-ovn-module](https://github.com/positiveEV/nixos-ovn-module). This module creates OVS services, as I unfortunately was not able to fix the OVS build in the OVN package to use the NixOS Open vSwitch module.
For reference the issue is the lack of git submodule awareness in nix-build, which does not seem to provide a way to set the variables we need to pass to the OVS autoconf. This results in multiple path issues in the OVS binaries that prevent me from using the Open vSwitch module with the OVN package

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
GitHub: https://github.com/NixOS/nixpkgs/pull/378038
base-commit: b8187ec3addf1a46471453d4ebddd30ae1536fc4
