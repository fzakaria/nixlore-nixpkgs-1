From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: add meta.repository (fixed)
Date: Mon, 01 Apr 2024 13:38:57 +0000
Message-ID: <300313.rc1546341554@nixpkgs.nixlore.dev>
In-Reply-To: <300313.rc1545491269@nixpkgs.nixlore.dev>
References: <300313@nixpkgs.nixlore.dev> <300313.rc1545491269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300313#discussion_r1546341554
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

hmm... i guess we could just make it default to the empty list and be a bit different.  i believe nixos search treats unset as an empty list anyways.
