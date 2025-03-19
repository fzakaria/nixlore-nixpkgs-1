From: "izelnakri" <izelnakri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitbox-bridge: init at 1.6.1
Date: Wed, 19 Mar 2025 15:18:31 +0000
Message-ID: <387888.rc2003610810@nixpkgs.nixlore.dev>
In-Reply-To: <387888.rc2001887034@nixpkgs.nixlore.dev>
References: <387888@nixpkgs.nixlore.dev> <387888.rc2001887034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387888#discussion_r2003610810
X-GitHub-Login: izelnakri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitbox-bridge/package.nix b/pkgs/by-name/bi/bitbox-bridge/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  stdenv,
> +  fetchFromGitHub,
> +  rustPlatform,
> +  pkg-config,
> +  libudev-zero,
> +}:
> +
> +rustPlatform.buildRustPackage rec {

@HeitorAugustoLN previously I could run:
```sh
nix-build -E 'with import <nixpkgs> { }; callPackage ./pkgs/by-name/bi/bitbox-bitbox/package.nix { }'
```
and it would build this package. How can I build it now? I get this error:
```sh
16:18:06 izelnakri ~/Github/nixpkgs -> package-bitbox-bridge nix-build -E 'with import <nixpkgs> { }; callPackage ./pkgs/by-name/bi/bitbox-bridge/package.nix { }'
error:
       … while calling a functor (an attribute set with a '__functor' attribute)
         at /nix/store/s3bhg6p26cqi1hm2lamjjdwaiq49g2hn-source/lib/customisation.nix:264:13:
          263|     in if missingArgs == {}
          264|        then makeOverridable f allArgs
             |             ^
          265|        # This needs to be an abort so it can't be caught with `builtins.tryEval`,

       … while evaluating a branch condition
         at /nix/store/s3bhg6p26cqi1hm2lamjjdwaiq49g2hn-source/lib/customisation.nix:148:7:
          147|     in
          148|       if isAttrs result then
             |       ^
          149|         result // {

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: expected a set but found a function: «lambda @ /home/izelnakri/Github/nixpkgs/pkgs/by-name/bi/bitbox-bridge/package.nix:10:32»
```
