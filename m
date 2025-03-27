From: "ScoreUnder" <ScoreUnder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-prefetch-github: Required dependencies nix-prefetch-git and nix-prefetch-url are not referenced
Date: Thu, 27 Mar 2025 12:17:59 +0000
Message-ID: <393703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393703
X-GitHub-Login: ScoreUnder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

nix-prefetch-github fails to find nix-prefetch-git (if it was not already in the user's PATH), which prevents it from prefetching -- so isn't able to fulfil its main purpose.

### Steps to reproduce

(Via nix shell)

1. Open a shell with `nix-prefetch-github`: `nix shell nixpkgs\#nix-prefetch-github`
2. Run `nix-prefetch-github` against a repository: `nix-prefetch-github NixOS nixpkgs`

(Via nix run)

1. Run `nix-prefetch-github` against a repository: `nix run nixpkgs\#nix-prefetch-github NixOS nixpkgs`

### Expected behaviour

The tool runs and provides a revision and hash for the given repo

### Screenshots

_No response_

### Relevant log output
```console
Prefetch failed: Unable to calculate hash sum. nix-prefetch-github failed to calculate a sha256 hash for the requested github repository. Do you have nix-prefetch-git, nix-prefetch-url and nix-build in your PATH?
```
### Additional context

It seems to search the PATH for these utilities:
https://github.com/seppeljordan/nix-prefetch-github/blob/8a4d3cac69a0fc8aaa6ec9f310067bdc82ace788/nix_prefetch_github/url_hasher/nix_prefetch.py#L40-L67

Not sure how things like this are usually handled but perhaps these need to be replaced with the full path in the nix store.

### System metadata

error:
       … while calling the 'import' builtin
         at «string»:1:18:
            1| {...}@args: with import <nixpkgs> args; (pkgs.runCommandCC or pkgs.runCommand) "shell" { buildInputs = [ (nix-info) ]; } ""
             |                  ^

       … while realising the context of a path

       … while calling the 'findFile' builtin
         at «string»:1:25:
            1| {...}@args: with import <nixpkgs> args; (pkgs.runCommandCC or pkgs.runCommand) "shell" { buildInputs = [ (nix-info) ]; } ""
             |                         ^

       error: file 'nixpkgs' was not found in the Nix search path (add it using $NIX_PATH or -I)

### Notify maintainers

@seppeljordan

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
GitHub: https://github.com/NixOS/nixpkgs/issues/393703
