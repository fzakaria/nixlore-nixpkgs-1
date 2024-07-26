From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.network: ipv6 type, mkNetworkingOption and lib documentation
Date: Fri, 26 Jul 2024 17:05:47 +0000
Message-ID: <326765.rc1693359885@nixpkgs.nixlore.dev>
In-Reply-To: <326765.rc1685022430@nixpkgs.nixlore.dev>
References: <326765@nixpkgs.nixlore.dev> <326765.rc1685022430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326765#discussion_r1693359885
X-GitHub-Login: roberth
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

Another small benefit of a type is that it can behave like `coercedTo` and thereby avoid repeatedly parsing and rendering when the option value is forwarded to other options.
