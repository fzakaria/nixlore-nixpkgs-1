From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Evaluation failure: tcl on pkgsStatic
Date: Fri, 07 Feb 2025 18:35:45 +0000
Message-ID: <380168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380168
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

This is also reproducible on 24.11.

```
$ cd /my/nixpkgs/checkout
$ nix eval --impure --expr 'with import ./. { system = "aarch64-linux"; }; pkgsStatic.tcl'
error:
       … while evaluating an expression to select 'drvPath' on it
         at «internal»:1:552:
       … while calling the 'derivationStrict' builtin
         at «internal»:1:208:
       (stack trace truncated; use '--show-trace' to show the full trace)

       error: attribute 'sharedLibrary' missing
       at /Users/jade/dev/nixpkgs/pkgs/development/interpreters/tcl/generic.nix:91:55:
           90|       let
           91|         dllExtension = stdenv.hostPlatform.extensions.sharedLibrary;
             |                                                       ^
           92|       in
```

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

Hydra now has an unusable search so it is literally impossible to find :) have fun!

### Relevant log output

```console
$ nix eval --impure --expr 'with import ./. { system = "aarch64-linux"; }; pkgsStatic.tcl'
error:
       … while evaluating an expression to select 'drvPath' on it
         at «internal»:1:552:
       … while calling the 'derivationStrict' builtin
         at «internal»:1:208:
       (stack trace truncated; use '--show-trace' to show the full trace)

       error: attribute 'sharedLibrary' missing
       at /Users/jade/dev/nixpkgs/pkgs/development/interpreters/tcl/generic.nix:91:55:
           90|       let
           91|         dllExtension = stdenv.hostPlatform.extensions.sharedLibrary;
             |                                                       ^
           92|       in
```

### Additional context

This breaks the pkgsStatic evaluation of python3-pillow and transitively lix 2.93 through several layers of indirection involving pytest-regression and matplotlib.

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.3.0, macOS 15.3`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Lix, like Nix) 2.93.0-dev-pre20250201-a513806
System type: aarch64-darwin
Additional system types: x86_64-darwin
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /Users/jade/.config/nix/nix.conf:/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/g02blypc82xcxnmckvy0mr5789lgjy1k-lix-2.93.0-dev-pre20250201-a513806/share`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`


### Notify maintainers

@agbrooks 
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/380168
