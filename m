From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers/hydra-report.hs: migrate to nix-eval-jobs
Date: Fri, 08 Aug 2025 15:58:34 +0000
Message-ID: <425216.c3168390041@nixpkgs.nixlore.dev>
In-Reply-To: <425216@nixpkgs.nixlore.dev>
References: <425216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425216#issuecomment-3168390041
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alternatively, we can add a wrapper around `release-haskell.nix` for nix-env:

Separate file:
```nix
let
  lib = import ./lib;
  releaseHaskell = import ./pkgs/top-level/release-haskell.nix { };
  recurseIntoAttrsRecursively =
    attr:
    lib.recurseIntoAttrs (lib.mapAttrs (
      _: v:
      if lib.isAttrs v && !lib.isDerivation v then
        recurseIntoAttrsRecursively v
      else
        v
    ) attr);
in
recurseIntoAttrsRecursively releaseHaskell
```
Call this file with:
```
nix-env -f <file> -qa --meta --json
```
This does take significantly longer than the nix-env call I had before with 2:23 minutes. But it's still faster than nix-eval-jobs.

(I did not test either nix-env variant for completeness, so maybe they differed in size)
