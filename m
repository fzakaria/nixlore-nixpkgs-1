From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs/top-level: make package sets composable (reapply)
Date: Wed, 05 Feb 2025 15:04:13 +0000
Message-ID: <376988.c2637117210@nixpkgs.nixlore.dev>
In-Reply-To: <376988@nixpkgs.nixlore.dev>
References: <376988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376988#issuecomment-2637117210
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently taking a short break from Nixpkgs, but since we were affected by this in nix-darwin: I’m afraid I do think a revert is the best option here. I’m generally not all that fussed about backwards compatibility, but in this case we’ve broken basically every third‐party user of the module system that instantiates Nixpkgs without any warning period or even a helpful error message. [Over 50 people](https://github.com/LnL7/nix-darwin/issues/1317) were confused by their nix-darwin systems suddenly breaking with an obscure error message over the past couple days, and I believe Home Manager is [still broken](https://github.com/nix-community/home-manager/issues/6409). Breaking changes are often necessary and we’re happy to embrace them on the nix-darwin end, but this one wasn’t very graceful.

I do agree that the whole system elaboration procedure conflates inputs and outputs in a problematic way. I would like to see a world where we have a clear delineation between stuff the Nixpkgs user supplies to specify the desired platform and derived properties that are inferred from that specification. I’m not sure if this quite solves that problem, though; I’m worried about the idea that we should be reducing platforms to their double string when reading and adjusting them, which seems like it might get in the way of respecting platforms with the same system double string but more obscure settings changed and even reduce compositionality as a result?

> You should be able to replace that with `config.nixpkgs.pkgs.stdenv.hostPlatform.system`.

I’m also a bit concerned that this incorrect replacement is being suggested:

```
nix-repl> darwin.linux-builder.nixosConfig.nixpkgs.pkgs.stdenv.hostPlatform.system
error:
       … while evaluating the attribute 'value'
         at /nix/store/6zgxj37rf9nsf5r0pd4pvwdazpbpnqi4-source/lib/modules.nix:846:9:
          845|     in warnDeprecation opt //
          846|       { value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          847|         inherit (res.defsFinal') highestPrio;

       … while evaluating the option `nixpkgs.pkgs':

       … while evaluating the attribute 'mergedValue'
         at /nix/store/6zgxj37rf9nsf5r0pd4pvwdazpbpnqi4-source/lib/modules.nix:881:5:
          880|     # Type-check the remaining definitions, and merge them. Or throw if no definitions.
          881|     mergedValue =
             |     ^
          882|       if isDefined then

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: The option `nixpkgs.pkgs' was accessed but has no value defined. Try setting the option.
```

I think the correct construction is `‹NixOS system›.pkgs.stdenv.hostPlatform.system`. In the case of `linux-builder`, it only exposes the configuration, so I think the correct expression is actually `(darwin.linux-builder.nixosConfig._module.specialArgs.pkgs or darwin.linux-builder.nixosConfig._module.args.pkgs).stdenv.hostPlatform.system`, which is (a) a mouthful (b) pretty counterintuitive (I seriously doubt people will rederive this accurately across the ecosystem) and (c) a really indirect‐feeling way to access this basic property. `darwin.linux-builder` should probably re‐export its package set, but in general I feel like either `nixpkgs.pkgs` should be guaranteed to always be set or there should be another option to access the full elaborated system.
