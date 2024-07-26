From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.network: ipv6 type, mkNetworkingOption and lib documentation
Date: Fri, 26 Jul 2024 17:06:44 +0000
Message-ID: <326765.rc1693360773@nixpkgs.nixlore.dev>
In-Reply-To: <326765.rc1685022430@nixpkgs.nixlore.dev>
References: <326765@nixpkgs.nixlore.dev> <326765.rc1685022430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326765#discussion_r1693360773
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -770,6 +772,21 @@ rec {
> [...]
> +    };
> +
> +    ipv6Addr = elemType: mkOptionType {
> +      name = "Attribute set of parsed IPv6 address";
> +      descriptionClass = "noun";
> +      check = v: isAttrs v && all (el: hasAttr el v) ["address" "addressCidr" "prefixLength" "_address" ];
> +      merge = mergeEqualOption;
> +    };

AFAIK ipv6 looks the same in urls, the only difference is having to put ports in brackets, which you also do in other environments. Do you have an example of the different v6 representations?
