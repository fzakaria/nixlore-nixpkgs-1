From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: "wxpython-4.2.1 not supported for interpreter python3.12"
Date: Sat, 13 Jul 2024 08:27:34 +0000
Message-ID: <326764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326764
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. `nix-shell -p python3Packages.wxpython`

### Build log

```
error:
       … while calling the 'derivationStrict' builtin

         at /builtin/derivation.nix:9:12: (source not available)

       … while evaluating derivation 'shell'
         whose name attribute is located at /nix/store/98mgnj8fy0vx0l7yq1lzls93d5h6zhmv-nixos/nixos/pkgs/stdenv/generic/make-derivation.nix:332:7

       … while evaluating attribute 'buildInputs' of derivation 'shell'

         at /nix/store/98mgnj8fy0vx0l7yq1lzls93d5h6zhmv-nixos/nixos/pkgs/stdenv/generic/make-derivation.nix:379:7:

          378|       depsHostHost                = elemAt (elemAt dependencies 1) 0;
          379|       buildInputs                 = elemAt (elemAt dependencies 1) 1;
             |       ^
          380|       depsTargetTarget            = elemAt (elemAt dependencies 2) 0;

       error: wxpython-4.2.1 not supported for interpreter python3.12
```

### Additional context

It looks like the [first build failure](https://gitlab.com/engmark/root/-/jobs/7292326441) was at 9 July 2024 at 4:10:47 am GMT+2.

### Notify maintainers

@mweinelt

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.7, NixOS, 24.11 (Vicuna), 24.11pre647193.9f4128e00b0a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.4`
 - channels(root): `"nixos, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/326764
