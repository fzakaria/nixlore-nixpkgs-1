From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib/deprecated: alias mapAttrsFlatten to mapAttrsToList
Date: Fri, 19 Jul 2024 08:45:15 +0000
Message-ID: <328381.rc1684059808@nixpkgs.nixlore.dev>
In-Reply-To: <328381.patch.b9c51260d062@nixpkgs.nixlore.dev>
References: <328381@nixpkgs.nixlore.dev> <328381.patch.b9c51260d062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328381#discussion_r1684059808
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/deprecated/misc.nix b/lib/deprecated/misc.nix
> @@ -212,7 +212,8 @@ let
>      else closePropagationSlow;
>  
>    # calls a function (f attr value ) for each record item. returns a list
> -  mapAttrsFlatten = f: r: map (attr: f attr r.${attr}) (attrNames r);
> +  # Renamed to lib.attrsets.mapAttrsToList.
> +  mapAttrsFlatten = mapAttrsToList;

Should we also add `warnIf` to formally deprecate `mapAttrsFlatten` in 24.11?
