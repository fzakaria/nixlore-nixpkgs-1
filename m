From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dawarich: init at 0.37.3, nixos/dawarich: init
Date: Sun, 24 Aug 2025 20:39:40 +0000
Message-ID: <423867.rc2296799492@nixpkgs.nixlore.dev>
In-Reply-To: <423867.patch.b0cb5d3e8f52@nixpkgs.nixlore.dev>
References: <423867@nixpkgs.nixlore.dev> <423867.patch.b0cb5d3e8f52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423867#discussion_r2296799492
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/dawarich.nix b/nixos/modules/services/web-apps/dawarich.nix
> @@ -0,0 +1,744 @@
> [...]
> +    RAILS_ENV = "production";
> +    NODE_ENV = "production";
> +
> +    SELF_HOSTED = "true";
> +    STORE_GEODATA = "true";
> +    APPLICATION_PROTOCOL = "http";
> +    TIME_ZONE = config.time.timeZone; # otherwise upstream forces it to Europe/London
> +    DOMAIN = cfg.localDomain;

Shouldn't this set `APPLICATION_HOSTS` instead of `DOMAIN`? Considering the docs: 
https://dawarich.app/docs/environment-variables-and-settings/

(Trying this PR without setting  `APPLICATION_HOSTS` didn't work for me.)
