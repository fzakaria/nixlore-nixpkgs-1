From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: jetbrains.addPlugins: not allowed to refer to input path
Date: Mon, 16 Jun 2025 05:05:07 +0000
Message-ID: <417137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417137
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

After [updating my lockfile](https://github.com/MattSturgeon/nix-config/pull/62) to include #409655, I get a "not allowed to refer to paths" error from `jetbrains.plugins.addPlugins`:

```
error: output '/nix/store/8n1swxynr169skvvb7ha1ns31sfazxgb-idea-community-with-plugins-2025.1.1.1' is not allowed to refer to the following paths:
         /nix/store/6sq5z51k9s162y45pnafqnwmbh2dccm9-idea-community-2025.1.1.1
```

See https://github.com/NixOS/nixpkgs/pull/409655#issuecomment-2974742600

### Steps to reproduce

Attempt to build a package produced using `addPlugins`, e.g.:

```nix
{
  pkgs ? import ./. {}
}:
pkgs.jetbrains.plugins.addPlugins pkgs.jetbrains.idea-community-bin [
  "ideavim"
]
```

```sh
nix-build --expr '{ pkgs ? import ./. {} }: with pkgs.jetbrains; plugins.addPlugins idea-community-bin [ "ideavim" ]'
```


I have reproduced this with `idea-community-bin` and `idea-community-src`, but I suspect it applies to any input to `addPlugins`.




### Expected behaviour

`addPlugins` should produce a buildable derivation

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

If we don't have one already, we should add regression tests to ensure `addPlugins` doesn't break again in the future.

Simply checking that a package with plugins can build should be enough to catch issues like this.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.30, NixOS, 25.11 (Xantusia), 25.11.20250525.62b852f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/nfqw3h3qc2mq37v6amw80b1rpi0g9x61-source`



### Notify maintainers

@zlepper @JohnRTitor @leona-ya 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/417137
