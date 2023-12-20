From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/mympd: init
Date: Wed, 20 Dec 2023 13:07:06 +0000
Message-ID: <275281.rc1432692964@nixpkgs.nixlore.dev>
In-Reply-To: <275281.rc1432688022@nixpkgs.nixlore.dev>
References: <275281@nixpkgs.nixlore.dev> <275281.rc1432688022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275281#discussion_r1432692964
X-GitHub-Login: doronbehar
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

BTW it'd be nice to also have a `openFirewall` option, as implemented in:

https://github.com/NixOS/nixpkgs/blob/4fa61810859ac4bbcdf0e8a1014040fac21a83c7/nixos/modules/programs/weylus.nix#L12-L35
