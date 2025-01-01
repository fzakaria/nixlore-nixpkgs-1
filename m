From: "imrejonk" <imrejonk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python312Packages.msgspec
Date: Wed, 01 Jan 2025 13:23:55 +0000
Message-ID: <369958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369958
X-GitHub-Login: imrejonk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. build python312Packages.msgspec using `nix-shell -p python312Packages.msgspec`, resulting in the hash mismatch error (see the below build log)

## Build log

Build Log
```
these 2 derivations will be built:
  /nix/store/aq6rcdpywlk8rxvvkd4irn5qf0z9plly-source.drv
  /nix/store/z6a9nlh581q8gxwissb79si6iap72d0x-python3.12-msgspec-0.18.6.drv
building '/nix/store/aq6rcdpywlk8rxvvkd4irn5qf0z9plly-source.drv'...

trying https://github.com/jcrist/msgspec/archive/refs/tags/0.18.6.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100 1281k    0 1281k    0     0  2938k      0 --:--:-- --:--:-- --:--:-- 11.2M
unpacking source archive /build/0.18.6.tar.gz
error: hash mismatch in fixed-output derivation '/nix/store/aq6rcdpywlk8rxvvkd4irn5qf0z9plly-source.drv':
         specified: sha256-xqtV60saQNINPMpOnZRSDnicedPSPBUQwPSE5zJGrTo=
            got:    sha256-pFAlGURoBN6Ai8oFPPR5o3WmlZipnefGJmTUZVva8BA=
error: 1 dependencies of derivation '/nix/store/z6a9nlh581q8gxwissb79si6iap72d0x-python3.12-msgspec-0.18.6.drv' failed to build
```
## Additional context

I can confirm that the hash of the previous version (0.18.5) still matches, it's 0.18.6 that's having me scratch my head. Something appears to have changed since @fabaff updated the package in a9680e363f166802b02a4c22fefd0979990493d9 and me trying to rebuild the package just now. I haven't been able to figure out what yet; maybe upstream force-pushed the tag or something in the hash calculation method changed?

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.67, NixOS, 25.05 (Warbler), 25.05.git.634fd4680144`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/nixpkgs`

## Notify maintainers

@fabaff

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/369958
