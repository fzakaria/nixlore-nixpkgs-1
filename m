From: "konradmalik" <konradmalik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] roslyn-ls: init at 4.10.0-2.24102.11
Date: Thu, 01 Feb 2024 21:37:56 +0000
Message-ID: <285645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285645
X-GitHub-Login: konradmalik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

VSCode [C# Dev Toolkit](https://github.com/dotnet/vscode-csharp) released [in 2023 ](https://devblogs.microsoft.com/visualstudio/announcing-csharp-dev-kit-for-visual-studio-code/) introduced a new roslyn-based LSP server.

In this PR I propose to introduce this underlying LSP server to nixpkgs.
`roslyn-ls` is already integrated in neovim [via a new plugin](https://github.com/jmederosalvarado/roslyn.nvim) as well [an ongoing effort to integrate it into emacs](https://github.com/emacs-lsp/lsp-mode/pull/4279).

There is also a [thread in nvim-lspconfig](https://github.com/neovim/nvim-lspconfig/issues/2657) that can also shine a bit of light on the history of this server.

The release process of this server is a bit convoluted, but my TL;DR understanding is:
- the server is hosted in [dotnet/roslyn](https://github.com/dotnet/roslyn) repository
- dotnet/roslyn repo creates a tag VSCode-CSharp-2.16.24 which builds this server and pushes it to nuget (not sure about that but such tags are being created on that repo and the server is for sure published to nuget)
- version of the server is based on the general roslyn version, not vscode-csharp version
- dotnet/vscode-csharp bumps the roslyn-ls version and tags a new release - 2.16.24 (also not sure about that but tags in vscode-csharp match tags in dotnet/roslyn)

Also related to naming - wanted to use `roslyn` but it's already used in nixpkgs so I went with `roslyn-ls`.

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
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) (or backporting [23.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md) and [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/285645
base-commit: 1305ef081234198b45879c89d36cd3dba5dc77e7
