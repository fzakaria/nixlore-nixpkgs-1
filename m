From: "t-gebauer" <t-gebauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bumblebee: should not depend on broken nvidia_11_legacy390
Date: Fri, 14 Jun 2024 14:45:01 +0000
Message-ID: <319838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319838
X-GitHub-Login: t-gebauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

NixOS at 24.05 and above refuses to build `bumbleee`.
> error: Package ‘nvidia-x11-390.157’ in /nix/store/4jz704ypzh80nk0p00613dd7d0n1n9n3-nixos-24.05/nixos/pkgs/os-specific/linux/nvidia-x11/generic.nix:237 is marked as broken, refusing to evaluate.

### Steps To Reproduce
1. build `bumblebee`

### Expected behavior
No build failures.

### Additional context

The same issue exists for `primus`: https://github.com/NixOS/nixpkgs/issues/306786

The packages is marked as broken only for kernel versions 6.2 and above: https://github.com/NixOS/nixpkgs/commit/0b14e79f1ca4b1722d222d8a089f5ee961be1a91

Interesting is also, that for `bumblebee` (and `primus`) the `nvidia-x11` package is only required with `libsOnly = true`:
https://github.com/NixOS/nixpkgs/blob/cc54fb41d13736e92229c21627ea4f22199fee6b/pkgs/top-level/all-packages.nix#L35276
Could it be that in this context the package is not actually broken even at kernels above 6.1?

### Workaround

Pin the kernel to version 6.1.
However, the usual `boot.kernelPackages` way does not work (why?).
But overriding the default `linuxPackages` attribute with an overlay works:
```
  nixpkgs.overlays = [
    (self: super: { linuxPackages = super.linuxPackages_6_1; })
  ];
```
### Notify maintainers

@abbradar

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.93, NixOS, 24.05 (Uakari), 24.05.1409.cc54fb41d137`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/319838
