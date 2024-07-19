From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.network: ipv6 type, mkNetworkingOption and lib documentation
Date: Fri, 19 Jul 2024 21:47:08 +0000
Message-ID: <326765.rc1685022430@nixpkgs.nixlore.dev>
In-Reply-To: <326765.patch.83405ebf0d00@nixpkgs.nixlore.dev>
References: <326765@nixpkgs.nixlore.dev> <326765.patch.83405ebf0d00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326765#discussion_r1685022430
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

I think it's fine if we only have the *Str types and recommend users of the types to also do an `apply`, in practice this would look something like:
```nix
listenAddress = lib.mkOption {
  type = lib.types.ipv6AddrStr;
  apply = fromString;
  ...
};
```

And then whenever `config.service.foo.listenAddress` gets accessed, it returns the `attrset`
We can also set the `outPath` key in the attrSet returned by `fromString` to the initial input, means that whenever the user tries to just do a string substitution like `"${config.service.foo.listenAddress}"` they get the same value they put in, but they still can just access and treat the value like a normal attrset.

We could also write a function like:
```nix
let
  lib.mkNetworkingOption = attrSet: lib.mkOption (attrSet // {
    type = lib.types.ipv${attrSet.type}AddrStr;
    apply = x: attrSet.apply (lib.fromString x);
  });
```
and tell people they are supposed to use those and keep the types internal.
*(this is just a rough sketch of what this could look like, there are quite a few more checks that should be done here to e.g. give proper error messages)

cc @roberth here since I'm not quite sure what the best solution for this problem would be and believe you have more experience with the module system.
