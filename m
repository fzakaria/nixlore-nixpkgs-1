From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/linkwarden: init module, linkwarden: init at 2.13.0
Date: Thu, 14 Nov 2024 12:28:27 +0000
Message-ID: <347353.rc1842137501@nixpkgs.nixlore.dev>
In-Reply-To: <347353.patch.0bf693cb0fb9@nixpkgs.nixlore.dev>
References: <347353@nixpkgs.nixlore.dev> <347353.patch.0bf693cb0fb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347353#discussion_r1842137501
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/linkwarden.nix b/nixos/modules/services/web-apps/linkwarden.nix
> @@ -0,0 +1,221 @@
> [...]
> +      DATABASE_USER = cfg.database.user;
> +    };
> +
> +    systemd.services.linkwarden = {
> +      description = "Linkwarden (Self-hosted collaborative bookmark manager to collect, organize, and preserve webpages, articles, and more...)";
> +      requires = [
> +        "network-online.target"
> +      ] ++ lib.optionals cfg.database.enable [ "postgresql.service" ];

Shouldn't these dependencies also be set as an `after` ordering?

Otherwise the `linkwarden` service will be started immediately without waiting for the units to be ready (`requires` only starts units, but has no ordering effect. `after` waits for units to be ready).
