From: "eliandoran" <eliandoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/mympd: init
Date: Wed, 20 Dec 2023 19:38:28 +0000
Message-ID: <275281.rc1433111688@nixpkgs.nixlore.dev>
In-Reply-To: <275281.rc1432688022@nixpkgs.nixlore.dev>
References: <275281@nixpkgs.nixlore.dev> <275281.rc1432688022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275281#discussion_r1433111688
X-GitHub-Login: eliandoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/mympd.nix b/nixos/modules/services/audio/mympd.nix
> @@ -0,0 +1,83 @@
> [...]
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +
> +    services.mympd.config = {
> +      http_port = cfg.port;
> +      ssl = cfg.ssl;
> +    };

@doronbehar , I've chosen to expose `port` because I consider it the single most important option, all the rest are optional. For `ssl`, I've did it in order to disable it by default.

I've added an `openFirewall` option as well.
