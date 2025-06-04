From: "komar007" <komar007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linuxKernel.packages.linux: black screen/freeze after wake up from hibernate on amdgpu/framework laptop 13
Date: Wed, 04 Jun 2025 14:40:24 +0000
Message-ID: <413932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413932
X-GitHub-Login: komar007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Previous Stable (24.11)

### Describe the bug

After an upgrade from 24.11 to 25.05, my framework laptop 13 with Ryzen 5 7640 and amd gpu stopped waking up from hibernate. After wake up, the screen is disabled, but the system may be operational underneath, as re-hibernating with the power button works (next wake up from hibernate leads to the same effect).

The problem still persists on nixpkgs-25.05 (as of a few days ago).

I have bisected nixpkgs after the failed upgrade and the direct cause of this problem is https://github.com/NixOS/nixpkgs/commit/a89704599283295bbbbd78ab800884311d2bf890 which upgrades the kernel from 6.6.91 to 6.6.92.

Next, I bisected the kernel and the direct commit causing the issue is:
https://git.sceen.net/linux/linux-stable.git/commit/?id=35559ebcdc899045208f411be0cd8c18ca35b1d1
related to this issue: https://gitlab.freedesktop.org/drm/amd/-/issues/4178

A recent comment suggests it may be a kernel bug. I am not sure if it is fixed already.

I am leaving this description here in case someone else comes across the same problem.

### Steps to reproduce

Clone my NixOS config https://github.com/komar007/komar-os/commit/d6f88a8912e3e9ac5b50815b61e950291b1663fe
and install with:

```
sudo nixos-rebuild switch --flake .#framework
```

### Expected behaviour

Waking up from hibernate should leave the system with the screen turned on

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.91, NixOS, 25.05 (Warbler), 25.05.20250528.7282cb5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/01635adignbizr4nyz5lpawkrxn4n4g8-source`
```

### Notify maintainers

@K900 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/413932
