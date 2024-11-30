From: "jcowgar" <jcowgar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Emacs fails with libgccjit.so: error invoking gcc driver
Date: Sat, 30 Nov 2024 12:56:07 +0000
Message-ID: <360412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360412
X-GitHub-Login: jcowgar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

When installing and then running Emacs, Warnings are emitted in Emacs:
```
⛔ Warning (native-compiler): libgccjit.so: error: error invoking gcc driver
⛔ Warning (native-compiler): /nix/store/ny5j2ay81dzl931yzfk2wds3k83ygxn0-emacs-30.0.92/share/emacs/site-lisp/site-start.el: Error Internal native compiler error: "failed to compile", "/Users/jeremy/.emacs.d/eln-cache/30.0.92-802b27dc/site-start-f0b9874f-8f4312e0.eln", "error invoking gcc driver"
```
Prior to execution, there is no `~/.emacs.d`, it is created on initial start. I ensured there was no `~/.config/emacs` as well. Fresh install, simply emacs.

This report includes screen shots of the emacs30 package, but I have tried straight emacs and emacs29 packages with the exact same result.

This is a warning here and emacs will continue to function however as you begin to add packages or attempt to install tree sitter grammar files, the same error occurs and thus emacs is unusable the moment you need a tree sitter grammar file to provide editing capability for a particular language.

## Steps To Reproduce

Steps to reproduce the behavior:

1. Add pkgs.emacs to configuration.nix

## Expected behavior

I expect Emacs to start with no warnings

## Screenshots

https://github.com/user-attachments/assets/dc7528c9-2406-4c24-ad88-a4f7c5e665d8

## Additional context

This is on a macOS system using nix-darwin and an aarch64 (M3).

## Metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.1.0, macOS 15.1.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/7c2g8d7nzs52snmcf5fk5m4nwvnbkqqm-source`

## Notify maintainers

libgccjit maintainers: @Synthetica9, @vcunat, @Ericson2314
emacs maintainers: @AndersonTorres, @adisbladis, @jwiegley, @lovek323, @matthewbauer

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/360412
