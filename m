From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linux-rpi: 6.6 kernel causes boot loop on Raspberry Pi 4
Date: Mon, 08 Jul 2024 08:55:54 +0000
Message-ID: <325473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325473
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
On my Raspberry Pi 4, upgrading from `6.1.63-stable_20231123` to `6.6.31-stable_20240529` causes a reset after 20-40s of uptime.

This is not a software-initiated reboot, as there are no kernel messages before it resets, even with `loglevel=7`.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Update to a recent `nixos-unstable` revision
2. Activate new NixOS version
3. Reboot

### Expected behavior
When booting my Raspberry Pi 4 with `6.6.31-stable_20240529` it should just run indefinitely just like with `6.1.63-stable_20231123`

### Screenshots
N/A

### Additional context
My current workaround is to just use the kernel from `nixos-24.05` like this:

```nix
{inputs, pkgs, ...}: {
  boot.kernelPackages = inputs.nixpkgs-stable.legacyPackages.${pkgs.system}.linuxKernel.packages.linux_rpi4;
}
```

This was caused by #292880

### Notify maintainers

@peat-psuwit

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 6.1.63, NixOS, 24.11 (Vicuna), 24.11.20240703.9f4128e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.4`
 - channels(root): `"nixos-22.11.3299.9ef6e7727f4"`
 - nixpkgs: `/etc/nix/channels/nixpkgs`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/325473
