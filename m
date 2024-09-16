From: "shelvacu" <shelvacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] zfs: Make latestCompatibleLinuxPackages always point at a vanilla kernel
Date: Mon, 16 Sep 2024 00:59:13 +0000
Message-ID: <342176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342176
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As it was before, this would filter all available kernel packages and pick the one with the highest version that was supported by zfs. This included variants like linux_libre and linux_rt. When multiple kernels of the same version were available, the choice of which one was selected was ill-defined (determined by ordering of attrs I think).

The result was that while zfs support was lagging behind the latest LTS, this almost always pointed at a mainline kernel, but since 636134b8ed2112412c1da441b4cc4d47a24e3bd3 it pointed at a linux_libre. This is effectively a breaking change, so should be avoided.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
- [X] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
    - ran `nix-build -A nixosTests.zfs`
- [X] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/342176
base-commit: d43d78b0b0fe6124c8ac77ee515cff54118cb0bf
