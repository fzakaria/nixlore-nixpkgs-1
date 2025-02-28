From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/12] postgresql: provide PL/Perl, PL/Python and PL/Tcl as packages
Date: Fri, 28 Feb 2025 18:12:47 +0000
Message-ID: <385859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385859
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This follows up on https://github.com/NixOS/nixpkgs/pull/372655#issuecomment-2583632238 and allows this:
```
postgresql.withPackages (pgps: [ pgps.plpython3.withPackages (pyps: [ pyps.base58 ]) ])
```
The same is done for `plperl` and `pltcl`.

While the extensions are split at run-time, they are still built in the main `postgresql` build and only stored in separate outputs. This allowed me to enable them by default, which has the following benefits:
- Those code paths are tested, they were not before. Neither `tclSupport` nor `perlSupport` worked properly before.
- Users avoid rebuilds when actually using them.
- They are not provided out of the box, reducing the attack surface for stuff like https://www.postgresql.org/support/security/CVE-2024-10979 (and if only by being able to confidently say "nope, I don't have it installed").

This is a breaking change for users of `pythonSupport`.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] x86_64-darwin
  - [x] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [x] `sandbox = relaxed`
- [x] Tested, as applicable:
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [x] (Package updates) Added a release notes entry if the change is major or breaking
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/385859
base-commit: 4b631f71010404223d48c87cd042b4de1d67b095
