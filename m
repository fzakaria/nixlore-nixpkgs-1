From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] by-name-overlay: don't include empty directories
Date: Mon, 09 Sep 2024 21:39:34 +0000
Message-ID: <340778.rc1750973871@nixpkgs.nixlore.dev>
In-Reply-To: <340778.patch.c6aa1f705836@nixpkgs.nixlore.dev>
References: <340778@nixpkgs.nixlore.dev> <340778.patch.c6aa1f705836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340778#discussion_r1750973871
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/by-name-overlay.nix b/pkgs/top-level/by-name-overlay.nix
> @@ -31,9 +31,11 @@ let
> [...]
>        { }
>      else
> -      mapAttrs
> -        (name: _: baseDirectory + "/${shard}/${name}/package.nix")
> -        (readDir (baseDirectory + "/${shard}"));
> +      lib.filterAttrs (_: path: builtins.pathExists path) (
> +        mapAttrs (name: _: baseDirectory + "/${shard}/${name}/package.nix") (
> +          readDir (baseDirectory + "/${shard}")

Perhaps this is a use case for `lib.pipe`?
