From: "haruki7049" <haruki7049@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: cargo-llvm-cov in aarch64-darwin
Date: Sun, 27 Oct 2024 06:05:02 +0000
Message-ID: <351574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351574
X-GitHub-Login: haruki7049
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:

```nix
# default.nix

{
  pkgs ? import (builtins.fetchTarball "https://github.com/NixOS/nixpkgs/archive/dfadd0b94a9d821b59ffcb48718b75078109a27a.tar.gz") { },
}:

pkgs.cargo-llvm-cov
```


### Build log

```bash
nix-build --show-trace
```

then:

```txt
error:
       … in the condition of the assert statement

         at /nix/store/6n7m7q4czs25g7zik6x8n5qj29zw4wsj-source/lib/customisation.nix:365:17:

          364|     in commonAttrs // {
          365|       drvPath = assert condition; drv.drvPath;
             |                 ^
          366|       outPath = assert condition; drv.outPath;

       … while evaluating the attribute 'handled'

         at /nix/store/6n7m7q4czs25g7zik6x8n5qj29zw4wsj-source/pkgs/stdenv/generic/check-meta.nix:507:7:

          506|       # or, alternatively, just output a warning message.
          507|       handled =
             |       ^
          508|         (

       … from call site

         at /nix/store/6n7m7q4czs25g7zik6x8n5qj29zw4wsj-source/pkgs/stdenv/generic/check-meta.nix:511:13:

          510|           else if valid == "no" then (
          511|             handleEvalIssue { inherit meta attrs; } { inherit (validity) reason errormsg; }
             |             ^
          512|           )

       … while calling 'handleEvalIssue'

         at /nix/store/6n7m7q4czs25g7zik6x8n5qj29zw4wsj-source/pkgs/stdenv/generic/check-meta.nix:269:38:

          268|
          269|   handleEvalIssue = { meta, attrs }: { reason , errormsg ? "" }:
             |                                      ^
          270|     let

       error: Package ‘cargo-llvm-cov-0.6.12’ in /nix/store/6n7m7q4czs25g7zik6x8n5qj29zw4wsj-source/pkgs/development/tools/rust/cargo-llvm-cov/default.nix:86 is marked as broken, refusing to evaluate.

       a) To temporarily allow broken packages, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_BROKEN=1

          Note: When using `nix shell`, `nix build`, `nix develop`, etc with a flake,
                then pass `--impure` in order to allow use of environment variables.

       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowBroken = true; }
       in configuration.nix to override this.

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowBroken = true; }
       to ~/.config/nixpkgs/config.nix.
```

### Notify maintainers

- @wucke13 
- @matthiasbeyer 
- @CobaltCause 

### Metadata

```txt
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.0.0, macOS 15.0.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/63lvc59rjz075kb1f11xww2x2xqpw1pn-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/351574
