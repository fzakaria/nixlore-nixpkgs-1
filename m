From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] karakeep: changing cache dir location away from nix store
Date: Wed, 03 Sep 2025 01:25:36 +0000
Message-ID: <416531.rc2317539593@nixpkgs.nixlore.dev>
In-Reply-To: <416531.patch.ce751b2e3830@nixpkgs.nixlore.dev>
References: <416531@nixpkgs.nixlore.dev> <416531.patch.ce751b2e3830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416531#discussion_r2317539593
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/karakeep.nix b/nixos/modules/services/web-apps/karakeep.nix
> @@ -169,7 +169,11 @@ in
>          "karakeep-workers.service"
>        ];
>        partOf = [ "karakeep.service" ];
> -      environment = karakeepEnv;
> +      environment = {
> +        # uses systemd unit CacheDirectory instead of in nix store
> +        NEXT_CACHE_DIR = "$CACHE_DIRECTORY";

Two issues:
1. You haven't set the `serviceConfig.CacheDirectory` value to anything, so systemd won't actually create a cache directory or set the `$CACHE_DIRECTORY` environment variable.
2. As per `man systemd.exec` on `Environment`:
    > Variable expansion is not performed inside the strings and the "$" character has no special meaning. Specifier expansion is performed, see the "Specifiers" section in systemd.unit(5).

    As such, this ends up setting the environment variable to the *literal string* `$CACHE_DIRECTORY`, and nodejs also isn't trying to resolve that before using it.

You could instead use systemd's specifiers do something like:
```nix
environment.NEXT_CACHE_DIR = "%C/karakeep";
serviceConfig.CacheDirectory = "karakeep";
```
