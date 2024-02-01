From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib.types.unique: Check inner type deeply
Date: Thu, 01 Feb 2024 22:44:05 +0000
Message-ID: <284512.rc1475262316@nixpkgs.nixlore.dev>
In-Reply-To: <284512.patch.2b4a1a1d4f9d@nixpkgs.nixlore.dev>
References: <284512@nixpkgs.nixlore.dev> <284512.patch.2b4a1a1d4f9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284512#discussion_r1475262316
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/option-types.section.md b/nixos/doc/manual/development/option-types.section.md
> @@ -326,7 +326,14 @@ Composed types are types that take a type as parameter. `listOf
> [...]
> -    definitions are declared only once.
> +    definitions are provided only once.
> +
> +    ::: {.warning}
> +    Deep type checks will not be performed. If you need `t` to check attribute
> +    values or list items, use `types.unique` instead.
> +    A future version of the module system may change `types.uniq` to match
> +    `types.unique`'s behavior; to also check those lazy substructures.

Not a fan of intentionally different behavior for two functions that originally had the same behavior. I don't think there's a good reason these should be distinguished like that.

I'd be in favor of making both `types.uniq` and `types.unique` behave in the stricter way. Really it not being strict before should be considered a bug.
