From: "AsPulse" <AsPulse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Document: The behavior of `NIXOS_OZONE_WL` is a bit unnatural and undocumented
Date: Sat, 24 Feb 2024 04:40:47 +0000
Message-ID: <291051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291051
X-GitHub-Login: AsPulse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem
- The behavior of the `NIXOS_OZONE_PLATFORM` (sorry if I didn't look hard enough) is not described in the manual.
- There is short description in [release notes](https://nixos.org/manual/nixos/stable/release-notes), but inaccurate.
> If you are using Wayland you can choose to use the Ozone Wayland support in Chrome and several Electron apps by setting the environment variable NIXOS_OZONE_WL=1 (for example via environment.sessionVariables.NIXOS_OZONE_WL = "1"). This is not enabled by default because Ozone Wayland is still under heavy development and behavior is not always flawless. Furthermore, not all Electron apps use the latest Electron versions.

In fact, this variable appears to work if it has some value in it, not just `1`.
I spent a lot of time investigating one Electron application, running it with `XWayland` and with `Wayland`, due to setting `NIXOS_OZONE_WL=0`. (Actually what I had to do is `unset NIXOS_OZONE_WL`)

## Proposal
- Describe the existence of this environment variable in the manual, not in the release notes.

And more I have two options and do not know which is better for me.
The first one feels like a natural behavior, but may lose a little of backward compatibility.
1. Changed implementation to enable only when `NIXOS_OZONE_WL=1`
2. Change the expression of document to say **set some value** in `NIXOS_OZONE_WL`.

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
GitHub: https://github.com/NixOS/nixpkgs/issues/291051
