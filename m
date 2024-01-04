From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Eval fixes from release-attrpaths-superset.nix optimization (part 2)
Date: Thu, 04 Jan 2024 19:16:09 +0000
Message-ID: <271123.rc1442159075@nixpkgs.nixlore.dev>
In-Reply-To: <271123.rc1442134594@nixpkgs.nixlore.dev>
References: <271123@nixpkgs.nixlore.dev> <271123.rc1442134594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271123#discussion_r1442159075
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -200,7 +200,9 @@ rec {
>        # Only show the error for the first missing argument
>        error = errorForArg missingArgs.${head (attrNames missingArgs)};
>  
> -    in if missingArgs == {} then makeOverridable f allArgs else abort error;
> +    in if missingArgs == {}
> +       then makeOverridable f allArgs
> +       else throw "lib.customisation.callPackageWith: ${error}";

Nope, this is intended behavior in Nix:

> Throw an error message *s*. This usually aborts Nix expression
> evaluation, but in `nix-env -qa` and other commands that try to
> evaluate a set of derivations to get information about those
> derivations, a derivation that throws an error is silently skipped
> (which is not the case for `abort`).

https://nixos.org/manual/nix/stable/language/builtins.html#builtins-throw
