From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] linger-users: Fix strict shell checks, fix for mutable users
Date: Mon, 10 Nov 2025 10:11:07 +0000
Message-ID: <363209.rc2509720155@nixpkgs.nixlore.dev>
In-Reply-To: <363209.rc2509599365@nixpkgs.nixlore.dev>
References: <363209@nixpkgs.nixlore.dev> <363209.rc2509599365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363209#discussion_r2509720155
X-GitHub-Login: GrimmTheShrimp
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

Considering null is now as close to what false was before, you are probably right here.
