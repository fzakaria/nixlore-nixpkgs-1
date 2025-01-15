From: "Gigahawk" <Gigahawk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python31[23]Packages.django-q2: not building due to hiredis revision specification
Date: Wed, 15 Jan 2025 08:43:36 +0000
Message-ID: <373982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373982
X-GitHub-Login: Gigahawk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

`python31[23]Packages.django-q2` fails to build due to https://github.com/NixOS/nixpkgs/commit/0cd04d30366f52fe9dd7664fb7decf4b93b1d789 changing from using `rev` to `tag` on `hiredis`, which causes both `rev` and `tag` to be specified after it is overridden

### Steps to reproduce
```
[jasper@veda:~/repos/nixpkgs]$ git checkout master
Already on 'master'
Your branch is up to date with 'upstream/master'.

[jasper@veda:~/repos/nixpkgs]$ git show
commit 33d4a16f0a148f99930bea45e40fc2d492e4b0e7 (HEAD -> master, upstream/master)
Merge: c27d21a9e7c1 05a2eef94712
Author: Peder Bergebakken Sundt <pbsds@hotmail.com>
Date:   Wed Jan 15 09:18:24 2025 +0100

    cardimpose: 0.2.1 -> 0.2.1-unstable-2024-12-28 (#370729)


[jasper@veda:~/repos/nixpkgs]$ nix-build -A python312Packages.django-q2
error:
       … while evaluating the attribute 'drvPath'

         at /home/jasper/repos/nixpkgs/lib/customisation.nix:416:7:

          415|     // {
          416|       drvPath =
             |       ^
          417|         assert condition;

       … while evaluating the attribute 'drvPath'

         at /home/jasper/repos/nixpkgs/lib/customisation.nix:416:7:

          415|     // {
          416|       drvPath =
             |       ^
          417|         assert condition;

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: fetchFromGitHub requires one of either `rev` or `tag` to be provided (not both).
```
### Expected behaviour

Package should build successfully.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.167.4-microsoft-standard-WSL2, NixOS, 24.11 (Vicuna), 24.11.20240701.00d80d1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.4`
 - channels(root): `"nixos-24.05, nixos-wsl"`
 - nixpkgs: `/nix/store/j4jzjbr302cw5bl0n3pch5j9bh5qwmaj-source`

### Notify maintainers

@SuperSandro2000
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
GitHub: https://github.com/NixOS/nixpkgs/issues/373982
