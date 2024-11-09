From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] immich: 1.119.1 -> 1.120.1
Date: Sat, 09 Nov 2024 22:37:17 +0000
Message-ID: <354083.rc1835539079@nixpkgs.nixlore.dev>
In-Reply-To: <354083.patch.ee1cffa25c45@nixpkgs.nixlore.dev>
References: <354083@nixpkgs.nixlore.dev> <354083.patch.ee1cffa25c45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354083#discussion_r1835539079
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
> @@ -317,6 +317,11 @@ in
>        after = [ "network.target" ];
>        wantedBy = [ "multi-user.target" ];
>        inherit (cfg) environment;
> +      path = [
> +        # gzip and pg_dumpall are used by the backup service
> +        pkgs.gzip
> +        config.services.postgresql.package
> +      ];

Any reason why we don't add this to the already existing wrapper for immich? That would allow running it in contexts other than the service configured by the NixOS module.
