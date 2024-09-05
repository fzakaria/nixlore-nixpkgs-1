From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3PackagesWithNumpy2: init
Date: Thu, 05 Sep 2024 03:28:14 +0000
Message-ID: <339657.c2330524185@nixpkgs.nixlore.dev>
In-Reply-To: <339657@nixpkgs.nixlore.dev>
References: <339657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339657#issuecomment-2330524185
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doing some quick checks, I'm getting that 3660 additional derivations would be built by Hydra, that's about 39.4% of python3Packages, definitely not insignificant.

Code
```nix
let
  pkgs = import ./. {};
  inherit (pkgs) lib;
  all = lib.attrNames pkgs.python3Packages;
  grouped = lib.partition (name:
    builtins.tryEval (pkgs.python3Packages.${name}.outPath or null)
    == builtins.tryEval (pkgs.python3PackagesWithNumpy2.${name}.outPath or null)
  ) all;

  additional = lib.length grouped.wrong;
  total = lib.length all;
in
"${toString additional} additional derivations would be built by Hydra, about ${toString (100.0 / total * additional)}% of the python3Packages"
```
