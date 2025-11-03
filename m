From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: Allow disabling initial admin user creation on Nextcloud >= 32
Date: Mon, 03 Nov 2025 17:56:37 +0000
Message-ID: <418378.rc2487385900@nixpkgs.nixlore.dev>
In-Reply-To: <418378.patch.e739c5d78db4@nixpkgs.nixlore.dev>
References: <418378@nixpkgs.nixlore.dev> <418378.patch.e739c5d78db4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418378#discussion_r2487385900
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

```suggestion
        type = lib.types.nullOr lib.types.path;
        default = null;
```
so that disabling the admin user only requires
```nix
services.nextcloud.config.adminuser = null;
```
