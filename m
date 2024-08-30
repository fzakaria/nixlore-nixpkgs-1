From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python312Packages.twisted: 24.3.0 -> 24.7.0
Date: Fri, 30 Aug 2024 21:10:31 +0000
Message-ID: <335112.c2322341943@nixpkgs.nixlore.dev>
In-Reply-To: <335112@nixpkgs.nixlore.dev>
References: <335112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335112#issuecomment-2322341943
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says that 44d500c6cccd92214a5aed4f2c223ff2702dd47e `python312Packages.incremental: 22.10.0 -> 24.7.2` broke the eval of the `pypy27Packages.incremental` as:
```
$ nix-instantiate -A pypy27Packages.incremental
error:
       … while evaluating the attribute 'drvPath'
         at /tmp/z/nixpkgs/lib/customisation.nix:365:7:
          364|     in commonAttrs // {
          365|       drvPath = assert condition; drv.drvPath;
             |       ^
          366|       outPath = assert condition; drv.outPath;

       … while evaluating the attribute 'drvPath'
         at /tmp/z/nixpkgs/lib/customisation.nix:365:7:
          364|     in commonAttrs // {
          365|       drvPath = assert condition; drv.drvPath;
             |       ^
          366|       outPath = assert condition; drv.outPath;

       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:34:12:
           33|
           34|   strict = derivationStrict drvAttrs;
             |            ^
           35|

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: cannot coerce a set to a string: { scripts = «thunk»; }
```
It used to fail as (at 00e2295834b65fd03a9753f065040dfa75e05cff):
```
$ nix-instantiate -A pypy27Packages.incremental
error:
       … while evaluating the attribute 'drvPath'
         at /tmp/z/nixpkgs/lib/customisation.nix:365:7:
          364|     in commonAttrs // {
          365|       drvPath = assert condition; drv.drvPath;
             |       ^
          366|       outPath = assert condition; drv.outPath;

       … while evaluating the attribute 'drvPath'
         at /tmp/z/nixpkgs/lib/customisation.nix:365:7:
          364|     in commonAttrs // {
          365|       drvPath = assert condition; drv.drvPath;
             |       ^
          366|       outPath = assert condition; drv.outPath;

       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:34:12:
           33|
           34|   strict = derivationStrict drvAttrs;
             |            ^
           35|

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: click-8.1.7 not supported for interpreter pypy
```
Do you know why it fails now with comparison failure instead? `builtins.tryEval` can catch the exception any more.
