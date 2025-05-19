From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] doc: add `treefmt` reference for functions & options
Date: Mon, 19 May 2025 21:32:06 +0000
Message-ID: <408871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408871
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Followup to #406685

Introduce a `treefmt` package section to the nixpkgs manual, where its functions and options can be documented.

Currently `treefmt` has three public functions, `evalConfig`, `buildConfig`, and `withConfig`. These evaluate "treefmt modules", for configuring and/or wrapping treefmt.

They are documented in [pkgs/by-name/tr/treefmt/lib.nix](https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name/tr/treefmt/lib.nix) using RFC145 doc-comments. The default modules included in their module eval are in [pkgs/by-name/tr/treefmt/modules](https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name/tr/treefmt/modules), and are documented using option descriptions.

This PR includes the doc-comments in the manual in the same way that [`lib` is documented](https://nixos.org/manual/nixpkgs/unstable/#sec-functions-library); using [`nixdoc`](https://github.com/nix-community/nixdoc). The module options are documented in the same way as [top-level pkgs config](https://nixos.org/manual/nixpkgs/unstable/#sec-config-options-reference), using `nixosOptionsDoc`.

Screenshot
![image](https://github.com/user-attachments/assets/3e4d3907-3c17-4b80-a5b8-62b6d749e0bb)

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [Nixpkgs 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes/rl-2511.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/doc/manual/release-notes/rl-2505.section.md) Nixpkgs Release notes)
- [NixOS 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2511.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) NixOS Release notes)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

## cc

`treefmt` maintainers: @brianmcgee @zimbatm
formatting team: @NixOS/nix-formatting

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/408871
base-commit: 8d0274556b6d3b6f43dc1fc978d274765ba3bbc7
