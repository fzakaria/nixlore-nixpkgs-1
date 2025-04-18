From: "computerdane" <computerdane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: atf
Date: Fri, 18 Apr 2025 15:16:43 +0000
Message-ID: <399767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399767
X-GitHub-Login: computerdane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Steps to reproduce

```sh
nix shell nixpkgs/nixos-24.11#atf --option substitute false --refresh
```

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/291287013

### Relevant log output

```console
error: hash mismatch in fixed-output derivation '/nix/store/bnllwxw03145q31j924xsjj2yp93rnm9-source.drv':
         specified: sha256-vZfBk/lH+04d3NbTUYjAaxwGFHtnagl/kY04hgkE4Iw=
            got:    sha256-Uvi2/iZM1AfmBX+05fzNUlfSBSrGw0c3SE1qKyLa2Zo=
error: 1 dependencies of derivation '/nix/store/cs8a053gyn84raxxgqv56rj5rp2jxqbp-atf-0.22.drv' failed to build
```

### Additional context

I have been trying to build a Rust project, and my build keeps failing on MacOS due to a hash mismatch with `atf`. The `atf` package is built from source on MacOS, but not on Linux, so I think my Rust project builds have been working on Linux because it's getting `atf` from cache.nixos.org. However, it seems the package is broken on Linux too, because when I build it on my x86_64-linux machine, I get the same hash mismatch error.

Also, `nix-prefetch-git` seems to be showing a different hash than what's defined in the package:

```
$ nix-prefetch-git https://github.com/freebsd/atf --rev atf-0.22 2>/dev/null | grep hash
  "hash": "sha256-Uvi2/iZM1AfmBX+05fzNUlfSBSrGw0c3SE1qKyLa2Zo=",
```

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.87, NixOS, 24.11 (Vicuna), 24.11.20250412.26d499f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.14`
 - channels(root): `"nixos-24.05"`
 - channels(dane): `"home-manager-23.05.tar.gz"`
 - nixpkgs: `/nix/store/hzaj4d6ari2wq2cbg1j60n9zw42gnshy-source`

### Notify maintainers

@reckenrode 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/399767
