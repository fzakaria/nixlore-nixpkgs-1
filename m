From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/users-groups: Enforce ASCII usernames and fix repeated doubling of activation script runtime
Date: Fri, 28 Feb 2025 21:34:04 +0000
Message-ID: <385904.rc1976033007@nixpkgs.nixlore.dev>
In-Reply-To: <385904.rc1976027850@nixpkgs.nixlore.dev>
References: <385904@nixpkgs.nixlore.dev> <385904.rc1976027850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385904#discussion_r1976033007
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
> @@ -931,6 +931,18 @@ in {
>        }
>      ] ++ flatten (flip mapAttrsToList cfg.users (name: user:
>        [
> +        (
> +          let
> +            # Things fail in various ways with especially non-ascii usernames.
> +            # This regex mirrors the one from shadow's is_valid_name:

Done!
