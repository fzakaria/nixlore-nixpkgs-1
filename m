From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "nixos/nginx: not "before" ACME certs using DNS validation"
Date: Sat, 15 Feb 2025 19:43:55 +0000
Message-ID: <382401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382401
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 03122b43c8380bc8671640e5bbd1aa9fec938b5e.

Consider the following setup:

* a.example.com uses the HTTP-01 challenge.
* b.example.com uses the DNS-01 challenge (and creates a wildcard cert for *.b.example.com).

This results in the following dependency cycle:

    ┌──────────────────┐    ┌─────────────────────┐
    │acme-b.example.com│◄───┼acme-account-X.target│
    └─────┬────────────┘    └───────▲─────────────┘
          │                         │
          │                         │
    ┌─────▼───────┐         ┌───────┼──────────┐
    │nginx.service┼─────────►acme-a.example.com│
    └─────────────┘         └──────────────────┘

* `acme-account-X.target` runs *after* `acme-a.example.com` (this is the "leader", i.e the cert that gets created first without other challenges in parallel to create the LE account without a race condition).

* `acme-account-X.target` is scheduled to be reached *before* `acme-b.example.com`.

* Because of the change I'm suggesting to revert, `acme-a.example.com` and `acme-b.example.com` are scheduled after/before `nginx` which is the reason for this cycle.

  This is only the case if the "leader" ACME unit (i.e. the cert for the first host - alphabetically sorted) is using the HTTP-01 challenge.

When all these units are started in one transaction (e.g. when `multi-user.target` is started), this cycle gets noticed by systemd.

---

cc @ThinkChaos

@NixOS/acme would you be OK with a backport?

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/382401
base-commit: a93b0806cc75ab6074764f86d7c145779625b189
