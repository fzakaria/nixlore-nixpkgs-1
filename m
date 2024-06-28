From: "eth3lbert" <eth3lbert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: lcov on Darwin
Date: Fri, 28 Jun 2024 04:28:34 +0000
Message-ID: <323085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323085
X-GitHub-Login: eth3lbert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *lcov* on aarch64-darwin with `nix build --no-link 'github:NixOS/nixpkgs/b5297277563ffb6c6c31f911e0976d5638b22f5e'`

### Build log

local build:
```
error:
       … while calling the 'derivationStrict' builtin

         at /builtin/derivation.nix:9:12: (source not available)

       … while evaluating derivation 'lcov-2.1'
         whose name attribute is located at /nix/store/9f7n4najj1zxvsim5pirfmcxch0hswwf-source/pkgs/stdenv/generic/make-derivation.nix:331:7

       … while evaluating attribute 'postInstall' of derivation 'lcov-2.1'

         at /nix/store/9f7n4najj1zxvsim5pirfmcxch0hswwf-source/pkgs/development/tools/analysis/lcov/default.nix:46:3:

           45|
           46|   postInstall = ''
             |   ^
           47|     for f in "$out"/bin/{gen*,lcov,perl2lcov}; do

       error: Package ‘perl5.38.2-Memory-Process-0.06’ in /nix/store/9f7n4najj1zxvsim5pirfmcxch0hswwf-source/pkgs/top-level/perl-packages.nix:15679 is not available on the requested hostPlatform:
         hostPlatform.config = "aarch64-apple-darwin"
...

```
ofborg build:
https://logs.ofborg.org/?attempt_id=1b4ee98a-9812-4fbe-b344-bd7db3edbe25&key=nixos%2Fnixpkgs.322052

### Notify maintainers

@dezgeg, @stigtsp

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.5.0, macOS 14.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixpkgs"`
 - channels(eth3lbert): `""`
 - nixpkgs: `/nix/store/3j6dx86fpji5jwjq15ckqzcsw0qy1j1q-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/323085
