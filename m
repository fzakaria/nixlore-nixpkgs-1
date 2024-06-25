From: "feathecutie" <feathecutie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] misskey: init at 2024.5.0 & nixos/misskey: init module
Date: Tue, 25 Jun 2024 08:57:14 +0000
Message-ID: <319348.rc1652302667@nixpkgs.nixlore.dev>
In-Reply-To: <319348.patch.07e2bde82c0b@nixpkgs.nixlore.dev>
References: <319348@nixpkgs.nixlore.dev> <319348.patch.07e2bde82c0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319348#discussion_r1652302667
X-GitHub-Login: feathecutie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/misskey.nix b/nixos/modules/services/web-apps/misskey.nix
> @@ -0,0 +1,361 @@
> [...]
> +      });
> +      redis = (lib.optionalAttrs cfg.redis.createLocally {
> +        host = "localhost";
> +      }) // (lib.optionalAttrs (cfg.redis.passwordFile != null) {
> +        pass = "@REDIS_PASSWORD@";
> +      });
> +      meilisearch =
> +        if (cfg.meilisearch.createLocally || (cfg.meilisearch.keyFile != null)) then

This `if` expression breaks the ability to configure meilisearch via `settings.meilisearch`, resulting in
```
The option `services.misskey.settings.meilisearch` is defined both null and not null
```

The reason why I can't simply use `lib.optionalAttrs` here is that `settings.meilisearch = null` and `settings.meilisearch = { }` are parsed differently by Misskey. `settings.meilisearch` being `null` means Misskey won't try to use meilisearch, while `settings.meilisearch` being `{ }` results in an error.

I'll need to look into how to do this differently.
