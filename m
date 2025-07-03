From: "HawksDarris" <HawksDarris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wemeet: "undefined variable" on build attempt
Date: Thu, 03 Jul 2025 06:32:21 +0000
Message-ID: <421981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421981
X-GitHub-Login: HawksDarris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

This package [https://search.nixos.org/packages?channel=25.05&show=wemeet&from=0&size=50&sort=relevance&type=packages&query=wemeet](url) is in the package list of 25.05 stable, but, when I try to install it with stable packages, I get an error (see log).

### Steps to reproduce

1. Using stable 25.05 as the source, try to install wemeet using the `wemeet` variable.

### Expected behaviour

It should install wemeet.

### Screenshots

_No response_

### Relevant log output
```console
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'home-manager-generation'
         whose name attribute is located at /nix/store/igmrb3hj6wr27ll3nlgjfaawf5jsjvji-source/pkgs/stdenv/generic/make-derivation.nix:468:13

       … while evaluating attribute 'buildCommand' of derivation 'home-manager-generation'
         at /nix/store/igmrb3hj6wr27ll3nlgjfaawf5jsjvji-source/pkgs/build-support/trivial-builders/default.nix:80:17:
           79|         enableParallelBuilding = true;
           80|         inherit buildCommand name;
             |                 ^
           81|         passAsFile = [ "buildCommand" ] ++ (derivationArgs.passAsFile or [ ]);

       … while evaluating the option `home.activation.installPackages.data':

       … while evaluating definitions from `/nix/store/0xxri4qy4wxkc2hnbw6nrhxb8cb2r7ag-source/modules/home-environment.nix':

       … while evaluating the option `home.packages':

       … while evaluating definitions from `/nix/store/6c3cf3s8lq9fhih9wcxjlwcnvmfg9x1d-source/hosts/default/home.nix':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: undefined variable 'wemeet'
       at /nix/store/6c3cf3s8lq9fhih9wcxjlwcnvmfg9x1d-source/hosts/default/home.nix:178:3:
          177|   python3Full
          178|   wemeet
             |   ^
          179|   # wpsoffice
```
### Additional context

When I install it as an unstable package, it installs without issue.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.34, NixOS, 25.11 (Xantusia), 25.11.20250627.30e2e28`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/store/igmrb3hj6wr27ll3nlgjfaawf5jsjvji-source`

### Notify maintainers

@wrvsrx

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
GitHub: https://github.com/NixOS/nixpkgs/issues/421981
