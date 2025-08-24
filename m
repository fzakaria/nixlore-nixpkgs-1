From: "ruffsl" <ruffsl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/linkwarden: init module, linkwarden: init at 2.13.0
Date: Sun, 24 Aug 2025 17:34:02 +0000
Message-ID: <347353.rc2296746337@nixpkgs.nixlore.dev>
In-Reply-To: <347353.rc2273490421@nixpkgs.nixlore.dev>
References: <347353@nixpkgs.nixlore.dev> <347353.rc2273490421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347353#discussion_r2296746337
X-GitHub-Login: ruffsl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/linkwarden.nix b/nixos/modules/services/web-apps/linkwarden.nix
> @@ -0,0 +1,295 @@
> [...]
> +    Type = "simple";
> +    Restart = "on-failure";
> +    RestartSec = 3;
> +
> +    EnvironmentFile = cfg.environmentFile;
> +    StateDirectory = "linkwarden";
> +    CacheDirectory = "linkwarden";
> +    User = cfg.user;

@drupol , just curious why shouldn't jellyfin use dynamicUser as well then?

https://github.com/NixOS/nixpkgs/blob/184ff7f559c2d4d57fafc06e5b383b0fa2c98f60/nixos/modules/services/misc/jellyfin.nix#L117-L119

Looking through git blame, heres the closest related discussion I found:

https://github.com/NixOS/nixpkgs/pull/59465/files#r276325450
