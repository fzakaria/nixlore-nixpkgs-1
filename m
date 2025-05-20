From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] davis: pin to php83 because php84 broke imap
Date: Tue, 20 May 2025 16:44:39 +0000
Message-ID: <405607.rc2098442134@nixpkgs.nixlore.dev>
In-Reply-To: <405607.rc2098364893@nixpkgs.nixlore.dev>
References: <405607@nixpkgs.nixlore.dev> <405607.rc2098364893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405607#discussion_r2098442134
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/davis.nix b/nixos/modules/services/web-apps/davis.nix
> @@ -381,6 +381,7 @@ in
>            APP_CACHE_DIR = "${cfg.dataDir}/var/cache";
>            APP_LOG_DIR = "${cfg.dataDir}/var/log";
>          };
> +        phpPackage = lib.mkDefault cfg.package.passthru.php;

~~Humm... I still think this option is unnecessary because PHP package can be overridden at davis package and `services.phpfpm.pools.davis.phpPackage` in case you want PHP versions differently. But:~~

I'm not of a strong opinion on this. I was mostly checking if it made sense.
If you want to go ahead, I would not mind.
