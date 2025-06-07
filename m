From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] lib.modules: init types checkAndMerge to allow adding 'valueMeta'
Date: Sat, 07 Jun 2025 12:14:22 +0000
Message-ID: <391544.rc2133790019@nixpkgs.nixlore.dev>
In-Reply-To: <391544.rc2133088795@nixpkgs.nixlore.dev>
References: <391544@nixpkgs.nixlore.dev> <391544.rc2133088795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391544#discussion_r2133790019
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -1233,13 +1252,25 @@ let
> [...]
> +                  modules = [ { _module.args.name = last loc; } ] ++ allModules defs;
> +                  prefix = loc;
> +                };
> +              in
> +              {
> +                headError = checkDefsForError check loc defs;
> +                value = configuration.config;
> +                valueMeta = configuration;

This line is the core motivation!, along with the analogous one for attribute sets.

------

`configuration` has a `_type` that we shouldn't forward here.
I think it would also be wise to make the forwarding of each individual attribute a conscious decision.
`type` is also confusing in this context, because it includes the definitions as part of the "static module", so let's leave it out for now.

```suggestion
                valueMeta = {
                  inherit (configuration) config options extendModules;
                };
```

Not sure about `class` because it's static, and available in `type.functor.payload.class`.
Should we add `type` instead? Seems generally useful.
