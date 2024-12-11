From: "max06" <max06@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: systemd-networkd: Can't set dhcp hostname
Date: Wed, 11 Dec 2024 11:18:47 +0000
Message-ID: <364198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/364198
X-GitHub-Login: max06
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

Systemd-networkd fails setting the dhcp-acquired hostname due to `Access denied`.

## Steps To Reproduce

Steps to reproduce the behavior:

1. Either don't define `networking.hostName` (defaults to `nixos`; not documented) or use `networking.hostName = ""`.
2. Enable `networking.useDHCP` and `networking.useNetworkd`
3. Check `journalctl -u systemd-networkd`

## Actual behaviour
```
Dec 11 11:06:14 nixos systemd[1]: Started Network Configuration.
Dec 11 11:06:14 nixos systemd-networkd[53495]: ens18: Configuring with /etc/systemd/network/99-ethernet-default-dhcp.netw>
Dec 11 11:06:14 nixos systemd-networkd[53495]: ens18: DHCPv4 address 192.168.27.201/24, gateway 192.168.27.1 acquired fro>
Dec 11 11:06:14 nixos systemd-networkd[53495]: Could not set hostname: Access denied
```
## Expected behavior

The hostname should be set.

## Screenshots

## Additional context

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.63, NixOS, 25.05 (Warbler), 25.05pre-git`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `not found`
 -
## Notify maintainers

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/364198
