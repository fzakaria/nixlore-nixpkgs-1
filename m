From: "Joshua265" <Joshua265@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: FreeCAD v1.0.0 fails to start - segmentation fault
Date: Wed, 18 Dec 2024 20:03:02 +0000
Message-ID: <366299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366299
X-GitHub-Login: Joshua265
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

I'm unable to start FreeCad v1.0.0.
When trying to start it, I get the following error:
```
$ freecad --verbose
FreeCAD 1.0.0, Libs: 1.0.0RUnknown
(C) 2001-2024 FreeCAD contributors
FreeCAD is free and open-source software licensed under the terms of LGPL2+ license.

Program received signal SIGSEGV, Segmentation fault.
#0  /nix/store/wn7v2vhyyyi6clcyn0s9ixvl7d4d87ic-glibc-2.40-36/lib/libc.so.6(+0x40620) [0x7f0560247620]
#1  [0x7ffc91e29a10]
```
## Steps To Reproduce

Steps to reproduce the behavior:

1. Add the `freecad` or `freecad-wayland`  package from nixpkgs 24.11 or unstable
2. Start it

I coudn't reproduce this on my laptop (Intel CPU with integrated Graphics). There it works well.
The Issue only happened on my Desktop with NVIDIA GPU, but i have no idea if this is related to the GPU or another problem entirely.
Both machines run on a similar nix-config.

## Expected behavior

I expect FreeCAD to start without issues.

## Additional context

Running v0.21 from nixpkgs 24.05 works (except some NVIDIA Flickering&trade;)

Also I found this old issue, which looks related #42790

## Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.66, NixOS, 24.11 (Vicuna), 24.11.20241216.3945713`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/etc/nix/path/nixpkgs`
```
I'm using flakes and use a NVIDIA GPU.

## Notify maintainers

@gebner
@AndersonTorres
@srounce

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/366299
