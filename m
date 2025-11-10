From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] linger-users: Fix strict shell checks, fix for mutable users
Date: Mon, 10 Nov 2025 18:43:18 +0000
Message-ID: <363209.rc2511598293@nixpkgs.nixlore.dev>
In-Reply-To: <363209.rc2509599365@nixpkgs.nixlore.dev>
References: <363209@nixpkgs.nixlore.dev> <363209.rc2509599365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363209#discussion_r2511598293
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
> @@ -455,16 +461,22 @@ let
>          };
>  
>          linger = mkOption {
> -          type = types.bool;
> -          default = false;
> +          type = types.nullOr types.bool;
> +          example = true;
> +          default = if versionOlder stateVersion "26.11" then false else null;

...oops. I initially wrote it as targeting 26.05, then _attempted_ to change it to 25.11, but clearly got the search/replace wrong ><

I was just typing up a note on my logic for making the default conditional on `stateVersion`, but in doing so I managed to convince myself that this was the wrong decision anyway, and the default should become `null` unconditionally.
