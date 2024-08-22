From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: import-cargo-lock rust test failing
Date: Thu, 22 Aug 2024 17:01:11 +0000
Message-ID: <336578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336578
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`git-dependency-workspace-inheritance-test.drv` is failing (because the toml values are being added to the end of a section instead of the beginning, so the diff fails).

### Steps To Reproduce
```
$ nix-build -E '(import <nixpkgs> {}).callPackage ./pkgs/build-support/rust/test/import-cargo-lock {}'
...
error: builder for '/nix/store/x25rnfyy62p824i6956qkch313lr0hgm-git-dependency-workspace-inheritance-test.drv' failed with exit code 1;
       last 10 log lines:
       > @@ -12,8 +12,8 @@
       >  bar = "1.0.0"
       >
       >  [dependencies.foo]
       > -version = "1.0.0"
       >  features = [
       >      "cat",
       >      "meow",
       >  ]
       > +version = "1.0.0"
       For full logs, run 'nix log /nix/store/x25rnfyy62p824i6956qkch313lr0hgm-git-dependency-workspace-inheritance-test.drv'.
```
### Expected behavior

Passing tests

### Additional context

If anyone has time, I really want to read more on these kinds of tests, but I'm having trouble figuring out search terms.

- What is the term for this kind of test? Perhaps a "nixpkgs test"? (As opposed to a nixos test for e.g. a nixos module, with which I'm a little more familiar, or a (?) "package test" that runs tests for a specific package in `checkPhase`?)
- I've been skimming through the nixpkgs manual for info on these tests -- is it elsewhere?
- Is my above `nix-build -E` the best way to run these?
- When are / are they run automatically e.g. by ofborg? If so, why wasn't this failing test picked up?
- I'd like to add some tests related to my PR here: https://github.com/NixOS/nixpkgs/pull/327136 -- but it would only make sense if these are run automatically for darwin. Are they?

### Notify maintainers

@nixos/rust

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.12, NixOS, 24.11 (Vicuna), 24.11.20240805.19cf082`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `""`
 - nixpkgs: `/nix/store/pxzmw3l4kzswvfgyjlxxdx35vchxx3ns-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/336578
