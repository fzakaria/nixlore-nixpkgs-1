From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `tensoflow-bin: unsupported configuration: x86_64-darwin_312` / `beets-2.0.0` evaluation error
Date: Mon, 18 Nov 2024 10:37:47 +0000
Message-ID: <356030.c2482641338@nixpkgs.nixlore.dev>
In-Reply-To: <356030@nixpkgs.nixlore.dev>
References: <356030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356030#issuecomment-2482641338
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First of all, welcome to the Nix world. To be really accurate, what you are experiencing is an evaluation error, and not a build error. The Nix expressions Nixpkgs defines do not allow Nix to even try building the attribute `python312Packages.tensorflow-bin`.

Now to the subject, on the [community's Darwin builder](https://nix-community.org/community-builder/), I tried to:
```
nix build -Lf. python312Packages.tensorflow-bin
```
And got a different error:
```
error:
       _ while evaluating the attribute 'drvPath'
         at /Users/doronbehar/nixpkgs/lib/customisation.nix:365:7:
          364|     in commonAttrs // {
          365|       drvPath = assert condition; drv.drvPath;
             |       ^
          366|       outPath = assert condition; drv.outPath;

       _ while evaluating the attribute 'drvPath'
         at /Users/doronbehar/nixpkgs/lib/customisation.nix:365:7:
          364|     in commonAttrs // {
          365|       drvPath = assert condition; drv.drvPath;
             |       ^
          366|       outPath = assert condition; drv.outPath;

       _ while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:34:12:
           33|
           34|   strict = derivationStrict drvAttrs;
             |            ^
           35|

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Package _python3.12-jaraco-path-3.7.1_ in /Users/doronbehar/nixpkgs/pkgs/development/python-modules/jaraco-path/default.nix:30 is marked as broken, refusing to evaluate.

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
And on a Linux machine I ran:
```
nix why-depends --all --derivation --precise .\#python312Packages.{tensorflow-bin,jaraco-path}
```
And got:
```
/nix/store/i8m9a892if52493vpfmardz1wplwv2jl-python3.12-tensorflow-2.18.0.drv
└───/: ….2.0.drv",["out"]),("/nix/store/l3pglkx17nrqy1qqpr0jpxlb2c4hx5s2-python3.12-distutils-75.1.0.drv…
    → /nix/store/l3pglkx17nrqy1qqpr0jpxlb2c4hx5s2-python3.12-distutils-75.1.0.drv
    └───/: …14.0.drv",["out"]),("/nix/store/c2g8dw12zqb8jlxwmf41h2p0gd7ry879-python3.12-jaraco-path-3.7.1.dr…
        → /nix/store/c2g8dw12zqb8jlxwmf41h2p0gd7ry879-python3.12-jaraco-path-3.7.1.drv
```
Let's ask what @dotlambda thinks about it, they already perform alot of changes in #354627 .
