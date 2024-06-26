From: "aryanjassal" <aryanjassal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: `python3Packages.flax`
Date: Wed, 26 Jun 2024 06:42:32 +0000
Message-ID: <322586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322586
X-GitHub-Login: aryanjassal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build `pkgs.python312Packages.flax`

### Build log
```console
[user@system:~]$ nix develop
error:
       … while calling the 'derivationStrict' builtin

         at /builtin/derivation.nix:9:12: (source not available)

       … while evaluating derivation 'od-devshell'
         whose name attribute is located at /nix/store/244kjyilbmi4mr3lpgk95wc18v9w73wh-source/pkgs/stdenv/generic/make-derivation.nix:331:7

       … while evaluating attribute 'buildInputs' of derivation 'od-devshell'

         at /nix/store/244kjyilbmi4mr3lpgk95wc18v9w73wh-source/pkgs/stdenv/generic/make-derivation.nix:378:7:

          377|       depsHostHost                = elemAt (elemAt dependencies 1) 0;
          378|       buildInputs                 = elemAt (elemAt dependencies 1) 1;
             |       ^
          379|       depsTargetTarget            = elemAt (elemAt dependencies 2) 0;

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: ipython-genutils-0.2.0 not supported for interpreter python3.12
```
Detailed build log: [gist](https://gist.github.com/aryanjassal/b43e3a996bbcbce86fc70f9bbd1f187c)

### Additional context

This was happening with commit `9c513fc6fb75142f6aec6b7545cb8af2236b80f5` (latest `nixpkgs-unstable` as of writing this) and `2893f56de08021cffd9b6b6dfc70fd9ccd51eb60` (latest `nixos-unstable` as of writing this). After changing the branch to `906320ae02f769d13a646eb3605a9821df0d6ea2` (latest `nixos-23.11` as of writing this), the issue went away. The packages are also not marked as "broken" either. The broken commits are dated 24th June and 25th June respectively, where the working commit is dated 23rd June.

### Notify maintainers

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.32, Dell Precision 3480, noversion, nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/etc/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/322586
