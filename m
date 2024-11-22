From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esphome: 2024.10.3 -> 2024.11.0
Date: Fri, 22 Nov 2024 13:40:00 +0000
Message-ID: <357617.c2493794199@nixpkgs.nixlore.dev>
In-Reply-To: <357617@nixpkgs.nixlore.dev>
References: <357617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357617#issuecomment-2493794199
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke `esphome` on  darwin. `glyphsets` depends on `glyphslib` depends on `ufo2ft` depends on `cffsubr` which is broken on darwin:
```
error:
       … while evaluating the attribute 'drvPath'
         at /Volumes/extern/git/nixpkgs/lib/customisation.nix:365:7:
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

       … while calculating requiredPythonModules for python3.12-glyphsets-1.0.0:

       … while calculating requiredPythonModules for python3.12-glyphslib-6.9.0:

       … while calculating requiredPythonModules for python3.12-ufo2ft-3.3.0:

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Package ‘python3.12-cffsubr-0.3.0’ in /Volumes/extern/git/nixpkgs/pkgs/development/python-modules/cffsubr/default.nix:54 is marked as broken, refusing to evaluate.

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
