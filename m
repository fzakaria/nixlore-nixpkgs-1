From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.customisation: add makeOverridableGeneric
Date: Thu, 21 Mar 2024 14:11:16 +0000
Message-ID: <288431.rc1533991393@nixpkgs.nixlore.dev>
In-Reply-To: <288431.patch.041b1c6440e8@nixpkgs.nixlore.dev>
References: <288431@nixpkgs.nixlore.dev> <288431.patch.041b1c6440e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288431#discussion_r1533991393
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/customisation.nix b/lib/customisation.nix
> @@ -66,6 +66,56 @@ rec {
>          __spliced = {} // (mapAttrs (_: sDrv: overrideDerivation sDrv f) drv.__spliced);
>        });
>  
> +  makeOverridableGeneric =
> +    {
> +      name,
> +      inner,
> +      wrap ? [],

Does this argument enables wrapping existing overriders such as `overrideAttrs` and `override`? If so, how about giving it some sensible default elements`?
```suggestion
      wrap ? [ "override" "overrideAttrs" "overrideDerivation" ],
```
