From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Eval fixes from release-attrpaths-superset.nix optimization (part 2)
Date: Thu, 04 Jan 2024 21:01:55 +0000
Message-ID: <271123.rc1442249359@nixpkgs.nixlore.dev>
In-Reply-To: <271123.rc1442134594@nixpkgs.nixlore.dev>
References: <271123@nixpkgs.nixlore.dev> <271123.rc1442134594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271123#discussion_r1442249359
X-GitHub-Login: infinisil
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

Revert and eval fixes in https://github.com/NixOS/nixpkgs/pull/278777
