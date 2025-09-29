From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dawarich: init at 0.37.3, nixos/dawarich: init
Date: Mon, 29 Sep 2025 13:56:38 +0000
Message-ID: <423867.rc2388089277@nixpkgs.nixlore.dev>
In-Reply-To: <423867.rc2296799492@nixpkgs.nixlore.dev>
References: <423867@nixpkgs.nixlore.dev> <423867.rc2296799492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423867#discussion_r2388089277
X-GitHub-Login: diogotcorreia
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

Seems like both are needed: https://github.com/Freika/dawarich/blob/7f4403021f75307f275134ecf850e980d605c2a6/config/environments/production.rb#L104-L106
