From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Document channel branches and release channels
Date: Tue, 24 Oct 2023 20:55:01 +0000
Message-ID: <263230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263230
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

Currently the [NixOS Wiki page](https://nixos.wiki/wiki/Nix_channels) has some of the best information on how releases work.
Yet, it's extremely misleading with its page title and subtly wrong description of channels.

There is also [some information on NixOS release channels in the NixOS manual](https://nixos.org/manual/nixos/unstable/#sec-upgrading), but it just assumes that one knows what channels are and how they work.

## Proposal

- document release channels upstream in the [Nixpkgs contributor guide on the change propagation workflow](https://github.com/NixOS/nixpkgs/blob/35d87899f7c8f6fad50447301465d51b5dd87753/CONTRIBUTING.md#flow-of-merged-pull-requests)
- establish the relationship between release branches, "channel branches" (new term), and (release) channels
- link to the Nix manual for authoritative documentation on channels
  - still a bit messy at the moment, but all the information is there, somewhere):
    - https://nixos.org/manual/nix/unstable/command-ref/files/channels
    - https://nixos.org/manual/nix/unstable/command-ref/nix-channel

> - `release-`: the master of the release channels ; this is where all changes go in and accumulate until they are picked up by Hydra to be copied over nixos- or `nixpkgs-*`
> - `nixos-`: NixOS releases channel pointer (usage: NixOS)
> - `nixpkgs-`: Nixpkgs releases channel pointer (usage: macOS, non-NixOS usecases)
> - Hydra copies from `release-*` to `nixos-*` and `nixpkgs-*` depending on the situation (channel tests, etc.): https://status.nixos.org/
> - You push to `release-*`, you pull from `nixos-*` or `nixpkgs-*`
> - the main difference between the two channel branches is that `nixos-*` is built for NixOS test acceptance, e.g. booting NixOS, etc. and `nixpkgs-` is built for non-NixOS test acceptance, e.g. running the macOS Linux builder, etc.

Because this is such a vital part both for end users and daily operations, we don't want to keep it in the wiki -- in this case not because the information is likely to diverge as that stuff won't change any time soon, but because it's really important to get it right and perfectly clear. And change reviews on the Wiki are impractical.

Discussed with @NixOS/documentation-team (specifically @alejandrosame @proofconstruction @wamirez) and @RaitoBezarius.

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
GitHub: https://github.com/NixOS/nixpkgs/issues/263230
