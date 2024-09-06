From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Multiple `python2Packages` fail the evaluation due to `dependencies` in the environment.
Date: Fri, 06 Sep 2024 20:19:17 +0000
Message-ID: <340183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/340183
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Affected packages are at least:
- pypy27Packages.incremental
- pypy2Packages.python-socketio-v4
- pypy2Packages.python-engineio-v3

Changes like https://github.com/NixOS/nixpkgs/pull/335112 broke the evaluation for `pythonPackages`. Example failure:
```
$ nix-instantiate -A pypy27Packages.incremental
error:
       … while evaluating the attribute 'drvPath'
         at /tmp/z/nixpkgs/lib/customisation.nix:365:7:
          364|     in commonAttrs // {
          365|       drvPath = assert condition; drv.drvPath;
             |       ^
          366|       outPath = assert condition; drv.outPath;

       … while evaluating the attribute 'drvPath'
         at /tmp/z/nixpkgs/lib/customisation.nix:365:7:
          364|     in commonAttrs // {
          365|       drvPath = assert condition; drv.drvPath;
             |       ^
          366|       outPath = assert condition; drv.outPath;

       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:34:12:
           33|
           34|   strict = derivationStrict drvAttrs;
             |            ^
           35|

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: cannot coerce a set to a string: { scripts = «thunk»; }
```
This is a "syntactic" error of a non-catchable exception.

Note that this specific package used to fail with a catchable excaption:
```
$ nix-instantiate -A pypy27Packages.incremental
error:
       … while evaluating the attribute 'drvPath'
         at /tmp/z/nixpkgs/lib/customisation.nix:365:7:
          364|     in commonAttrs // {
          365|       drvPath = assert condition; drv.drvPath;
             |       ^
          366|       outPath = assert condition; drv.outPath;

       … while evaluating the attribute 'drvPath'
         at /tmp/z/nixpkgs/lib/customisation.nix:365:7:
          364|     in commonAttrs // {
          365|       drvPath = assert condition; drv.drvPath;
             |       ^
          366|       outPath = assert condition; drv.outPath;

       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:34:12:
           33|
           34|   strict = derivationStrict drvAttrs;
             |            ^
           35|

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: click-8.1.7 not supported for interpreter pypy
```
### Expected behavior

The exception should be catchable and report unsupported interpreter.

### Additional context

My naive attempts to move attrsets out of the environment were rejected in:
- https://github.com/NixOS/nixpkgs/pull/338559#issuecomment-2323064175
- https://github.com/NixOS/nixpkgs/pull/338597#issuecomment-2322905574
- https://github.com/NixOS/nixpkgs/pull/338596#issuecomment-2322905279

And the suggestion was: https://github.com/NixOS/nixpkgs/pull/338559#issuecomment-2323064175

"""
You can fix buildPythonPackage instead.

You'd have to replicate https://github.com/NixOS/nixpkgs/commit/b9138b7c072f5 in pkgs/development/interpreters/python/python2/mk-python-derivation.nix.
"""

I don't think I can pull it out without investing some time to understand how python wraps and filters attributes just to restore the evaluation of packages.

### Notify maintainers

Maybe python team: @mweinelt @natsukium

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.6, NixOS, 24.11 (Vicuna), 24.11.20240906.0e0665d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.4`
 - channels(root): `""`
 - channels(slyfox): `""`
 - nixpkgs: `/run/current-system/sw/share/nixos-flakes/inputs/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/340183
