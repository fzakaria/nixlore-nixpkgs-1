From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types: attrsWith named placeholder
Date: Sat, 05 Oct 2024 01:06:38 +0000
Message-ID: <344216.rc1788455275@nixpkgs.nixlore.dev>
In-Reply-To: <344216.rc1781965008@nixpkgs.nixlore.dev>
References: <344216@nixpkgs.nixlore.dev> <344216.rc1781965008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344216#discussion_r1788455275
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -568,48 +568,52 @@ rec {
> [...]
>        emptyValue = { value = {}; };
> -      getSubOptions = prefix: elemType.getSubOptions (prefix ++ ["<name>"]);
> +      getSubOptions = prefix: elemType.getSubOptions (prefix ++ ["<${name}>"]);
>        getSubModules = elemType.getSubModules;
> -      substSubModules = m: lazyAttrsOf (elemType.substSubModules m);
> -      functor = (defaultFunctor name) // { wrapped = elemType; };
> +      substSubModules = m: attrsWith { elemType = elemType.substSubModules m; inherit name lazy; };
> +      functor = (defaultFunctor typeName) // { wrapped = elemType; };

I went ahead and pushed a commit with how I think it should be implemented, I hope you don't mind!
