From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: add meta.repository (fixed)
Date: Sun, 31 Mar 2024 18:34:00 +0000
Message-ID: <300313.rc1545769671@nixpkgs.nixlore.dev>
In-Reply-To: <300313.rc1545491269@nixpkgs.nixlore.dev>
References: <300313@nixpkgs.nixlore.dev> <300313.rc1545491269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300313#discussion_r1545769671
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

most of check-meta actually has to do with reccomending remediations for how to fix common errors (such as enabling NIXPKGS_ALLOW_UNFREE)

the actual verification is relatively simple.

> It should not be so hard to just query src.meta.homepage

no, but unfortunately we are running into a significant downside of lazy evaluation here, and there's not a ton we can do.
