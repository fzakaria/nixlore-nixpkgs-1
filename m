From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edk2: use finalAttrs
Date: Fri, 13 Jun 2025 10:35:38 +0000
Message-ID: <416413.rc2144735263@nixpkgs.nixlore.dev>
In-Reply-To: <416413.patch.c0a1892a288c@nixpkgs.nixlore.dev>
References: <416413@nixpkgs.nixlore.dev> <416413.patch.c0a1892a288c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416413#discussion_r2144735263
X-GitHub-Login: katexochen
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

not entirely sure about this one
