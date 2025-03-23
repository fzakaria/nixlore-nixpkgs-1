From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/kernel: Module inclusion improvements
Date: Sun, 23 Mar 2025 19:23:17 +0000
Message-ID: <375975.rc2009205491@nixpkgs.nixlore.dev>
In-Reply-To: <375975.patch.98652f9a901a@nixpkgs.nixlore.dev>
References: <375975@nixpkgs.nixlore.dev> <375975.patch.98652f9a901a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375975#discussion_r2009205491
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -1162,6 +1162,13 @@ rec {
>          nestedTypes.finalType = finalType;
>        };
>  
> +    # A list of attrnames is coerced into an attrset of bools by
> +    # setting the values to true.
> +    attrNamesToTrue = coercedTo
> +      (types.listOf types.str)
> +      (enabled: lib.listToAttrs (map (mod: lib.nameValuePair mod true) enabled))

```suggestion
      (enabledList: lib.genAttrs enabledList (_attrName: true))
```
