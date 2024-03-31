From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: add meta.repository (fixed)
Date: Sun, 31 Mar 2024 03:47:11 +0000
Message-ID: <300313.rc1545535003@nixpkgs.nixlore.dev>
In-Reply-To: <300313.rc1545491269@nixpkgs.nixlore.dev>
References: <300313@nixpkgs.nixlore.dev> <300313.rc1545491269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300313#discussion_r1545535003
X-GitHub-Login: AndersonTorres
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

"No" means "This is not what was I talking about".

"Strange" is, more precisely, about the fact the code looks like "I need to grab a piece of information, but that piece of information is hidden after a long and fragile matrioska of nested attributes that can break in unexpected ways".

It should not be so hard to just query `src.meta.homepage`.

On the other hand, the whole check-meta file is equally hard to understand. That's what I meant.
