From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mastodon: update redis host and port configurations
Date: Mon, 27 May 2024 14:03:19 +0000
Message-ID: <289582.rc1616096383@nixpkgs.nixlore.dev>
In-Reply-To: <289582.patch.8730a7e8d88e@nixpkgs.nixlore.dev>
References: <289582@nixpkgs.nixlore.dev> <289582.patch.8730a7e8d88e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289582#discussion_r1616096383
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -34,6 +32,8 @@ let
>  
>      TRUSTED_PROXY_IP = cfg.trustedProxy;
>    }
> +  // lib.optionalAttrs (cfg.redis.host != null && !cfg.redis.enableUnixSocket) { DB_HOST = cfg.database.host; }

```suggestion
  // lib.optionalAttrs (cfg.redis.host != null && !cfg.redis.enableUnixSocket) { REDIS_HOST = cfg.redis.host; }
```
Is this a typo?
