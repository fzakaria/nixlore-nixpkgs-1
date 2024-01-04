From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Eval fixes from release-attrpaths-superset.nix optimization (part 2)
Date: Thu, 04 Jan 2024 18:49:21 +0000
Message-ID: <271123.rc1442134594@nixpkgs.nixlore.dev>
In-Reply-To: <271123.patch.f8ea911f7c4e@nixpkgs.nixlore.dev>
References: <271123@nixpkgs.nixlore.dev> <271123.patch.f8ea911f7c4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271123#discussion_r1442134594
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

What was the motivation for this specific change? It makes it so `nix-env -qa` no longer fails and just silently drops the attrpath when querying pacakges that have missing arguments (and therefore ofborg and other CI relies on the previous behavior to catch missing argument errors during outpath calculation)

This still smells like a bug in `nix-env` regardless to me, so this bit in Nixpkgs probably doesn't need to be changed back, but I'm still trying to trace down in that code where/why this throw would be ignored rather than propagated as an eval error
