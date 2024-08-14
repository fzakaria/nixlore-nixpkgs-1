From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `vmTools.runInLinuxVM` fails upon `__structuredAttrs = true`, complaining `mkdir: missing operand`
Date: Wed, 14 Aug 2024 20:12:28 +0000
Message-ID: <334705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334705
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When passing a derivation with `__structuredAttrs = true` to `vmTools.runInLinuxVM` and building the resulting derivation, the build fails with a confusing error message:

```
mkdir: missing operand
Try 'mkdir --help' for more information.
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run
```sh
nix-build --no-out-link --expr "with (import ./. { }); vmTools.runInLinuxVM (hello.overrideAttrs { __structuredAttrs = true; })"
```
3. See error.

### Expected behavior
Derivations with `__structuredAttrs = true` modified by `vmTools.runInLinuxVM` build without error.

### Additional context
I checked all the `mkdir` commands inside `pkgs/build-support/vm`, none of which seems to have a possibly-missing path.


### Notify maintainers


### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.37, NixOS, 24.05 (Uakari), 24.05.20240707.1948467`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.4`
 - nixpkgs: `/nix/store/k251vbbhlk91xwjkxnma7g545i5avhah-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/334705
