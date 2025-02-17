From: "ipsavitsky" <ipsavitsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tandoor_recipes: use static user and group instead of DynamicUser
Date: Mon, 17 Feb 2025 23:11:27 +0000
Message-ID: <382858.rc1958845054@nixpkgs.nixlore.dev>
In-Reply-To: <382858.rc1958650761@nixpkgs.nixlore.dev>
References: <382858@nixpkgs.nixlore.dev> <382858.rc1958650761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382858#discussion_r1958845054
X-GitHub-Login: ipsavitsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/tandoor-recipes.nix b/nixos/modules/services/misc/tandoor-recipes.nix
> @@ -88,8 +111,8 @@ in
>          '';
>          Restart = "on-failure";
>  
> -        User = "tandoor_recipes";
> -        Group = "tandoor_recipes";
> +        User = cfg.user;
> +        Group = cfg.group;
>          DynamicUser = true;

Fixed, I am not sure if I missed any other bits related to dynamic user
