From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nix-{gc,optimise}: make `dates` parameter more consistent
Date: Tue, 07 Jan 2025 15:33:00 +0000
Message-ID: <371483.rc1905636249@nixpkgs.nixlore.dev>
In-Reply-To: <371483.patch.45856c743bba@nixpkgs.nixlore.dev>
References: <371483@nixpkgs.nixlore.dev> <371483.patch.45856c743bba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371483#discussion_r1905636249
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nix-optimise.nix b/nixos/modules/services/misc/nix-optimise.nix
> @@ -14,8 +14,9 @@ in
> [...]
>        dates = lib.mkOption {
> -        default = ["03:45"];
> -        type = with lib.types; listOf str;
> +        default = "03:45";
> +        type = with lib.types; either singleLineStr (listOf singleLineStr);
> +        example = "weekly";
>          description = ''
>            Specification (in the format described by

We probably should adapt the description to mention that it can be a list
