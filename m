From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] weblate: init at 5.6.2, add module
Date: Mon, 29 Jul 2024 22:03:37 +0000
Message-ID: <325541.rc1696015629@nixpkgs.nixlore.dev>
In-Reply-To: <325541.rc1695191215@nixpkgs.nixlore.dev>
References: <325541@nixpkgs.nixlore.dev> <325541.rc1695191215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325541#discussion_r1696015629
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/weblate.nix b/nixos/modules/services/web-apps/weblate.nix
> @@ -0,0 +1,421 @@
> [...]
> +        SECRET_KEY = f.read().rstrip("\n")
> +
> +      CACHES = {
> +        "default": {
> +          "BACKEND": "django_redis.cache.RedisCache",
> +          "LOCATION": "unix://${config.services.redis.servers.weblate.unixSocket}",
> +          "OPTIONS": {
> +              "CLIENT_CLASS": "django_redis.client.DefaultClient",

Yeah turns out _HiredisParser is the default anyways, iirc. That's why I removed it.
