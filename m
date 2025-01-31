From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] iperf2: 2.1.4 -> 2.2.1
Date: Fri, 31 Jan 2025 00:43:54 +0000
Message-ID: <378166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378166
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upgrade iperf2 to 2.2.1

## Things done

- Built on platform(s)
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [X] Tested, as applicable:
Tested on x86_64-linux

Used a overlay-unstable override as described here to pull in the iperf2 from the branch.
https://nixos.wiki/wiki/Flakes#Importing_packages_from_multiple_channels

The difference between the documentation and what I did, was that I used the URL to my branch/commit
    nixpkgs-unstable.url = "github:randomizedcoder/nixpkgs/8f146535307f0168d758fe6fee6f52663cb11695";

( I really should submit a PR for the documentation, cos it took a while to work out how to do this. Easy when you know how. )
```
[das@t:~/nixos/laptops/t]$ make
Hostnames match: t
sudo nixos-rebuild switch --flake .
[sudo] password for das:
warning: Git tree '/home/das/nixos' is dirty
warning: updating lock file '/home/das/nixos/laptops/t/flake.lock':
• Updated input 'nixpkgs':
    'github:randomizedcoder/nixpkgs/8f146535307f0168d758fe6fee6f52663cb11695?narHash=sha256-ixVjn/td%2BTUvsPyLAMZ/fbrwgdTXPZ7ZS4RBz9TUSK0%3D' (2025-01-31)
  → 'github:nixos/nixpkgs/59e618d90c065f55ae48446f307e8c09565d5ab0?narHash=sha256-B/7Y1v4y%2BmsFFBW1JAdFjNvVthvNdJKiN6EGRPnqfno%3D' (2025-01-29)
• Added input 'nixpkgs-unstable':
    'github:randomizedcoder/nixpkgs/8f146535307f0168d758fe6fee6f52663cb11695?narHash=sha256-ixVjn/td%2BTUvsPyLAMZ/fbrwgdTXPZ7ZS4RBz9TUSK0%3D' (2025-01-31)
warning: Git tree '/home/das/nixos' is dirty
building the system configuration...
warning: Git tree '/home/das/nixos' is dirty
evaluation warning: das profile: You have enabled hyprland.systemd.enable or listed plugins in hyprland.plugins but do not have any configuration in hyprland.settings or hyprland.extraConfig. This is almost certainly a mistake.
stopping the following units: accounts-daemon.service
NOT restarting the following changed units: display-manager.service
activating the configuration...
setting up /etc...
reloading user units for das...
restarting sysinit-reactivation.target
reloading the following units: dbus.service
restarting the following units: polkit.service
starting the following units: accounts-daemon.service
the following new units were started: libvirtd.service, run-credentials-systemd\x2dtmpfiles\x2dresetup.service.mount, sysinit-reactivation.target, systemd-tmpfiles-resetup.service

[das@t:~/nixos/laptops/t]$ iperf --version
iperf version 2.2.1 (4 Nov 2024) pthreads                         <---- woot woot it works
```
- [X] Tested basic functionality of all binary files (usually in `./result/bin/`)

- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module

- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/378166
base-commit: 5104a73f200b605de9ab020a625f5526b56064c5
