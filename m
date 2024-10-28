From: "lukash" <lukash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: clangd 18 is missing an include directory that is supposed to be installed
Date: Mon, 28 Oct 2024 19:15:38 +0000
Message-ID: <351962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351962
X-GitHub-Login: lukash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

clangd 18 comes with an include directory that it uses instead of include directories of compilers. On my system it's this:
```
/nix/store/maa8li4ybxv6hb2k23n4akqdk609fh1r-clang-18.1.8/lib/clang/18/include
```

This directory is missing in NixOS clangd installation, meaning it reports issues with missing headers.

Originally reported on clangd, more details there:
https://github.com/clangd/clangd/issues/2193

### Notify maintainers
@Patryk27 

### Metadata

```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.54, NixOS, 24.05 (Uakari), 24.05.20241014.c0b1da3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - nixpkgs: `/nix/store/wdk3xa0vwx7swjdl1samf1bccvyyzfc1-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/351962
