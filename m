From: "codgician" <codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] prl-tools: init Rosetta support
Date: Wed, 14 Aug 2024 16:35:15 +0000
Message-ID: <334661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334661
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This PR contains a one-liner change to also install `prlbinfmtconfig.sh` from parallels guest tools. `prlstoold` would mount rosetta binaries to `/media/psf/RosettaLinux/` and invoke this script to register `binfmt`. As per my testing, existing patches seem enough to get this script working and get rosetta correctly registered in `binfmt`:

![image](https://github.com/user-attachments/assets/170f05fa-2574-4517-a704-b96bf44d1e0f)

~~⚠️ However I am not able to test it end to end due to I am running macOS Sequoia Beta on my only Mac. In my current environment Rosetta doesn't even work on official Ubuntu image provided by Parallels. So **marking this PR as draft** and welcome testers.~~

Tested under help from @volfyd. See details in conversation.

Following snippet were also added to my nix configuration:
```nix
hardware.parallels = {
  enable = true;
  autoMountShares = true;
};

nix.settings = {
  extra-platforms = [ "x86_64-linux" ];
  extra-sandbox-paths =  [
    "/run/binfmt"
    "/media/psf/RosettaLinux"
  ];
};

# prlbinfmtconfig.sh would only register binfmt when systemd-binfmt.service is enabled.
# Following lines are added to ensure the service exists and is enabled when prlstoolsd.service runs
boot.binfmt.registrations.RosettaLinux = {
  interpreter = "/media/psf/RosettaLinux/rosetta";

  # The required flags for binfmt are documented by Apple:
  # https://developer.apple.com/documentation/virtualization/running_intel_binaries_in_linux_vms_with_rosetta
  magicOrExtension = ''\x7fELF\x02\x01\x01\x00\x00\x00\x00\x00\x00\x00\x00\x00\x02\x00\x3e\x00'';
  mask = ''\xff\xff\xff\xff\xff\xfe\xfe\x00\xff\xff\xff\xff\xff\xff\xff\xff\xfe\xff\xff\xff'';
  fixBinary = true;
  matchCredentials = true;
  preserveArgvZero = false;

  # Remove the shell wrapper and call the runtime directly
  wrapInterpreterInShell = false;
};
```
## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [x] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/334661
base-commit: 3f1f9de77cac506d53d10609b9a322f022e1fcc2
