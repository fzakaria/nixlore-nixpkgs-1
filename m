From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] nixos/auto-upgrade: introduce the concept of desync, for often-failing packages
Date: Thu, 27 Feb 2025 11:06:13 +0000
Message-ID: <385143.rc1973368015@nixpkgs.nixlore.dev>
In-Reply-To: <385143.patch.463f7689c660@nixpkgs.nixlore.dev>
References: <385143@nixpkgs.nixlore.dev> <385143.patch.463f7689c660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385143#discussion_r1973368015
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -882,6 +882,13 @@ rec {
> [...]
>  
> +    overlayType = lib.mkOptionType {
> +      name = "nixpkgs-overlay";
> +      description = "nixpkgs overlay";
> +      check = lib.isFunction;
> +      merge = lib.mergeOneOption;
> +    };
> +

I know this is moved code, but we give more intense scrutiny to contributions to `lib`. Generally we recommend to make a separate PR for it, but maybe that's not quite necessary in this case.

-----

The `lib` manual calls these _extension functions_.

```suggestion
    extensionFunction = lib.mkOptionType {
      name = "extensionFunction";
      description = "extension function";
      check = lib.isFunction;
      # A more capable function is possible, but to be on the safe side, it should reject
      # definitions of the same mkOrder order, because commutativity is somewhat expected
      # and overlay composition is not commutative in the general case.
      merge = lib.mergeOneOption;
    };

```

It also needs documentation in the NixOS manual.
I'm a big fan of tests, but in this case I don't think we need to bother yet.

cc @infinisil and @hsjobeki who I think might be interested
