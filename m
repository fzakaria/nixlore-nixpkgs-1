From: "xrun1" <xrun1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: stig
Date: Wed, 13 Mar 2024 07:48:00 +0000
Message-ID: <295532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295532
X-GitHub-Login: xrun1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *stig*

### Build log

If I try to install it from my config, I get [this log](https://gist.github.com/xrun1/f38f9f6438433dd4db6b50fb42de40a1).

If I try to run it by nix-shell:
```console
❯ nix-shell -p stig
error:
       … while calling the 'derivationStrict' builtin

         at /builtin/derivation.nix:9:12: (source not available)

       … while evaluating derivation 'shell'
         whose name attribute is located at /nix/store/fn4i255gjsbqhza45ih8mgxgx47zan8i-source/pkgs/stdenv/generic/make-derivation.nix:348:7

       … while evaluating attribute 'buildInputs' of derivation 'shell'

         at /nix/store/fn4i255gjsbqhza45ih8mgxgx47zan8i-source/pkgs/stdenv/generic/make-derivation.nix:395:7:

          394|       depsHostHost                = elemAt (elemAt dependencies 1) 0;
          395|       buildInputs                 = elemAt (elemAt dependencies 1) 1;
             |       ^
          396|       depsTargetTarget            = elemAt (elemAt dependencies 2) 0;

       … while evaluating derivation 'stig-0.12.5a0'
         whose name attribute is located at /nix/store/fn4i255gjsbqhza45ih8mgxgx47zan8i-source/pkgs/stdenv/generic/make-derivation.nix:348:7

       … while evaluating attribute 'nativeBuildInputs' of derivation 'stig-0.12.5a0'

         at /nix/store/fn4i255gjsbqhza45ih8mgxgx47zan8i-source/pkgs/stdenv/generic/make-derivation.nix:392:7:

          391|       depsBuildBuild              = elemAt (elemAt dependencies 0) 0;
          392|       nativeBuildInputs           = elemAt (elemAt dependencies 0) 1;
             |       ^
          393|       depsBuildTarget             = elemAt (elemAt dependencies 0) 2;

       error: asynctest-0.13.0 not supported for interpreter python3.11
```

### Additional context

7c9cc5a6e5d38010801741ac830a3f8fd667a7a0 is the nixpkgs commit I'm currently using to get a working version of this program. 

### Notify maintainers

@doronbehar

### Metadata

```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.7, NixOS, 24.05 (Uakari), 24.05.20231217.91a0070`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/295532
