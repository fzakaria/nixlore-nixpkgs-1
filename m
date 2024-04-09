From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefly-iii: init at 6.1.13, nixos/firefly-iii: init
Date: Tue, 09 Apr 2024 16:04:20 +0000
Message-ID: <302136.rc1557915912@nixpkgs.nixlore.dev>
In-Reply-To: <302136.patch.7531099464e3@nixpkgs.nixlore.dev>
References: <302136@nixpkgs.nixlore.dev> <302136.patch.7531099464e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302136#discussion_r1557915912
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/firefly-iii.nix b/nixos/modules/services/web-apps/firefly-iii.nix
> @@ -0,0 +1,356 @@
> [...]
> +    ${firefly-php} ${artisan} firefly-iii:correct-database
> +    ${firefly-php} ${artisan} firefly-iii:report-integrity
> +    ${firefly-php} ${artisan} firefly-iii:laravel-passport-keys
> +    ${firefly-php} ${artisan} cache:clear
> +
> +    mv /tmp/firefly-iii-env.conf /run/phpfpm/firefly-iii-env.conf
> +
> +    exit 0

Since we don't set -e this is really dangerous as it masks failures but even when using set -e, we don't really need this
