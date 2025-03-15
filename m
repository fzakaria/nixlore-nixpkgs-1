From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/shairport-sync: add freeform config
Date: Sat, 15 Mar 2025 13:38:55 +0000
Message-ID: <363739.rc1996864597@nixpkgs.nixlore.dev>
In-Reply-To: <363739.patch.c38c90191599@nixpkgs.nixlore.dev>
References: <363739@nixpkgs.nixlore.dev> <363739.patch.c38c90191599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363739#discussion_r1996864597
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/shairport-sync.nix b/nixos/modules/services/networking/shairport-sync.nix
> @@ -29,9 +30,44 @@ in
>  
>        package = lib.options.mkPackageOption pkgs "shairport-sync" { };
>  
> +      config =  mkOption {
> +        type = configFormat.type;
> +        default = {

This should be moved to config otherwise we overwrite it completely when setting the option
