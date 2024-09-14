From: "rc-zb" <rc-zb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `akkuPackages.scheme-langserver` just doesn't work
Date: Sat, 14 Sep 2024 03:03:11 +0000
Message-ID: <341727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341727
X-GitHub-Login: rc-zb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The language server neither works nor reports errors with [Magic Scheme](https://github.com/ufo5260987423/magic-scheme) and [nvim-lspconfig](https://github.com/neovim/nvim-lspconfig).

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix profile install nixpkgs/nixos-unstable#akkuPackages.scheme-langserver`
2. Install Magic Scheme and nvim-lspconfig from their official source.
3. Configure nvim-lspconfig with `require('lspconfig').scheme_langserver.setup({})`
4. Open a Scheme file with VSCodium or Neovim and type `(def` or something.
5. Nothing happens.

### Expected behavior
Some auto-completion should be popped up. Or the editors should report some errors.

### Notify maintainers
@konst-aa

### Metadata
```console
~ 
❯ nix shell nixpkgs/nixos-unstable#nix-info --command nix-info -m
error: attribute 'currentSystem' missing

       at «string»:1:1:

            1| builtins.currentSystem
             | ^
 - system: `0`
 - host os: `Linux 6.6.48, NixOS, 24.05 (Uakari), 24.05.20240910.44a71ff`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `not found`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/341727
