From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Reduce warning spam from `nix search`
Date: Tue, 12 Nov 2024 09:54:18 +0000
Message-ID: <355271.rc1837802286@nixpkgs.nixlore.dev>
In-Reply-To: <355271.patch.cf9805af62a0@nixpkgs.nixlore.dev>
References: <355271@nixpkgs.nixlore.dev> <355271.patch.cf9805af62a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355271#discussion_r1837802286
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/derivations.nix b/lib/derivations.nix
> @@ -206,4 +206,40 @@ in
>    optionalDrvAttr =
>      cond:
>      value: if cond then value else null;
> +
> +  /**
> +    Wrap a derivation such that instantiating it produces a warning.
> +


Maybe also wrap `override` and `overrideAttrs` if they exist? That doesn't cover all possible overriding functions (`passthru.withFoo = finalAttrs.finalPackage.overrideAttrs ...;`) but that's quite rare.

Perhaps it'd be better to cover all attributes except like `meta`, `name` and `type`?

Regardless of what works best, it would be good to document how it works.
