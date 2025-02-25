From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud31: init at 31.0.0
Date: Tue, 25 Feb 2025 21:21:03 +0000
Message-ID: <385060.rc1970557280@nixpkgs.nixlore.dev>
In-Reply-To: <385060.patch.be4fd8fdf2c6@nixpkgs.nixlore.dev>
References: <385060@nixpkgs.nixlore.dev> <385060.patch.be4fd8fdf2c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385060#discussion_r1970557280
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -880,12 +881,14 @@ in {
> [...]
> +          else nextcloud31
>          );
>  
>        services.nextcloud.phpPackage =
>          if versionOlder cfg.package.version "29" then pkgs.php82
> -        else pkgs.php83;
> +        else if versionOlder cfg.package.version "30" then pkgs83
> +        else pkgs.php84;

Upstream still recommends 8.3 though.
