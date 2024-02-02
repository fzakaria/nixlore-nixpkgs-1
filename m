From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: Add optionalDrvAttr to conditionally set drv attributes.
Date: Fri, 02 Feb 2024 20:46:03 +0000
Message-ID: <285108.rc1476712515@nixpkgs.nixlore.dev>
In-Reply-To: <285108.patch.ca1262a4832b@nixpkgs.nixlore.dev>
References: <285108@nixpkgs.nixlore.dev> <285108.patch.ca1262a4832b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285108#discussion_r1476712515
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/derivations.nix b/lib/derivations.nix
> @@ -98,4 +98,30 @@ in
> [...]
> +  /* Conditionally set a derivation attribute.
> +
> +     Because `mkDerivation` sets `__ignoreNulls = true`, a derivation
> +     attribute set to `null` will not impact the derivation output hash.
> +     Thus, this function passes through its `value` argument if the `cond`
> +     is `true`, but returns `null` if not.
> +
> +     Type: optionalDrvAttr :: Bool -> a -> a?

```suggestion
     Type: optionalDrvAttr :: Bool -> a -> a | Null
```
