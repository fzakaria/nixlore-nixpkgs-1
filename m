From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binlore: migrate override lore to package passthru
Date: Mon, 17 Jun 2024 09:34:16 +0000
Message-ID: <311811.rc1642505724@nixpkgs.nixlore.dev>
In-Reply-To: <311811.rc1632408209@nixpkgs.nixlore.dev>
References: <311811@nixpkgs.nixlore.dev> <311811.rc1632408209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311811#discussion_r1642505724
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/binlore/default.nix b/pkgs/development/tools/analysis/binlore/default.nix
> @@ -56,58 +56,160 @@ let
> [...]
> +
> +    Writing every override explicitly in a Nix list would be tedious
> +    for large packages, but this small shell DSL enables us to express
> +    many overrides efficiently via pathname expansion/globbing.
> +
> +    Here's a very general example of both functions:
> +
> +    passthru.binlore = (binlore.synthesize finalAttrs.finalPackage ''

`passthru` is indeed intended to be added to all outputs, and it does not support customization per individual output.
Adding that is somewhat non-trivial, and `mkDerivation` needs to ditch `extendDerivation` for something more capable and integrated, which is arguably a good thing to do anyway. (Extending must never be done externally like that, but be handled by the abstraction that manages the fixpoint, which in this case is `mkDerivation` itself.)
