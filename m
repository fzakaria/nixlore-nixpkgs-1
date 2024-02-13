From: "unrealhoang" <unrealhoang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: xdg-utils on aarch64-apple-darwin
Date: Tue, 13 Feb 2024 07:19:52 +0000
Message-ID: <288468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288468
X-GitHub-Login: unrealhoang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build xdg-utils

### Build log

```
       … while evaluating derivation 'alacritty-0.13.1'
         whose name attribute is located at /nix/store/599wy5snf00pn1apmsnzmiy0ysdpds03-source/pkgs/stdenv/generic/make-derivation.nix:353:7

       … while evaluating attribute 'postPatch' of derivation 'alacritty-0.13.1'
         at /nix/store/599wy5snf00pn1apmsnzmiy0ysdpds03-source/pkgs/applications/terminal-emulators/alacritty/default.nix:86:3:
           85|
           86|   postPatch = lib.optionalString (!xdg-utils.meta.broken) ''
             |   ^
           87|     substituteInPlace alacritty/src/config/ui_config.rs \

       … from call site
         at /nix/store/599wy5snf00pn1apmsnzmiy0ysdpds03-source/pkgs/applications/terminal-emulators/alacritty/default.nix:86:15:
           85|
           86|   postPatch = lib.optionalString (!xdg-utils.meta.broken) ''
             |               ^
           87|     substituteInPlace alacritty/src/config/ui_config.rs \

       … while calling 'optionalString'
         at /nix/store/599wy5snf00pn1apmsnzmiy0ysdpds03-source/lib/strings.nix:257:5:
          256|     # String to return if condition is true
          257|     string: if cond then string else "";
             |     ^
          258|

       … while evaluating derivation 'xdg-utils-1.2.0'
         whose name attribute is located at /nix/store/599wy5snf00pn1apmsnzmiy0ysdpds03-source/pkgs/stdenv/generic/make-derivation.nix:353:7

       … while evaluating attribute 'preFixup' of derivation 'xdg-utils-1.2.0'
         at /nix/store/599wy5snf00pn1apmsnzmiy0ysdpds03-source/pkgs/tools/X11/xdg-utils/default.nix:259:3:
          258|
          259|   preFixup = lib.concatStringsSep "\n" (map (resholve.phraseSolution "xdg-utils-resholved") solutions);
             |   ^
          260|
...
       … while evaluating attribute 'buildCommand' of derivation 'xdg-user-dirs-0.18-binlore'
         at /nix/store/599wy5snf00pn1apmsnzmiy0ysdpds03-source/pkgs/build-support/trivial-builders/default.nix:98:16:
           97|         enableParallelBuilding = true;
           98|         inherit buildCommand name;
             |                ^
           99|         passAsFile = [ "buildCommand" ]


```

### Additional context

After this commit https://github.com/NixOS/nixpkgs/commit/cee13123c01af4538ee85a683f52794b8e0b5bd6, xdg-utils depends on xdg-user-dirs which doesn't have support for `aarch64-darwin`, causing the build to fail.

### Notify maintainers

@K900 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.3.0, macOS 14.3.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.20.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/288468
