From: "antoineco" <antoineco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: awsume creates an invalid Zsh completion script
Date: Fri, 13 Dec 2024 18:19:42 +0000
Message-ID: <364985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/364985
X-GitHub-Login: antoineco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

The shell completion provided by the package is currently broken because all the `/nix/store/...-awsume-4.5.5/share/zsh/site-functions/_awsume` file contains is this line:
```sh
fpath=(~/.awsume/zsh-autocomplete/ $fpath)
```
To create that actual completion script, one must additionally run the `awsuse-configure` command (part of the same package), after which the destination file `~/.awsume/zsh-autocomplete/_awsume` contains:
```sh
#compdef awsume
_arguments "*: :($(awsume-autocomplete))"
```
This is because the `autocomplete` module provides both [ZSH_AUTOCOMPLETE_SCRIPT and ZSH_AUTOCOMPLETE_FUNCTION](https://github.com/trek10inc/awsume/blob/2597f003ca1976604f87cafc13fbea505de5d1ed/awsume/configure/autocomplete.py#L16-L23), and we should be using the latter.

## Steps To Reproduce

Steps to reproduce the behavior:

1. Simply install the package and check the content of `share/zsh/site-functions/_awsume`
2. Notice that Tab completions do not work for the `awsume` command

## Expected behavior

Working completions.

## Screenshots

\-

## Additional context

\-

## Metadata
```
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.1.0, macOS 15.1.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/nix/store/rml4w5lj8jxsnlddmy0r1bd4389fkdh7-source`
```
## Notify maintainers

@nilp0inter

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/364985
