From: "Jeidnx" <Jeidnx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: repart image builder mkswap binary missing
Date: Mon, 09 Sep 2024 14:51:14 +0000
Message-ID: <340792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340792
X-GitHub-Login: Jeidnx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When using the image/repart module with a swap partition specified, the builder fails with the error `mkswap binary not available.`

### Steps To Reproduce
Steps to reproduce the behavior:
1. Include `nixos/modules/image/repart.nix` in a system configuration
2. Set `image.repart.partitions.swap.repartConfig.Type = "swap"`
3. Try to build `<system>.config.system.build.image`

### Expected behavior
The image is built successfully

### Additional context
This seems to be related to and was already mentioned in [issue #252991](https://github.com/NixOS/nixpkgs/issues/252991#issuecomment-1871631326).

I am using binfmt emulation to build for aarch64 on x86_64 incase it matters.
I tried adding util-linux to nativeBuildInputs, which didn't work.

### Notify maintainers
@nikstur @WilliButz

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.7, NixOS, 24.11 (Vicuña), 24.11.20240904.ad416d0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.92.0-dev-pre20240903-72589e7
System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux
Features: gc, signed-caches
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/340792
