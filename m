From: "lilioid" <lilioid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixos/networkmanager: add options to supply secrets to connection profiles based on secret files
Date: Fri, 01 Nov 2024 19:27:54 +0000
Message-ID: <352960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352960
X-GitHub-Login: lilioid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR adds nm-file-secret-agent ([homepage/repository](https://github.com/lilioid/nm-file-secret-agent/)) as a package as well as corresponding nixos options.
The program is a small agent that can supply secrets of connection profiles to NetworkManager by reading the contents of preconfigured files.

It is intended to work alongside the existing `networking.networkmanager.ensureProfiles.profiles` options but in contrast to `networking.networkmanager.ensureProfiles.environmentFiles`, which requires an environment file in `KEY=value` format, the options introduced here enable using files that contain just the values.

## Development, Testing

The package and module definitions were developed in the packages repository ([link](https://github.com/lilioid/nm-file-secret-agent/blob/main/nix/module.nix)) and I am using them on my systems daily.
The module code was then copied to nixpkgs and tested by evaluating the configuration and checking that all generated files were the same. I, however, did not switch to the instantiated configuration as I prefer my systems to be based on a stable release channel instead of the current master branch.

## Examples

An example of the introduced options looks like the following code.
This will generate a `nm-file-secret-agent.service` systemd unit with a corresponding config file to supply a secret named *private-key* whenever NetworkManager asks for wireguard secrets of the *wgVpn* connection profile.
```nix
networking.networkmanager.ensureProfiles.secrets.entries = [
  {
    matchId = "wgVpn";
    matchType = "wireguard";
    matchSetting = "wireguard";
    key = "private-key";
    file = "/run/secrets/wg_vpn/privkey";
  }
];
```
## Implementation Description

The package is implemented as a small Rust system service which uses NetworkManagers [AgentManager](https://networkmanager.dev/docs/api/latest/gdbus-org.freedesktop.NetworkManager.AgentManager.html) & [SecretAgent](https://networkmanager.dev/docs/api/latest/gdbus-org.freedesktop.NetworkManager.SecretAgent.html) D-Bus APIs to respond to `getSecrets()` requests by NetworkManager with the content of certain files.
Which files exactly is determined by a config file given to the agent on startup.
In the case of nixos, the config file is of course generated through the introduced options.

## Compatibility Note

This PR only adds additional options as well as one package that does not affect running systems in any way. Neither by default option choices nor by any incompatible changes.

---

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
  - [ ] [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - [x] and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - [ ] or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/352960
base-commit: 275baaeee3b73087ef3de602c583e0b48399f551
