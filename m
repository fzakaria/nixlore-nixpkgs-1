From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Documentation: Correct way to declare a systemd units that uses a templated unit
Date: Wed, 04 Dec 2024 17:41:47 +0000
Message-ID: <361822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361822
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

I declared a templated systemd unit named `systemd.services."foo@"` in NixOS. I wanted to re-use this template to write a handful of extra services, and tried to do so like so:
```nix
systemd.services."foo@bar".wantedBy = [ "multi-user.target" ];
```
This would fail upon restart with the journal logging the following:

> systemd[1]: foo@bar.service: Service has no ExecStart=, ExecStop=, or SuccessAction. Refusing.

Interestingly, running the service directly via CLI (doing `sudo systemctl start foo@foo.service`) would successfully activate it. I tried a different approach, by using the target directly:
```nix
systemd.targets."multi-user".wants = [ "foo@bar.service" ];
```
~~This worked as expected. Conceptually I understand why the former wouldn't work, though I think it should be made clearer either in the form of some documentation and/or assertions.~~ This has specific contexts where it doesn't work, I'll update with my specific use case + minimal example.

## Proposal

1. Perform an assertion if a unit is declared with `@` in its name following by any string.
	a. admittedly, I don't know how big the scope of this change would be, and if it would affect innocent units.
2. Add a description to `systemd.services.<name>` which talks about using templated units
	a. this one is preferrable as a less invasive change, if the above is too much.

## Checklist

- [x] checked [latest Nixpkgs manual] \([source][nixpkgs-source]) and [latest NixOS manual] \([source][nixos-source])
- [ ] checked [open documentation issues] for possible duplicates
- [ ] checked [open documentation pull requests] for possible solutions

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
GitHub: https://github.com/NixOS/nixpkgs/issues/361822
