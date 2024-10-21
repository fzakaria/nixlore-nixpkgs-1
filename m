From: "0xf09f95b4" <0xf09f95b4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] networkmanager: use PATH to search for binaries instead of hard-coding store paths
Date: Mon, 21 Oct 2024 09:49:21 +0000
Message-ID: <350199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350199
X-GitHub-Login: 0xf09f95b4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

this PR is a set of changes to NetworkManager with the general goal of reducing closure size. The default size of NetworkManager's closure is currently 500 MB, half of that closure being openconnect which pulls in all of GTK3, including X and wayland libs.

The main reason for the closure size is the general behavior of NetworkManager and its libs to search for needed binaries in standard FHS paths.

[This was already remarked upon when the package was originally built many years ago.](https://github.com/NixOS/nixpkgs/blob/f6bdbd1605b17cfbd8af51ba68db779e130d54b3/pkgs/tools/networking/networkmanager/default.nix#L72)

These needed binaries include:

* `openconnect`
* `iptables`
* `nftables`
* `dnsmasq`
* `dhcpcd`
* ...

The approach of this PR is to patch NetworkManager so needed binaries are searched for in the `$PATH` of the running binary instead of some pre-defined and hard-coded dependency paths. It adds a `nm_utils_find_in_path_env` function to `nm_utils.h` which searches for binaries in the path. Additionally, the firewall-helper functions in `nm-firewall-utils.c` were modified to allow runtime-detection of `nftables` or `iptables` binaries.

To make this work, the NetworkManager NixOS module also needed to be touched to add missing paths to the systemd service's `$PATH` variable and to the general environment's system packages. The reason for the global addition is that the
`nmcli` or `nmtui` tools pull in the NetworkManager library and use those functions to search for binaries. If you then, for example, add an openconnect VPN and try to connect, they will search for the `openconnect` binary in their PATH as well.

Alternatively, we could consider using a [wrapper](https://nixos.org/manual/nixpkgs/stable/#fun-makeWrapper) instead and add those paths directly.

With the given changes, the closure size is halved to about 250 MB. By disabling modemmanager, another 25MB can be saved. One additional, smaller change, is the ability to build the `NetworkManager` package without `modemmanager`. This would fit nicely with https://github.com/NixOS/nixpkgs/pull/316824.

I've also extended existing tests for NetworkManager to test that the given changes work correctly (meaning the needed binaries are found).

Some additional work is still required on this PR but I'm very interested in feedback towards this approach before continuing to work on this. Some of the required work is:

* Modifying plugins and services (such as the `NetworkManager-ensure-profiles` service) to improve compatibility with this approach.
* Adding a few additional tests to make sure that `openconnect` and other plugins continue to work properly.
* Check that dependencies that might start or interact with NM or its libs are still functioning properly.
* Document extensively ;)

Our main use-case for this change is that we use NetworkManager in a constrained environment without a graphical user interface. Currently, we rebuild NM to be more minimal but with this approach we could start using the upstream NM again.

In a future PR, I'd would also be interested in modularizing the nm-module further to allow us to disable more features generally, such as openconnect.

Thanks!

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
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/350199
base-commit: 2e85e45a3bf1da300587628ea793e15a79c057f8
