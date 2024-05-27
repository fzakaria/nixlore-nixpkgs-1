From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mastodon: update redis host and port configurations
Date: Mon, 27 May 2024 14:48:54 +0000
Message-ID: <289582.rc1616150213@nixpkgs.nixlore.dev>
In-Reply-To: <289582.rc1616096383@nixpkgs.nixlore.dev>
References: <289582@nixpkgs.nixlore.dev> <289582.rc1616096383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289582#discussion_r1616150213
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -34,6 +32,8 @@ let
>  
>      TRUSTED_PROXY_IP = cfg.trustedProxy;
>    }
> +  // lib.optionalAttrs (cfg.redis.host != null && !cfg.redis.enableUnixSocket) { DB_HOST = cfg.database.host; }

Oops, fixed. Thanks!
