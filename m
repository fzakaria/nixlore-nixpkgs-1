From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] lib.modules: init types checkAndMerge to allow adding 'valueMeta'
Date: Sat, 07 Jun 2025 12:16:47 +0000
Message-ID: <391544.rc2133791657@nixpkgs.nixlore.dev>
In-Reply-To: <391544.rc2133106337@nixpkgs.nixlore.dev>
References: <391544@nixpkgs.nixlore.dev> <391544.rc2133106337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391544#discussion_r2133791657
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -1463,8 +1561,33 @@ let
> [...]
> +        if elemType.merge ? v2 then
> +          elemType
> +          // {
> +            check = x: elemType.check x && check x;
> +            merge = {
> +              __functor =
> +                self: loc: defs:
> +                (self.v2 { inherit loc defs; }).value;

I don't think we should get ahead of ourselves, but if we decide that it's better to deprecate, I think we could do it in a reasonably user friendly way with a warn-error-remove deprecation cycle in future releases.
