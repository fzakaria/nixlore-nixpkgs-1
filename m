From: "codgician" <codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] nixos/waagent: init module
Date: Thu, 05 Dec 2024 14:48:17 +0000
Message-ID: <362101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362101
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds a module for [waagent](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/wa/waagent/package.nix) (Windows Azure Linux Agent), providing `services.waagent` option. With this change, the options available in `waagent.conf` could be defined using `services.waagent.settings`, which fix #272460.

The format of `waagent.settings` follow: https://learn.microsoft.com/en-us/azure/virtual-machines/extensions/agent-linux#configuration:

* Typed options included in the module are a subset of the publicly documented ones in above link. I left out ones that may not be properly supported in NixOS due to its immutable nature (mostly Provisioning options, and they should be covered by cloud-init anyway in default configuration).
* Users are still able to declare these options due to `settings` has a type of `freeform`.

Below provides an example of `services.waagent` (used as test) with further explanations in comments:
```nix
services.waagent = {
  enable = true;
  package = pkgs.waagent;
  # Allow defining extraPackages to add binaries into waagent's PATH environment
  extraPackages = [ pkgs.btrfs-progs ];
  # Settings are kept in alignment of waagent.conf options.
  # Undocumented options that are not explicitly defined in the module are also accepted for flexibility.
  settings = {
    Provisioning = {
      # Boolean values will be converted to "y" or "n"
      Enable = false;
      Agent = "waagent";
      DeleteRootPassword = false;
      RegenerateSshHostKeyPair = false;
      SshHostKeyPairType = "ed25519";
      MonitorHostName = false;
    };
    ResourceDisk = {
      Format = false;
      # List values will be concatenated with comma
      MountOptions = [
        "compress=lzo"
        "mode=0600"
      ];
    };

    # int values will also be converted to string
    OS.RootDeviceScsiTimeout = 300;

    # null values will make the option omitted in generated waagent.conf
    HttpProxy = {
      Host = null;
      Port = null;
    };

    CGroups = {
      # Declaring undocumented options are also supported
      EnforceLimits = false;
      # Empty lists will also be omitted
      Excluded = [];
    };
  };
};
```
The resulting `/etc/waagent.conf` of above definition should be:
```ini
AutoUpdate.Enable=n
CGroups.EnforceLimits=n
Logs.Verbose=n 
OS.EnableRDMA=n
OS.RootDeviceScsiTimeout=300
Provisioning.Agent=waagent
Provisioning.DeleteRootPassword=n
Provisioning.Enable=n
Provisioning.MonitorHostName=n
Provisioning.RegenerateSshHostKeyPair=n 
Provisioning.SshHostKeyPairType=ed25519
ResourceDisk.EnableSwap=n
ResourceDisk.FileSystem=ext4
ResourceDisk.Format=n
ResourceDisk.MountOptions=compress=lzo,mode=0600
ResourceDisk.MountPoint=/mnt/resource
ResourceDisk.SwapSizeMB=0
```
Some other notable changes include:

* Updated `waagent.service` definition referencing [unit tests of Azure/WALinuxAgent](https://github.com/Azure/WALinuxAgent/blob/7065e816d1187c472ecce899341fdc22fa000667/tests/data/init/walinuxagent.service#L4)
* Added deprecation warning for existing `azure-agent.nix` (which is not imported automatically).
* Added test for ensuring the correctness of generated `/etc/waagent.conf`.
* Added `passthru.updateScript` for waagent package, and added myself as maintainer.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [x] `sandbox = true`
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [x] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/362101
base-commit: d88cb592e976c49754453da8ba26f48df4d67fbf
