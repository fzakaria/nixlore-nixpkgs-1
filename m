From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups-filters: 1.28.17 -> 2.0.1
Date: Tue, 26 Nov 2024 20:48:08 +0000
Message-ID: <358724.rc1859205706@nixpkgs.nixlore.dev>
In-Reply-To: <358724.patch.f1f9a54031db@nixpkgs.nixlore.dev>
References: <358724@nixpkgs.nixlore.dev> <358724.patch.f1f9a54031db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358724#discussion_r1859205706
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/filters.nix b/pkgs/misc/cups/filters.nix
> @@ -30,70 +30,41 @@
>  , withAvahi ? true
>  }:
>  
> -let
> +(if !withAvahi then lib.warn "the 'withAvahi' parameter to 'cups-filters' is deprecated, as the cops-browsed component (which does not make sense without avahi) has been split out of the cups-filters package (which no longer needs avahi)" else lib.id)

```suggestion
(if !withAvahi then lib.warn "the 'withAvahi' parameter to 'cups-filters' is deprecated, as the cups-browsed component (which does not make sense without avahi) has been split out of the cups-filters package (which no longer needs avahi)" else lib.id)
```
