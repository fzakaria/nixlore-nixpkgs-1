From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: lib.composeExtensions reference to overlays
Date: Mon, 08 Jul 2024 09:56:27 +0000
Message-ID: <325479.rc1668343515@nixpkgs.nixlore.dev>
In-Reply-To: <325479.patch.b8c8cbbbdf66@nixpkgs.nixlore.dev>
References: <325479@nixpkgs.nixlore.dev> <325479.patch.b8c8cbbbdf66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325479#discussion_r1668343515
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fixed-points.nix b/lib/fixed-points.nix
> @@ -311,28 +311,40 @@ rec {
> [...]
>  
> -    : 3\. Function argument
> +    : The initial value for the fixpoint iteration.
>  
>      `prev`
>  
> -    : 4\. Function argument
> +    : The initial value for the second argument of `f`

This seems more relevant to `f` and easier to describe there.
Here we can describe what it is instead of how it's used.

```suggestion
    : The return value of the original function that is extended by the overlays `f` and `g`.
      If `composeExtensions f g` is itself used in a composition of overlays, then any overlays that precede it can be considered to be part of "the original function".
```
