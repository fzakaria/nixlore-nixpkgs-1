From: "Sirius902" <Sirius902@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: openmw
Date: Wed, 01 Jan 2025 22:24:22 +0000
Message-ID: <370061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370061
X-GitHub-Login: Sirius902
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. Build `openmw` for nixpkgs master (currently e3971d53ab8229477aca688b45a94d8c4babf5d8) using the following.

`nix build 'github:nixos/nixpkgs?rev=e3971d53ab8229477aca688b45a94d8c4babf5d8#openmw'`

## Build log

Had to upload to hastebin due to `Comment is too long (maximum is 65536 characters)`.

https://hastebin.com/share/uxumuridaw.bash

## Additional context

Currently in the process of `git bisect`-ing to find out when this issue was introduced. I think this was probably due to a compiler upgrade at some point and the `algorithm` header was included by chance but now it isn't. I noticed the `algorithm` header is included explicitly in openmw master but not in the release the nix package is currently based on so I suspect using a newer version of the openmw source would probably work.

https://github.com/OpenMW/openmw/blob/6ac0880cf367de07a1c7a8218a94f31c13902f12/components/bsa/bsa_file.cpp#L29

## Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.11, NixOS, 25.05 (Warbler), 25.05.20241219.d70bd19`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/8fwsiv0hd7nw1brkvka0jf1frk3m7qkr-source`
```
## Notify maintainers

@abbradar @marius851000

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/370061
