From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: Allow disabling initial admin user creation on Nextcloud >= 32
Date: Mon, 03 Nov 2025 18:37:53 +0000
Message-ID: <418378.rc2487491367@nixpkgs.nixlore.dev>
In-Reply-To: <418378.rc2487385900@nixpkgs.nixlore.dev>
References: <418378@nixpkgs.nixlore.dev> <418378.rc2487385900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418378#discussion_r2487491367
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -653,7 +653,7 @@ in
>          '';
>        };
>        adminpassFile = lib.mkOption {
> -        type = lib.types.str;
> +        type = lib.types.nullOr lib.types.str;

Yeah, that makes sense. I guess there's no good solution.
Anyway, `default = null` would be nice.
