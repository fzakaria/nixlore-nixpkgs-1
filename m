From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mealie: init at 1.2.0
Date: Wed, 03 Jan 2024 13:14:00 +0000
Message-ID: <278454.rc1440439601@nixpkgs.nixlore.dev>
In-Reply-To: <278454.patch.4ebf2b54b095@nixpkgs.nixlore.dev>
References: <278454@nixpkgs.nixlore.dev> <278454.patch.4ebf2b54b095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278454#discussion_r1440439601
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mealie.nix b/nixos/modules/services/web-apps/mealie.nix
> @@ -0,0 +1,108 @@
> [...]
> +        # Data directory defined by systemd service
> +        MEALIE_LOG_FILE = "/var/log/mealie/mealie.log";
> +        ALEMBIC_CONFIG_FPATH="/var/lib/mealie/alembic.ini";
> +
> +        # Default configs
> +        DEFAULT_GROUP="Home";
> +        DEFAULT_EMAIL="changeme@example.com";
> +        DEFAULT_PASSWORD="MyPassword";

Is that the default user's configuration?

If so, I would add an option e.g: `defaultUserConfigFile` to override this, rather than just use bad defaults.
