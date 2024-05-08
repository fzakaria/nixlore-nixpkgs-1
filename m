From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefly-iii: init at 6.1.13, nixos/firefly-iii: init
Date: Wed, 08 May 2024 07:12:42 +0000
Message-ID: <302136.rc1593503851@nixpkgs.nixlore.dev>
In-Reply-To: <302136.rc1591404448@nixpkgs.nixlore.dev>
References: <302136@nixpkgs.nixlore.dev> <302136.rc1591404448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302136#discussion_r1593503851
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/firefly-iii.nix b/nixos/modules/services/web-apps/firefly-iii.nix
> @@ -0,0 +1,367 @@
> [...]
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +
> +    services.firefly-iii = {
> +      settings = {
> +        APP_URL = cfg.virtualHost;

The only thing this string replacement does is removes the "http(s)://" string from the front and the trailing backslash from the virtual host. It's nothing more than a sanity check. If the virtual host definition doesn't have "http(s)://" in the front then the string remains unmodified.

But I get your point. I think what might be done is that I'll make sure that the `APP_URL` option is explicitly documented and the `virtualHost` option by default is set to the same as the `APP_URL` without the "http(s)://", which I think is saner.
