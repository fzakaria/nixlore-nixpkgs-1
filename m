From: "ferrine" <ferrine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: zerotier-systemd-manager
Date: Wed, 19 Mar 2025 10:29:35 +0000
Message-ID: <391247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/391247
X-GitHub-Login: ferrine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the package

zeronsd package provide dns for zerotier network, but no package in nixpkgs allowes to actually make use of it.

https://github.com/zerotier/zerotier-systemd-manager/ 

solves this issue with a service that monitors changes and updates dns periodically



### Upstream homepage

https://github.com/zerotier/zerotier-systemd-manager/

### Source URL

https://github.com/zerotier/zerotier-systemd-manager/

### License

BSD-3-Clause license

### Platforms

x86_64-linux, aarch64-linux

### Additional context

I've built this package for my personal use

{
  lib,
  buildGoModule,
  fetchFromGitHub,
}:

buildGoModule rec {
  pname = "zerotier-systemd-manager";
  version = "0.4.0";

  src = fetchFromGitHub {
    owner = "zerotier";
    repo = "zerotier-systemd-manager";
    rev = "v${version}";
    hash = "sha256-vq6AqrA9ryzLcLEsPD2KbBZhF5YjF48ErIWb8e3b9JI=";
  };

  vendorHash = "sha256-40e/FFzHbWo0+bZoHQWzM7D60VUEr+ipxc5Tl0X9E2A=";

  ldflags = [
    "-s"
    "-w"
  ];

  meta = {
    description = "Manages systemd per-interface DNS resolution for zeronsd";
    homepage = "https://github.com/zerotier/zerotier-systemd-manager";
    license = lib.licenses.bsd3;
    maintainers = with lib.maintainers; [ ];
    mainProgram = "zerotier-systemd-manager";
  };
}


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this package does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+package+%28new%29%22) or in [Nixpkgs Unstable](https://search.nixos.org/packages?channel=unstable).
- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+label%3A%220.kind%3A+packaging+request%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### For this package's maintainers:


Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/391247
