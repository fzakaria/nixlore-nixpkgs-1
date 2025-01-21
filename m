From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Add Hetzner Cloud image builder
Date: Tue, 21 Jan 2025 14:42:35 +0000
Message-ID: <375551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375551
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds a config and some scripts to build images for Hetzner Cloud. (NOTE: Not the dedicated server products.)

Hetzner currently doesn't really have a public image repository, but this is helpful in building snapshots you can use in your own project. I needed a base for this myself, and thought it be useful to bring it back into NixOS.

(I do wonder if we can work with Hetzner to get listed among the official images. I believe those also have faster startup. Starting from a snapshot takes a minute or two.)

To get there, this packages [hcloud-upload-image](https://github.com/apricote/hcloud-upload-image), which basically boots a machine in rescue mode, writes the image to disk, then creates the snapshot.

It also packages [systemd-network-generator-hcloud](https://github.com/stephank/systemd-network-generator-hcloud), which is a tool I wrote to configure the network based on metadata provided to the server. Notably, Hetzner does DHCPv4 just fine, but has no autoconfiguration for IPv6, which is what this provides. I also added some flags to the tool to dump metadata and userdata to files, so it can be available very early in the boot process for general use.

Some points that I'm unsure about:
- This uses systemd-boot on aarch64. I'm not sure if we'd rather have grub as a default, even for EFI.
- This uses systemd-networkd, to accomplish autoconfiguration. I think systemd-networkd is the future? But currently not the NixOS default.
- No handling of userdata currently. I believe EC2 images interpret it as a NixOS config, but also extract SSH host keys from it, and that makes the format feel hacky. (I generally disable this module myself, because I use userdata for other stuff.)
- No handling of cloud-init stuff. Some if it is Hetzner-specified, but there's also an input for it in the Hetzner Cloud console. I think this is mostly a concern if we want to get listed among the official images, to not confuse users.
- No support for root passwords provisioned by Hetzner, only SSH keys.

Tested both x86_64 and aarch64 images.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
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
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/375551
base-commit: d7b15d930f6acbdfae177a380a3b733bb1151512
