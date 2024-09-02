From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] modrinth-app: 0.7.1 -> 0.8.2
Date: Mon, 02 Sep 2024 16:17:48 +0000
Message-ID: <336494.rc1741109430@nixpkgs.nixlore.dev>
In-Reply-To: <336494.rc1741047726@nixpkgs.nixlore.dev>
References: <336494@nixpkgs.nixlore.dev> <336494.rc1741047726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336494#discussion_r1741109430
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/modrinth-app/package.nix b/pkgs/by-name/mo/modrinth-app/package.nix
> @@ -33,38 +34,55 @@ symlinkJoin rec {
> [...]
>        ''}
>      )
>  
>      wrapGAppsHook
>    '';
>  
> -  inherit (modrinth-app-unwrapped) meta;
> +  meta = {

I tried to use `builtins.removeAttrs` for this but it seems it still breaks `meta.position`. Not really sure of another way to still have that without explicit `inherit`s :/
