From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rkbin: Update license to unfreeRedistributableFirmware
Date: Wed, 07 Aug 2024 14:44:12 +0000
Message-ID: <332871.c2273649088@nixpkgs.nixlore.dev>
In-Reply-To: <332871@nixpkgs.nixlore.dev>
References: <332871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332871#issuecomment-2273649088
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There are also have some uses of rkbin via _unfreeRedistributableFirmware_ currently.
> 
> https://github.com/NixOS/nixpkgs/blob/fedebce6732443f184a39a9536588feb46978206/pkgs/misc/uboot/default.nix#L280-L291


This basically means "download `rkbin` only for building `ubootNanoPCT4`. In layman terms, there is no redistribution of any binaries from the `rkbin` repository. But, when talking about the `rkbin` _package_ itself, that **will get redistributed**, which needs to have the correct license.

Also, a bit weird but this doesn't build on my aarch64 host:
```
$ nix build github:nixos/nixpkgs/fedebce6732443f184a39a9536588feb46978206#ubootNanoPCT4
       error: Package ‘arm-trusted-firmware-rk3399-2.10.0’ in /nix/store/sdxiik8s09k2h7dlnzaf8v7d2xzfzqab-source/pkgs/misc/arm-trusted-firmware/default.nix:82 has an unfree license (‘bsd3 unfreeRedistributable’), refusing to evaluate.

       a) To temporarily allow unfree packages, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_UNFREE=1

          Note: When using `nix shell`, `nix build`, `nix develop`, etc with a flake,
                then pass `--impure` in order to allow use of environment variables.

       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowUnfree = true; }
       in configuration.nix to override this.

       Alternatively you can configure a predicate to allow specific packages:
         { nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) [
             "arm-trusted-firmware-rk3399"
           ];
         }

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowUnfree = true; }
       to ~/.config/nixpkgs/config.nix.
```

Does the same command build anything for you?
