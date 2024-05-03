From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kernel: Fix infinite recursion between version and patches
Date: Fri, 03 May 2024 07:48:28 +0000
Message-ID: <306790.c2092485576@nixpkgs.nixlore.dev>
In-Reply-To: <306790@nixpkgs.nixlore.dev>
References: <306790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306790#issuecomment-2092485576
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has broken `rust-out-of-tree-module` for kernels with Rust support, which you can reproduce by attempting to evaluate `nixosTests.kernel-rust`.  Would you mind having a look?
```
error:
       … while evaluating the attribute 'drvPath'
         at /home/qyliss/src/nixpkgs/lib/customisation.nix:365:7:
          364|     in commonAttrs // {
          365|       drvPath = assert condition; drv.drvPath;
             |       ^
          366|       outPath = assert condition; drv.outPath;

       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:9:12:
            8|
            9|   strict = derivationStrict drvAttrs;
             |            ^
           10|

       … while evaluating the option `nodes.machine.system.systemBuilderCommands':

       … while evaluating definitions from `/home/qyliss/src/nixpkgs/nixos/modules/system/boot/kernel.nix':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Package ‘rust-out-of-tree-module’ in /home/qyliss/src/nixpkgs/pkgs/os-specific/linux/rust-out-of-tree-module/default.nix:21 is marked as broken, refusing to evaluate.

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
