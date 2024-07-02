From: "zalphoid" <zalphoid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Documentation: WakeOnLan dependency on systemd.network is not clear to users
Date: Tue, 02 Jul 2024 06:43:39 +0000
Message-ID: <323956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323956
X-GitHub-Login: zalphoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

Its not clear to users that `networking.interfaces.<name>.wakeOnLan` requires `systemd-networkd`

## Proposal

Relocate the current wakeOnLan configuration setting to a subset of `systemd.network` and provide an alternative that creates a oneshot per interface to enable the [policy](https://search.nixos.org/options?channel=24.05&from=0&size=50&sort=relevance&type=packages&query=networking.interfaces.%3Cname%3E.wakeOnLan.policy) the user specifies leveraging ethtool.

###### OR

1. Update the documentation to state that it leverages `systemd-networkd`, for example, `Whether to enable wol on this interface using systemd-networkd`.
2. Add a dependency on `systemd-networkd` and  warn users if they use `wakeOnLan` without it.

## Checklist

- [x] checked [latest Nixpkgs manual] \([source][nixpkgs-source]) and [latest NixOS manual] \([source][nixos-source])
- [x] checked [open documentation issues] for possible duplicates
- [x] checked [open documentation pull requests] for possible solutions

[latest Nixpkgs manual]: https://nixos.org/manual/nixpkgs/unstable/
[latest NixOS manual]: https://nixos.org/manual/nixos/unstable/
[nixpkgs-source]: https://github.com/NixOS/nixpkgs/tree/master/doc
[nixos-source]: https://github.com/NixOS/nixpkgs/tree/master/nixos/doc/manual
[open documentation issues]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+label%3A%229.needs%3A+documentation%22
[open documentation pull requests]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+documentation%22%2C%226.topic%3A+documentation%22

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/323956
