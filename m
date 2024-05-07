From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefly-iii: init at 6.1.13, nixos/firefly-iii: init
Date: Tue, 07 May 2024 20:51:11 +0000
Message-ID: <302136.rc1593080372@nixpkgs.nixlore.dev>
In-Reply-To: <302136.rc1591404448@nixpkgs.nixlore.dev>
References: <302136@nixpkgs.nixlore.dev> <302136.rc1591404448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302136#discussion_r1593080372
X-GitHub-Login: PatrickDaG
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

In that case, the `virtualHost` is no longer actually a virtual host compatible option. I would leave it as is, as I feel like with weird string replacements we remove options from end users rather than enabling them to configure it appropriately.
