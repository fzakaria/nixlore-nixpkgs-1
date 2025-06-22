From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/{libeufin,roundcube,immich}: fix postgresql.package regression
Date: Sun, 22 Jun 2025 09:59:35 +0000
Message-ID: <418514.rc2160285910@nixpkgs.nixlore.dev>
In-Reply-To: <418514.rc2160278925@nixpkgs.nixlore.dev>
References: <418514@nixpkgs.nixlore.dev> <418514.rc2160278925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418514#discussion_r2160285910
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
> @@ -46,6 +46,9 @@ let
>      mkOption
>      mkEnableOption
>      ;
> +
> +  postgresqlPackage =
> +    if cfg.database.enable then config.services.postgresql.package else pkgs.postgresql;

Ah, that's where the failure comes from. So we'll need to change the immich test to stick to pg16.
