From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefly-iii: init at 6.1.13, nixos/firefly-iii: init
Date: Tue, 09 Apr 2024 16:14:11 +0000
Message-ID: <302136.rc1557934445@nixpkgs.nixlore.dev>
In-Reply-To: <302136.rc1557915236@nixpkgs.nixlore.dev>
References: <302136@nixpkgs.nixlore.dev> <302136.rc1557915236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302136#discussion_r1557934445
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/firefly-iii.nix b/nixos/modules/services/web-apps/firefly-iii.nix
> @@ -0,0 +1,356 @@
> [...]
> +    source ${cfg.package}/.env
> +
> +    ${fileenv-func}
> +
> +    ${firefly-php} ${artisan} firefly-iii:create-database
> +    ${firefly-php} ${artisan} migrate --seed --no-interaction --force
> +    ${firefly-php} ${artisan} firefly-iii:decrypt-all
> +    ${firefly-php} ${artisan} cache:clear

Taking instructions from two different sources, my understanding is that it needs to be done twice:

- https://docs.firefly-iii.org/how-to/firefly-iii/upgrade/self-managed/
- https://dev.azure.com/Firefly-III/_git/MainImage?path=%2Fentrypoint-fpm.sh
