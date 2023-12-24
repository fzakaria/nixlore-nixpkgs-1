From: "clefru" <clefru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] qemu-guest: Remove hwclock workaround as it breaks xtime on VMs.
Date: Sun, 24 Dec 2023 17:15:35 +0000
Message-ID: <276507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276507
X-GitHub-Login: clefru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Remove workaround from 2014 for a hwclock bug in qemu-kvm. The workaround is interfering with the guest kernels xtime in that `timedatectl` will always return "System clock synchronized: no" with this hack. This upsets the Prometheus node exporter.

I can't determine 100% whether the bug still exist. I have found no public reference for it. The [commit](https://github.com/NixOS/nixpkgs/commit/c704f6bb4e884c5c5670f08dd3f5daedd18d5772) adding the workaround sadly also has no link or other reference. However, there is a Hydra link leading to a failing installer test. This test passes with the workaround removed. So I assume that the qemu-kvm clock bug was fixed.

## Things done

Run a VM with this change and notice that timedatectl is now happy.

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [X] Tested:
  - Run `nix-build -A nixosTests.installer.simple` as the commit from 2014 links to a failing Hydra build from the installer.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/276507
base-commit: eb95ddc47bc00d39d69936ba20708d77aeeeb7c0
