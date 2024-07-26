From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.network: ipv6 type, mkNetworkingOption and lib documentation
Date: Fri, 26 Jul 2024 17:03:33 +0000
Message-ID: <326765.rc1693357829@nixpkgs.nixlore.dev>
In-Reply-To: <326765.rc1685022430@nixpkgs.nixlore.dev>
References: <326765@nixpkgs.nixlore.dev> <326765.rc1685022430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326765#discussion_r1693357829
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

I'd generally recommend `types.coercedTo` over `apply`.
They achieve the same effect, but a type creates a more consistent experience between modules, and is easier to use than a separately specified functions, particularly when nesting into other types, such as `oneOf`.

> `outPath`

Not sure; only if it is ok to always present it the same way, which I believe might not be ideal for IPv6, which looks different when used in URLs.
Whereas `"http://${ip}"` was safe in IPv4, we should use something like `"http://${toURLHost ip}"` for IPv6 and mixed use cases. However, we don't want that behavior for e.g. some network routing configuration, where the brackets are not expected.
By omitting `outPath`, we force module authors to look up the address rendering functions, and make the right decision for their use case.
