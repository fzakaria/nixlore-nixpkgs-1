From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/check-meta: Use bespoke type checking
Date: Wed, 20 Dec 2023 18:42:13 +0000
Message-ID: <273935.rc1433062711@nixpkgs.nixlore.dev>
In-Reply-To: <273935.patch.4a5f2bd6e88c@nixpkgs.nixlore.dev>
References: <273935@nixpkgs.nixlore.dev> <273935.patch.4a5f2bd6e88c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273935#discussion_r1433062711
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -283,44 +281,36 @@ let
> [...]
> -      licenseType = either (attrsOf anything) str; # TODO disallow `str` licenses, use a module
> -    in either licenseType (listOf licenseType);
> -    sourceProvenance = listOf lib.types.attrs;
> -    maintainers = listOf (attrsOf anything); # TODO use the maintainer type from lib/tests/maintainer-module.nix
> +      licenseType = union [
> +        (attrsOf any)
> +        str
> +      ];

> TODO disallow `str` licenses, use a module

This TODO disappeared
