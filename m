From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/steam: add option `extraPackages` `fontPackages`, fix CJK fonts on client
Date: Wed, 22 May 2024 07:47:19 +0000
Message-ID: <312268.rc1609463577@nixpkgs.nixlore.dev>
In-Reply-To: <312268.patch.164f66169a0b@nixpkgs.nixlore.dev>
References: <312268@nixpkgs.nixlore.dev> <312268.patch.164f66169a0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312268#discussion_r1609463577
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
> @@ -177,7 +177,21 @@ in {
>        };
>      };
>  
> -    programs.steam.extraPackages = config.fonts.packages;
> +    programs.steam.extraPackages = config.fonts.packages ++ (

This seems extremely jank. Are you sure we need all of those? And why?
