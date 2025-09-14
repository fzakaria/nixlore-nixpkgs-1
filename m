From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/firewalld: init
Date: Sun, 14 Sep 2025 10:21:50 +0000
Message-ID: <398587.rc2347239290@nixpkgs.nixlore.dev>
In-Reply-To: <398587.patch.cb2857835654@nixpkgs.nixlore.dev>
References: <398587@nixpkgs.nixlore.dev> <398587.patch.cb2857835654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398587#discussion_r2347239290
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firewalld/service.nix b/nixos/modules/services/networking/firewalld/service.nix
> @@ -0,0 +1,121 @@
> [...]
> +
> +  config = lib.mkIf cfg.enable {
> +    environment.etc = lib.mapAttrs' (
> +      name: value:
> +      lib.nameValuePair "firewalld/services/${name}.xml" {
> +        source = format.generate "firewalld-service-${name}.xml" {
> +          service = filterNullAttrs (
> +            lib.mergeAttrsList [

Note: `mergeAttrsList` is not recursive, it just uses the `//` operator under the hood.

In this case, since you only have two attrsets being merged, I'd recomend using the operator yourself so there are fewer potential points of confusion.

Or alternatively, if you need a recursive update, use [`recursiveUpdate`](https://noogle.dev/f/lib/recursiveUpdate).

It may also make sense to have filtered out the nulls _before_ doing the merge, in case a LHS non-null is shadowed by a RHS null?
