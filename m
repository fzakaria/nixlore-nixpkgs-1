From: "jackwilsdon" <jackwilsdon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: networkd RouteTable required to be an int
Date: Wed, 14 Feb 2024 15:57:48 +0000
Message-ID: <288811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288811
X-GitHub-Login: jackwilsdon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The networkd module requires `RouteTable` to be an int:

https://github.com/NixOS/nixpkgs/blob/ceef74d11f9d836129d643d37ce9912cabcd0123/nixos/modules/system/boot/networkd.nix#L838-L839

However the [`systemd.network` documentation](https://www.freedesktop.org/software/systemd/man/latest/systemd.network.html#RouteTable=num) indicates it can also be a string:

>The table identifier for DHCP routes. Takes one of predefined names "default", "main", and "local", and names defined in RouteTable= in [networkd.conf(5)](https://www.freedesktop.org/software/systemd/man/latest/networkd.conf.html#), or a number between 1…4294967295.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Set `systemd.network.networks."10-example".dhcpV4Config.RouteTable` to a string
2. See `error: cannot compare a string with an integer` error

The error is actually caused by the `assertRange` check, as it's trying to compare a string to an integer.

### Expected behavior
`RouteTable` should be allowed to be an int or a string

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.76, NixOS, 24.05 (Uakari), 24.05.20240212.2d627a2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(jack): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/288811
