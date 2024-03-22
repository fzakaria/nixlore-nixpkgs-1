From: "gpanders" <gpanders@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: clang packages do not create clang++-X symlink
Date: Fri, 22 Mar 2024 13:38:34 +0000
Message-ID: <298045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298045
X-GitHub-Login: gpanders
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When installing a clang package (in my case, `llvmPackages_16.clangNoCompilerRt`), Nix installs a symlink from `clang` to `clang-16`, but _does not_ install a symlink from `clang++` to `clang++-16`.

I ran into this while trying to use Nix to create a development environment for a project which normally builds on Debian. The project explicitly specifies its compilers as `clang-16` and `clang++-16` (Debian also creates these symlinks). The project fails to build with Nix because `clang++-16` does not exist (even though `clang-16` does).

### Steps To Reproduce

Steps to reproduce the behavior:

1. Install `llvmPackages_16.clangNoCompilerRt` in a Nix shell. Verify that `clang-16` exists, but `clang++-16` does not.

### Expected behavior

`clang++-16` should exist as a symlink to `clang++` in the same way that `clang-16` symlinks to `clang`.

### Screenshots

N/A

### Additional context

Nix is installed using the experimental installer from https://raw.githubusercontent.com/NixOS/experimental-nix-installer/main/nix-installer.sh, in case that's relevant.

### Notify maintainers

I don't see any maintainers listed in https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/development/compilers/llvm/16/clang/default.nix. Apologies if I missed it, I'm still learning my way around Nix.

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.2.0, macOS 14.2.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/Users/ganders/.nix-defexpr/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/298045
