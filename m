From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/immich: assert postgresql is below v17
Date: Sun, 22 Jun 2025 15:21:45 +0000
Message-ID: <418962.rc2160379648@nixpkgs.nixlore.dev>
In-Reply-To: <418962.patch.cb30307559c6@nixpkgs.nixlore.dev>
References: <418962@nixpkgs.nixlore.dev> <418962.patch.cb30307559c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418962#discussion_r2160379648
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
> @@ -232,6 +232,10 @@ in
>  
>      services.postgresql = mkIf cfg.database.enable {
>        enable = true;
> +      package =
> +        lib.warnIf (lib.versionOlder "1.135.3" pkgs.immich.version)
> +          "nixos/immich: the services.postgresql.packge override may not be needed anymore."
> +          pkgs.postgresql_16;

I think this *could* break existing setups that don't already pin Postgres to some version.

Instead, I would propose an assertion that checks if `config.services.postgresql.package` is compatible.
