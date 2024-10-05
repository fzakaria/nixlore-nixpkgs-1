From: "t4ccer" <t4ccer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pakcs: 3.6.0 -> 3.7.2, build on ghc9
Date: Sat, 05 Oct 2024 16:52:44 +0000
Message-ID: <346268.rc1788645224@nixpkgs.nixlore.dev>
In-Reply-To: <346268.rc1788544994@nixpkgs.nixlore.dev>
References: <346268@nixpkgs.nixlore.dev> <346268.rc1788544994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346268#discussion_r1788645224
X-GitHub-Login: t4ccer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/pakcs/default.nix b/pkgs/development/compilers/pakcs/default.nix
> @@ -1,25 +1,39 @@
> [...]
> -      }) (super.callPackage ./curry-frontend.nix { });
> +      curry-frontend = lib.pipe (super.callPackage ./curry-frontend.nix { })
> +        [ haskell.lib.doJailbreak
> +          (haskell.lib.compose.overrideCabal (drv: {
> +            inherit src;
> +            postUnpack = "sourceRoot+=/frontend";
> +
> +            # NOTE: We cannot use `appendPatches` because it conflicts with `overrideCabal`

Oh ok `haskell.lib.compose.appendPatch` works, I've tried `haskell.lib.appendPatch` before and it doesn't compose well with `overrideCabal` I guess
```
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:34:12:
           33|
           34|   strict = derivationStrict drvAttrs;
             |            ^
           35|

       … while evaluating derivation 'pakcs-3.7.2'
         whose name attribute is located at /home/t4ccer/repos/github/NixOS/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:336:7

       … while evaluating attribute 'makeFlags' of derivation 'pakcs-3.7.2'
         at /home/t4ccer/repos/github/NixOS/nixpkgs/pkgs/development/compilers/pakcs/default.nix:43:3:
           42|
           43|   makeFlags = [
             |   ^
           44|     "CURRYFRONTEND=${curry-frontend}/bin/curry-frontend"

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: attribute 'override' missing
       at /home/t4ccer/repos/github/NixOS/nixpkgs/pkgs/development/haskell-modules/lib/compose.nix:38:28:
           37|    */
           38|   overrideCabal = f: drv: (drv.override (args: args // {
             |                            ^
           39|     mkDerivation = drv: (args.mkDerivation drv).override f;
           ```
