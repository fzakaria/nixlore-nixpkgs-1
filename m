From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: prometheus smokeping exporter unit should depend on network and DNS being available
Date: Sat, 30 Nov 2024 11:39:21 +0000
Message-ID: <360386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360386
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

As [the smokeping exporter does not support resolving IPs after an initial failure](https://github.com/SuperQ/smokeping_prober/issues/68#issuecomment-1114175097) it stands to reason that it should not be started after just `network.target` but specifically `network-online.target` as well as `nss-lookup.target` (which depends, for instance, on *systemd-resolved*).

## Steps To Reproduce

Steps to reproduce the behavior:

1. use the exporter with a DNS target
1. have your DNS resolution come up after the exporter due to whatever delay in network configuration such as a slow RA/DHCP (to emulate/reproduce this you can just stop whatever you're using, e.g. unbound, systemd-resolved, and then restart the exporter)
1. the exporter will fail to resolve and die

Or on a more theoretical level:
```console
% systemctl show prometheus-smokeping-exporter.service -p After
After=systemd-tmpfiles-setup.service sysinit.target system.slice network.target -.mount systemd-journald.socket tmp.mount basic.target
```
## Expected behavior

The exporter starts as soon as the system is in a state where the exporter can actually work (i.e. after the named units).

## Additional context

There are a number of other issues with the DNS resolution of the exporter already (such as no re-resolution when DNS changes, no TTL handling) which is why using IP addresses is preferred to DNS records anyway.
However this should not prevent the exporter from being started at an appropriate time during boot.

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.60, NixOS, 24.11 (Vicuna), 24.11`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1-pre20241019-0d55205
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/benaryorg/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/benaryorg/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/benaryorg/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/benaryorg/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/as91jvwsr3vy8ahr9lqqvjfzfl2z336g-lix-2.91.1-pre20241019-0d55205/share`
 - nixpkgs: `/nix/store/idq1bmwwy9rlkc21hccvx42wlwpxsx1f-source`

## Notify maintainers

- @lukegb (as per last commit that wasn't for the entire subtree, which also happened to be the init commit)

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/360386
