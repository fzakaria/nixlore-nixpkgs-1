From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] lib.modules: init types checkAndMerge to allow adding 'valueMeta'
Date: Sat, 07 Jun 2025 00:22:09 +0000
Message-ID: <391544.rc2133106337@nixpkgs.nixlore.dev>
In-Reply-To: <391544.patch.cd2e5bd46c01@nixpkgs.nixlore.dev>
References: <391544@nixpkgs.nixlore.dev> <391544.patch.cd2e5bd46c01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391544#discussion_r2133106337
X-GitHub-Login: MattSturgeon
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

Will v2 types have to support v1 forever? I expect there's a lot of code out there that assumes `merge` is a function that can be called; especially out-of-tree code. Removing the functor could break a lot of assumptions, even if it was done a long way off in the future.

I don't see this as a problem, per se. Especially if test cases cover both v1 and v2 usage, for all types that implement v2.
