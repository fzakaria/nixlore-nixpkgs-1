From: "mjoerg" <mjoerg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edk2: use finalAttrs
Date: Fri, 13 Jun 2025 13:08:35 +0000
Message-ID: <416413.rc2145058247@nixpkgs.nixlore.dev>
In-Reply-To: <416413.rc2144735263@nixpkgs.nixlore.dev>
References: <416413@nixpkgs.nixlore.dev> <416413.rc2144735263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416413#discussion_r2145058247
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/edk2/package.nix b/pkgs/by-name/ed/edk2/package.nix
> @@ -164,12 +164,12 @@ let
> [...]
> +          finalAttrsInner:
>            let
> -            attrs = lib.toFunction attrsOrFun finalAttrs;
> +            attrs = lib.toFunction attrsOrFun finalAttrsInner;
>            in
>            {
> -            inherit (edk2) src;
> +            inherit (finalAttrs) src;

That appears to be correct.
