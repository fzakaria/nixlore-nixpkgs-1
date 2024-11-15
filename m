From: "cu1ch3n" <cu1ch3n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autosubst2: init at 0-unstable-2022-07-04
Date: Fri, 15 Nov 2024 02:09:01 +0000
Message-ID: <355211.rc1843100953@nixpkgs.nixlore.dev>
In-Reply-To: <355211.rc1841923088@nixpkgs.nixlore.dev>
References: <355211@nixpkgs.nixlore.dev> <355211.rc1841923088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355211#discussion_r1843100953
X-GitHub-Login: cu1ch3n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autosubst2/package.nix b/pkgs/by-name/au/autosubst2/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  ];
> +  doCheck = false;
> +
> +  homepage = "https://github.com/uds-psl/autosubst2";
> +  description = "Tool for generating de Bruijn boilerplate Coq code to handle substitutions in languages with binders";
> +  maintainers = with lib.maintainers; [ chen ];
> +  license = lib.licenses.bsd3;
> +  mainProgram = "as2-exe";

After changing this I got a build error:

```
➜  nixpkgs git:(init-autosubst2) nix-build -A autosubst2
error:
       … while calling a functor (an attribute set with a '__functor' attribute)
         at /home/chen/Development/nixpkgs/lib/customisation.nix:264:13:
          263|     in if missingArgs == {}
          264|        then makeOverridable f allArgs
             |             ^
          265|        # This needs to be an abort so it can't be caught with `builtins.tryEval`,

       … while evaluating a branch condition
         at /home/chen/Development/nixpkgs/lib/customisation.nix:148:7:
          147|     in
          148|       if isAttrs result then
             |       ^
          149|         result // {

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: function 'anonymous lambda' called without required argument 'license'
       at /home/chen/Development/nixpkgs/pkgs/development/haskell-modules/generic-builder.nix:32:1:
           31|
           32| { pname
             | ^
           33| , dontStrip ? outputsJS
```

I think the doc for the Meta attributes of `haskellPackages.mkDerivation` is saying that the meta info will be transparently set in `meta` of the resulting derivation by the builder: https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/haskell.section.md#meta-attributes-haskell-derivation-meta
