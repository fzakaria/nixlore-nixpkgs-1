From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sm64ex: Executable not added into PATH.
Date: Sat, 05 Jul 2025 15:11:03 +0000
Message-ID: <422727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422727
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

The nix package "`sm64ex`" _can_ be installed and does _seem_ to compile the executable.
However, the executable binary is not added into the system `PATH`.
To simply find the binary, you need to search the nix-store with this:
`nix-store --query --requisites /run/current-system | grep sm64ex`
Then, to execute the found binary, you need to do this:
`/nix/store/kjvfjhmllzfzczb91fa8m4kwmhax3619-sm64ex-0-unstable-2024-12-17/bin/sm64ex`

**TLDR; Please add the binary to PATH.**

### Steps to reproduce

Phase 1.) Install `sm64ex` however you wish.
Phase 2.) ???
Phase 3.) Profit

### Expected behaviour

The compiled sm64ex binary will be created but not added to PATH.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata
```
shirase@kira:~/ > nix-shell -p nix-info --run "nix-info -m"
error:
       … while evaluating an expression to select 'runCommandCC' on it
         at «string»:1:42:
            1| {...}@args: with import <nixpkgs> args; (pkgs.runCommandCC or pkgs.runCommand) "shell" { buildInputs = [ (nix-info) ]; } ""
             |                                          ^

       … while calling the 'import' builtin
         at «string»:1:18:
            1| {...}@args: with import <nixpkgs> args; (pkgs.runCommandCC or pkgs.runCommand) "shell" { buildInputs = [ (nix-info) ]; } ""
             |                  ^

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: file 'nixpkgs' was not found in the Nix search path (add it using $NIX_PATH or -I)
shirase@kira:~/ >
```
### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/422727
