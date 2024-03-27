From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Add `types.attrTag`
Date: Wed, 27 Mar 2024 01:01:59 +0000
Message-ID: <284551.rc1540327504@nixpkgs.nixlore.dev>
In-Reply-To: <284551.rc1540200297@nixpkgs.nixlore.dev>
References: <284551@nixpkgs.nixlore.dev> <284551.rc1540200297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284551#discussion_r1540327504
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/option-types.section.md b/nixos/doc/manual/development/option-types.section.md
> @@ -279,6 +282,85 @@ Submodules are detailed in [Submodule](#section-option-types-submodule).
> [...]
> +
> +If the built-in Nix value types provide enough distinction, you simplify your syntax with a [union type](#sec-option-types-unions) instead.
> +
> +`types.attrTag` *`{ attr1 = t1; attr2 = t2; ... }`*
> +
> +:   An attribute set containing one attribute, whose name must be picked from
> +    the attribute set (`attr1`, etc) and whose value must be of the accompanying
> +    type.

Maybe something can be done to allow a static default of sorts, bypassing the `config` up to the point where the tag is decided. This would have to use https://github.com/NixOS/nixpkgs/pull/296979, because asking users to provide a `mkDefault` definition is not reasonable.
Might be something for a follow-up. Definitely needs docs.
