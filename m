From: "Bert-Proesmans" <Bert-Proesmans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Windmill 1.410.3 -> 1.474.0
Date: Thu, 06 Mar 2025 16:04:10 +0000
Message-ID: <387629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387629
X-GitHub-Login: Bert-Proesmans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added an updater script to the windmill package and fixed+verified the interpreted script runtimes.
The package source is updated to latest release using the updater code.

# Discussion topics

Some choices were made for which I request feedback, but leaving these topics inconclusive should not block merging the changes.

## Python distribution footgun

Windmill changed from directly calling python with included pip distribution to using `uv`. `uv` dynamically manages python distributions and packages for the user, but the downloaded python binaries do not work on NixOS.

I have patched some `uv` calls, with the result that windmill runs python scripts as expected when the system python version matches the windmill instance settings. In other words, the windmill admin operator must configure a python version that matches the python used during package build.
This setting is required at initialisation and every time a new nixpkgs pull updates the python3 package to a new minor version (every one or two years?)

Suggestions to automate these steps welcomed.

## Rust runtime currently disabled

I'm not sure how to properly wrap rustc, cargo, cc, linker into a package so the windmill worker can construct a crate from the script. The cargo feature that enables the rust runtime on worker processes has been left as a comment.
Attempts to execute a rust script fail immediately with the message "rust feature is not enabled during build".

It should be possible to create a CC environment for static builds with rustc. Suggestions to enable the rust runtime welcomed.

# Updated components

## Updater script

The commits are ordered so the updater script can run to reproduce my results. The updater can be run manually from within the nixpkgs tree with command;
```shell
nix-shell maintainers/scripts/update.nix --argstr package windmill
```
## Build fixes

The windmill software build procedure has changed to improve build times. Their repository now has a flake with a defined devshell from where i took new dependencies for this package.

- Moved ui package to passthru for compatibility with updater script
- Moved V8 binary archive retrieval into seperate files (similar to deno package) for compatibility with updater script
- Added packages for new build requirements
- Added package attribute `withEnterpriseFeatures` (default: false) that builds windmill with enterprise features enabled**

**Note that most enterprise features are not implemented in the open sourced code. This approach can never lead to a functional equivalent build as the provided docker images!

## Runtime fixes

- Added working runtimes; bash, powershell, php, bun, deno, dotnet, go(?)
- Fixed flock dependency
- Fixed incorrect and changed version replacing hook
- Fixed changed approach to python package handling (system python -> uv)

Go runtime goes out of disk space during build, maybe this is related to the test-vm setup but have not dug deep into the issue.
Rust runtime support is incomplete and disabled.

## Testing

I tested manually both version 1.473.1 and 1.474.0 using a nixos-vm. Qemu forwards data on port 8001 to the host.
Browse to http://localhost:8001/ to open windmill. The community build does not implement the APIs for user management so you can skip the setup and test straight from within the admin workspace.

data and commands for testing
```nix
# configuration of test host
{ config, pkgs, lib, modulesPath, ... }:

{
  imports = [
    (modulesPath + "/virtualisation/qemu-vm.nix")
  ];

  services.windmill = {
    enable = true;
    serverPort = 8001;
    database.createLocally = true;
  };

  users.users.nixosvmtest.isNormalUser = true;
  users.users.nixosvmtest.group = "nixosvmtest";
  users.users.nixosvmtest.initialPassword = "test";
  users.groups.nixosvmtest = {};

  security.sudo.enable = true;
  security.sudo.wheelNeedsPassword = false;
  users.users.nixosvmtest.extraGroups = [ "wheel" "docker" ];

  virtualisation.qemu.networkingOptions = lib.mkForce [
    "-device e1000,netdev=net0"
    "-netdev user,id=net0,hostfwd=tcp:127.0.0.1:8001-:8001,\${QEMU_NET_OPTS:+,$QEMU_NET_OPTS}"
  ];

  virtualisation.vmVariant = {
    # following configuration is added only when building VM with build-vm
    virtualisation = {
      memorySize = 2048; # Use 2048MiB memory.
      cores = 3;
    };
  };

  networking.firewall.allowedTCPPorts = [
    8001
  ];
}
```
Save the file above as `windmill-test.nix` somewhere on your host. `/home/bert-proesmans/nixpkgs` is the location of my nixpkgs fork on the last commit of this PR.
```shell
NIX_PATH="nixpkgs=/home/bert-proesmans/nixpkgs" nixos-rebuild build-vm -I nixos-config="/home/bert-proesmans/nixpkgs/windmill-test.nix" --max-jobs 4 --show-trace
```
```text
..omitted..
building '/nix/store/6kcm2vhxf28w7ii9vikgr1r0s5155abh-etc.drv'...
building '/nix/store/m43ppnn2svg9lxhpywvkc2g3yjrw6w67-nixos-system-nixos-25.05pre-git.drv'...
building '/nix/store/q5sfaw9axkx05yhfv6vna6cmdhrihaqh-closure-info.drv'...
structuredAttrs is enabled
building '/nix/store/3h9plp8sn2xsv6yh96h61xdx2qai2m5s-run-nixos-vm.drv'...
building '/nix/store/8jhilz74nc1q3xrf1gp4iap2d8d8b5nj-nixos-vm.drv'...

Done.  The virtual machine can be started by running /nix/store/ky3s0sdz0r35l36hrvlcszr51kmp6n7r-nixos-vm/bin/run-nixos-vm
```
```shell
rm -f nixos.qcow2; /nix/store/ky3s0sdz0r35l36hrvlcszr51kmp6n7r-nixos-vm/bin/run-nixos-vm -nographic
```
## Untested

There are new functionalities added to the platform, these are untested.

- HTTP routes
- Websockets
- Postgres triggers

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
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/387629
base-commit: b4169ef93639accf45cdda218ddbf0db87558ac6
