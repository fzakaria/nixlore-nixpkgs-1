From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: maintainers/scripts/build.nix isn't ignoring empty dirs in pkg/by-name
Date: Thu, 29 Aug 2024 16:55:57 +0000
Message-ID: <338227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338227
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

maintainers/scripts/build.nix fails if there is an empty directory in pkgs/by-name:
```
error:
       … while calling the 'concatMap' builtin

         at /home/katexochen/katexochen/nixpkgs/lib/lists.nix:433:10:

          432|     if isList x
          433|     then concatMap (y: flatten y) x
             |          ^
          434|     else [x];

       … while evaluating a branch condition

         at /home/katexochen/katexochen/nixpkgs/lib/lists.nix:432:5:

          431|   flatten = x:
          432|     if isList x
             |     ^
          433|     then concatMap (y: flatten y) x

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: getting status of '/home/katexochen/katexochen/nixpkgs/pkgs/by-name/fo/foobar/package.nix': No such file or directory
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. mkdir -p pkgs/by-name/fo/foobar
2. nix-build maintainers/scripts/build.nix --argstr maintainer katexochen

### Expected behavior

Ignore the empty directory. As it is basically non-existing for git, one often runs into situations when switching branches etc. where there is an empty directory left.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.1, NixOS, 24.11 (Vicuna), 24.11.20240727.b73c222`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/store/qxf6anli54ij0q1sdlnlgx9hyl658a4v-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/338227
