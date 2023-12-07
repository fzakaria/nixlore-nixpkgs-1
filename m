From: "arduano" <arduano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Documentation: system.fsPackages
Date: Thu, 07 Dec 2023 07:14:36 +0000
Message-ID: <272619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272619
X-GitHub-Login: arduano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

There is unclear documentation for the exact purpose of `system.fsPackages`. The documentation doesn't seem to mention anything about it at all, and the description of the option mentions that the purpose is to "include filesystem packages". But the following two lines do the exact same thing:
```
system.fsPackages = with pkgs; [ sshfs hello ];
environment.systemPackages = with pkgs; [ sshfs hello ];
```
Both include sshfs correctly with it mounting on startup successfully, and both include the hello command. Both also seem to install to the same location (when I run `which hello`).

## Proposal

Clearly explain the difference in the two directives, or possibly deprecate `system.fsPackages` if it's redundant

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
GitHub: https://github.com/NixOS/nixpkgs/issues/272619
