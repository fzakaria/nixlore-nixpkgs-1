From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] linger-users: Fix strict shell checks, fix for mutable users
Date: Mon, 10 Nov 2025 09:51:04 +0000
Message-ID: <363209.rc2509633400@nixpkgs.nixlore.dev>
In-Reply-To: <363209.rc2509599365@nixpkgs.nixlore.dev>
References: <363209@nixpkgs.nixlore.dev> <363209.rc2509599365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363209#discussion_r2509633400
X-GitHub-Login: nikstur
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

Also do we really want to use stateVersion here? Why don't we just set the default to `null`? What use case would that break?
