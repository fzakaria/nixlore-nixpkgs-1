From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.evalModules: add graph attribute
Date: Sun, 08 Jun 2025 15:49:43 +0000
Message-ID: <403839.rc2134748897@nixpkgs.nixlore.dev>
In-Reply-To: <403839.patch.5186921dedc5@nixpkgs.nixlore.dev>
References: <403839@nixpkgs.nixlore.dev> <403839.patch.5186921dedc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403839#discussion_r2134748897
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -483,44 +511,44 @@ let
> [...]
>          in
>          map (attrs: attrs.module) (genericClosure {
> -          startSet = keyFilter modules;
> +          startSet = keyFilter structuredModules;
>            operator = attrs: keyFilter attrs.modules;
>          });
>  
> +      mkGraph =

Personal nitpick, far from widely known: `mk` is for (somewhat dumb) constructor-like functions whereas this one defines a transformation between two shapes.

```suggestion
      toGraph =
```
