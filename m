From: "quantum9Innovation" <quantum9Innovation@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Sleep (s2idle) no longer working
Date: Tue, 31 Dec 2024 07:09:52 +0000
Message-ID: <369584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369584
X-GitHub-Login: quantum9Innovation
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

My system only supports `s2idle` sleep mode, and after upgrading the `nixpkgs` input for my system configuration flake (on `nixos-unstable` channel), I am unable to set my computer to sleep. I'm quite sure this is not an error with my configuration, since it is the upgrading of the `nixpkgs` input that causes the sleep function to stop working.

For reference, the `github:nixos/nixpkgs` upgrade I performed was from `d70bd19e0a38ad4790d3913bf08fcbfc9eeca507` to `634fd46801442d760e09493a794c4f15db2d0cbb`.

## Steps To Reproduce

Steps to reproduce the behavior:

1. See https://github.com/quantum9Innovation/QuasarOS/tree/5560ffeec50ecc88d34df9ac8a722ec97c8c6d44 and https://github.com/quantum9Innovation/netsanet/tree/a97f4a4d847cdd3d0a7d1e4fe418833737c98257 for inputs
2. Build your system from the following flake:
```
{
  # This is the default QuasarOS on-device system configuration flake.
  # It loads your remote configuration,
  # in conjunction with the QuasarOS default configuration,
  # and builds your system environment.
  # You can change the versions of the inputs to revert
  # to previous system configurations.
  # However, you should keep this flake's lockfile,
  # so you can declaratively restore packages to previous versions if necessary.
  description = "On-device system configuration flake";

  inputs = {
    # QuasarOS
    quasaros.url = "github:quantum9innovation/quasaros/5560ffeec50ecc88d34df9ac8a722ec97c8c6d44";

    # User configuration
    config.url = "github:quantum9innovation/netsanet/a97f4a4d847cdd3d0a7d1e4fe418833737c98257";
  };

  outputs =
    {
      quasaros,
      config,
      ...
    }:
    {
      # Build the system
      nixosConfigurations.netsanet = (quasaros.make config).system;
    };
}
```
See repositories for exact hardware requirements (I use NVIDIA on Wayland).

## Expected behavior

Sleep was working with the previous version of `nixpkgs`, so it should continue to work with updated package sets.

See https://github.com/quantum9Innovation/QuasarOS/compare/2994dc0ef98528a9775da302b02e6e1e7591afa2..2c582d62a32d8aa647a53a0951f19fd742639b40 for the diff between the non-working and working versions of QuasarOS. I've started from the working commit and upgraded only the `nixpkgs` input, which resulted in the sleep function not working.

## Additional context

I have tried downgrading my Linux kernel (from `zen` to `6.11`), systemd, and changing from using offload mode to sync mode for my NVIDIA drivers.

## Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.2-zen1, NixOS, 25.05 (Warbler), 25.05.20241227.634fd46`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/zgzjib5vbxl9l2ridhjfvs1ll6lil8s6-source`
```
## Notify maintainers

I will attempt to bisect the `nixpkgs` commits to identify the offending commit so I can track down the package upgrade responsible for the lack of sleep functionality in later generations of my system.

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/369584
