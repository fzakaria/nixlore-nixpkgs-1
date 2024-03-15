From: "Sleepful" <Sleepful@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kimai: init at 2.10.0
Date: Fri, 15 Mar 2024 03:01:06 +0000
Message-ID: <296049.rc1525701725@nixpkgs.nixlore.dev>
In-Reply-To: <296049.patch.193b7cde0be4@nixpkgs.nixlore.dev>
References: <296049@nixpkgs.nixlore.dev> <296049.patch.193b7cde0be4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296049#discussion_r1525701725
X-GitHub-Login: Sleepful
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kimai/package.nix b/pkgs/by-name/ki/kimai/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +    mkdir -p ./var/data
> +    mv ./var/cache ./var/cache.sample
> +    mv ./var/log ./var/log.sample
> +    mv ./var/data ./var/data.sample
> +    ln -s /var/lib/kimai/var/cache ./var/cache
> +    ln -s /var/lib/kimai/var/log ./var/log
> +    ln -s /var/lib/kimai/var/data ./var/data
> +    ln -s /var/lib/kimai/var/plugins ./var/plugins

yeah this isn't great, but given that PHP's runtime thingy [symfony](https://symfony.com/) insists on adding run-time data to the installation directory.... this was the only way around it.
