From: "Andrew15-5" <Andrew15-5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python313Packages.orange3: Package python3.13-catboost-1.2 is marked as broken, refusing to evaluate
Date: Mon, 12 May 2025 17:25:19 +0000
Message-ID: <406508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/406508
X-GitHub-Login: Andrew15-5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

I want to run `nix shell nixpkgs#python313Packages.orange3`, but it fails due to
```
error: Package ‘python3.13-catboost-1.2.7’ in /nix/store/xb087rbbnw0fdmx86s8wm86rh7da5afi-source/pkgs/by-name/ca/catboost/package.nix:129 is marked as broken, refusing to evaluate.
```
### Steps to reproduce
```sh
nix shell nixpkgs#python313Packages.orange3
```
### Expected behaviour

Successful evaluation

### Screenshots

_No response_

### Relevant log output

error message
```
error:
       … while evaluating the attribute 'drvPath'
         at /nix/store/xb087rbbnw0fdmx86s8wm86rh7da5afi-source/lib/customisation.nix:418:7:
          417|     // {
          418|       drvPath =
             |       ^
          419|         assert condition;

       … while evaluating the attribute 'drvPath'
         at /nix/store/xb087rbbnw0fdmx86s8wm86rh7da5afi-source/lib/customisation.nix:418:7:
          417|     // {
          418|       drvPath =
             |       ^
          419|         assert condition;

       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:34:12:
           33|
           34|   strict = derivationStrict drvAttrs;
             |            ^
           35|

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Package ‘python3.13-catboost-1.2.7’ in /nix/store/xb087rbbnw0fdmx86s8wm86rh7da5afi-source/pkgs/by-name/ca/catboost/package.nix:129 is marked as broken, refusing to evaluate.

       a) To temporarily allow broken packages, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_BROKEN=1

          Note: When using `nix shell`, `nix build`, `nix develop`, etc with a flake,
                then pass `--impure` in order to allow use of environment variables.

       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowBroken = true; }
       in configuration.nix to override this.

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowBroken = true; }
       to ~/.config/nixpkgs/config.nix.
```
### Additional context

Looks like https://github.com/NixOS/nixpkgs/pull/399028 is what this depends on. Also

https://github.com/NixOS/nixpkgs/blob/819537b43265e289fdfb3d734af6f26af25fe6b7/pkgs/development/python-modules/catboost/default.nix?plain=1#L58-L61

So I assume `orange3` depends on `numpy` v2.

I can run `orange-canvas` with this:
```typ
micromamba install -c conda-forge orange3
nix run --impure github:nix-community/nixGL -- orange-canvas
```
### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.0, NixOS, 25.05 (Warbler), 25.05.20250327.5e5402e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/xb087rbbnw0fdmx86s8wm86rh7da5afi-source`

### Notify maintainers

@lucasew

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
GitHub: https://github.com/NixOS/nixpkgs/issues/406508
