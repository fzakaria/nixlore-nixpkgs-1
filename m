From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/check-meta: Use bespoke type checking
Date: Fri, 22 Dec 2023 02:15:58 +0000
Message-ID: <273935.rc1434653369@nixpkgs.nixlore.dev>
In-Reply-To: <273935.rc1433064768@nixpkgs.nixlore.dev>
References: <273935@nixpkgs.nixlore.dev> <273935.rc1433064768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273935#discussion_r1434653369
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -283,44 +281,36 @@ let
> [...]
> +        str
> +      ];
> +    in union [
> +      (listOf licenseType)
> +      licenseType
> +    ];
> +    sourceProvenance = listOf attrs;
> +    maintainers = listOf (attrsOf any); # TODO use the maintainer type from lib/tests/maintainer-module.nix

If the need to do struct-type checks arises I have an implementation in https://github.com/adisbladis/korora.
