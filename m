From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: kak-lsp
Date: Fri, 16 Aug 2024 21:59:27 +0000
Message-ID: <335251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335251
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of #332957.

### Steps To Reproduce

Steps to reproduce the behavior:
1. build kak-lsp

### Build log
```
kakoune-lsp> error[E0282]: type annotations needed for `Box<_>`
kakoune-lsp>   --> /build/kakoune-lsp-17.1.1-vendor.tar.gz/time/src/format_description/parse/mod.rs:83:9
kakoune-lsp>    |
kakoune-lsp> 83 |     let items = format_items
kakoune-lsp>    |         ^^^^^
kakoune-lsp> ...
kakoune-lsp> 86 |     Ok(items.into())
kakoune-lsp>    |              ---- type must be known at this point
kakoune-lsp>    |
kakoune-lsp> help: consider giving `items` an explicit type, where the placeholders `_` are specified
kakoune-lsp>    |
kakoune-lsp> 83 |     let items: Box<_> = format_items
kakoune-lsp>    |              ++++++++

```
### Additional context

Fails on unstable and master, tested with ee014a8258713744d11a10f9be56fcd94f133580

### Notify maintainers

@spacekookie @poweredbypie

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.36, NixOS, 24.11 (Vicuna), 24.11.20240702.7d4534c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.4`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/335251
