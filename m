From: "PastMoments" <PastMoments@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add Hyper-V fixes, and Enhanced Guest support option
Date: Sun, 31 Mar 2024 05:44:02 +0000
Message-ID: <300418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300418
X-GitHub-Login: PastMoments
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This change makes various changes supporting NixOS usage as a Hyper-V guest.

**Hyper-V Guest changes:**

NixOS on Hyper-V didn't work "out of the box" for me with any WM. With some digging I found https://github.com/NixOS/nixpkgs/issues/57290#issuecomment-1956812230. I found that adding `blacklistedKernelModules = [ "hyperv_fb" ];` to use hyperv_drm instead was the only thing that was needed to solve this issue.

I then added support for Hyper-V's Enhanced Guest sessions, which is needed for audio/clipboard/etc. These are hidden behind the `enhancedSession` option.

**xrdp changes:**

Since Hyper-V uses RDP for its Enhanced Guest sessions, changes were made to the xrdp.nix package to support this.
Primarily, the `--port=3389` flag needed to be set to `--port=vsock://-1:3389`. The current implementation just supplies the `--port` flag, which also overrides the config file's option. Thus a code change here was needed.
See [the xrdp.ini comments](https://github.com/neutrinolabs/xrdp/blob/e73f26c7c1ce817c57c0999cf724c34c318967c3/xrdp/xrdp.ini.in#L22) for more information about possible ways to set this flag.
A `transportMode` and `address` option was added to be able to set these values, as well as support other xrdp setups. If they are set to `null`, then it follows the previous behaviour. The `transportMode` values were taken from the possible options that [xrdp_listen_pp](https://github.com/Belinsky-L-V/xrdp/blob/0b17739da06de8f9e84438ac638753fb80e5780b/xrdp/xrdp_listen.c#L558) handles.
See also https://github.com/neutrinolabs/xrdp/pull/1441 for information about `vsock://-1:3389`.

Nix's xrdp package currently only supports pulseaudio (using [pulseaudio-module-xrdp](https://github.com/neutrinolabs/pulseaudio-module-xrdp)). So an assertion was added with enhancedSession to ensure it's enabled. However there's a [pipewire-module-xrdp](https://github.com/neutrinolabs/pipewire-module-xrdp) that doesn't have a nix package yet? So a future change could add that pipewire support with xrdp by default.

**Previous work that I've referenced:**

https://github.com/NixOS/nixpkgs/pull/75581
https://github.com/NixOS/nixpkgs/issues/57290#issuecomment-1956812230
https://github.com/NixOS/nixos-hardware/pull/252

I'm not very experienced in the Nix ecosystem, I just really wanted to get it working with Hyper-V. It currently didn't work at all "out of the box". Please let me know about any issues or best practices I've missed.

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
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/300418
base-commit: 7848d6f048d38c42a8aeeff7fe7d36916ffb8284
