From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types: attrsWith named placeholder
Date: Sat, 05 Oct 2024 06:50:17 +0000
Message-ID: <344216.rc1788525720@nixpkgs.nixlore.dev>
In-Reply-To: <344216.rc1781965008@nixpkgs.nixlore.dev>
References: <344216@nixpkgs.nixlore.dev> <344216.rc1781965008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344216#discussion_r1788525720
X-GitHub-Login: hsjobeki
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

Yes. Big thanks for doing the name merging.

 I was confused if i was supposed to add additional attributes to the functor.
