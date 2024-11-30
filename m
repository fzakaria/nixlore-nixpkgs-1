From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Documentation: systemd network targets lack official best practices
Date: Sat, 30 Nov 2024 13:46:57 +0000
Message-ID: <360428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360428
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

There is no NixOS related documentation practice for systemd's network targets.
While there is [some upstream systemd documentation on *network-online.target*](https://systemd.io/NETWORK_ONLINE/) that documentation does not hold up for a lot of auxiliary services.

For instance consider interface renaming which may happen via *udev* or *systemd-networkd*, and interface creation which may depend on Wireguard or other encapsulation mechanisms or bridges which also would fall pretty much in the domain of *systemd-networkd*.
Then also consider services which require those interfaces to already exist (#360393) or which use those interfaces to provide *network-online.target* (such as *bird*).

On the distro side of things there are several steps that roughly happen in this order (by far not exhaustive and I'm really struggling here tbh):

- hardware initialisation (when firmware loading is involved this may be delayed well past kernel init)
- udev magic and interface renaming
- interface creation (requires renaming in case of bonding or bridging)
- firewall services (which might be considered critical enough to happen before interfaces are brought up)
- services required for Link Layer (NDP, tinc, and friends)
- link activation and address assignment
- services required for Internet Layer (bird, wireguard, and friends)
- DNS availability (technically covered by *nss-lookup.target*)

Depending on which service you are you may need to depend on any one of those, however half of those do not have units AFAIK, and there is no documentation that tells you what to depend on in practice.

Problems here are of course:

- different networking tools have different capabilities
  - some are just started and considered to be running
  - others may be able to at least use `Type=notify` to signal that the basic setup has happened
  - tools like systemd-networkd have an OperationalState per interface, which other tools like systemd-resolved seemed to largely ignore last time I checked
- *network-online-wait* doesn't work in some use-cases (e.g. ECMP situations when interfaces do not have public/routable addresses which is what systemd assumes)
- DNS is mostly ignored at large (#360386)
  - DNS being configured and DNS being available are two different things
- upstream units tend to fit the simplest and ideal setup (single network interface, single address family)
- the [suggestion of moving things into initrd](https://github.com/NixOS/nixpkgs/blob/8fe12bdf8c64036e19f11efce8bb6cd2ba160b18/nixos/doc/manual/configuration/renaming-interfaces.section.md#L50-L55) doesn't always work especially when containers or namespaces are involved
- systemd dependencies do not integrate with networking daemons, even systemd-networkd (unless you were to use a `network-online-wait@.service` kind of thing to depend on them individually)
- while NixOS has a lot more influence over these things when using *network.interfaces*, [users are advised to use *systemd-networkd*](https://github.com/NixOS/nixpkgs/blob/4e0999e058f1e25673eb1a8024f9953e1d1da11f/nixos/modules/tasks/network-interfaces.nix#L647-L649), which does have most of the above issues
- `nixos-rebuild (switch|test)` being a thing means that these dependencies need to be honoured on boot and when switching
- dependency cycles in systemd are broken at runtime by just removing an edge in the dependency graph which can render the system *sometimes* unbootable (#360426)
  - this manifests a lot more as soon as users have to insert intermediate units (such as extra *network-online-wait*) to make units wait as there is no check for this and no guide for how to do this at the moment

## Proposal

Some people who have worked a lot with network related things on Linux should take a look at the different stages of network configuration and come up with something.
In the end it doesn't matter whether that is a documentation page which lists all currently available network related targets and when they should be used, or whether it's a largely exhaustive list of targets which have names that are concise enough to figure out when to use them (what is *network-pre.target* even?) to replace the classic ones.

In the end there should be documentation that clearly states which target fulfills which requirement, in what order they happen, and ideally also additional units which can optionally be used or modified by users to adjust to their specific setup (like hard-depending on DNS being available or having a specific service wait for a specific interface).

## Checklist

- [x] checked [latest Nixpkgs manual] \([source][nixpkgs-source]) and [latest NixOS manual] \([source][nixos-source])
- [x] checked [open documentation issues] for possible duplicates
- [x] checked [open documentation pull requests] for possible solutions

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc
[latest Nixpkgs manual]: https://nixos.org/manual/nixpkgs/unstable/
[latest NixOS manual]: https://nixos.org/manual/nixos/unstable/
[nixpkgs-source]: https://github.com/NixOS/nixpkgs/tree/master/doc
[nixos-source]: https://github.com/NixOS/nixpkgs/tree/master/nixos/doc/manual
[open documentation issues]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+label%3A%229.needs%3A+documentation%22
[open documentation pull requests]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+documentation%22%2C%226.topic%3A+documentation%22

---
GitHub: https://github.com/NixOS/nixpkgs/issues/360428
