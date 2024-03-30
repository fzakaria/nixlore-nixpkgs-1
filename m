From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: add meta.repository (fixed)
Date: Sat, 30 Mar 2024 20:44:20 +0000
Message-ID: <300313.rc1545494311@nixpkgs.nixlore.dev>
In-Reply-To: <300313.rc1545491269@nixpkgs.nixlore.dev>
References: <300313@nixpkgs.nixlore.dev> <300313.rc1545491269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300313#discussion_r1545494311
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -453,7 +453,32 @@ let
> [...]
> +          if lib.length list == 1
> +          then
> +            lib.elemAt list 0
> +          else
> +            list;
> +      in
> +        unlist (getHomePages (getSrcs attrs));
> +    } // {

> Since the user is somewhat free to set meta.repository, the use of // can bring unexpected outcomes.

what unexpected outcomes?

manually setting `repository` will override the autodetected value, but that is intended behavior.

that link specifically warns of the fact that `//` performs a shallow update, but a shallow update is what is desired here.

> It's better to run this logic inside the block (below name = . . .; below), somewhat like

if you want the field to default to unset (to match the behavior of the other fields), that is impossible, since nix has no equivalent to javascript's `undefined`.
