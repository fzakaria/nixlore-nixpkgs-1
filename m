From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib.types.unique: Check inner type deeply
Date: Mon, 05 Feb 2024 18:37:29 +0000
Message-ID: <284512.rc1478720556@nixpkgs.nixlore.dev>
In-Reply-To: <284512.rc1475262316@nixpkgs.nixlore.dev>
References: <284512@nixpkgs.nixlore.dev> <284512.rc1475262316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284512#discussion_r1478720556
X-GitHub-Login: roberth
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

> making both `types.uniq` and `types.unique` behave in the stricter way. Really it not being strict before should be considered a bug.

Done and agreed.
