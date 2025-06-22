From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/immich: assert postgresql is below v17
Date: Sun, 22 Jun 2025 14:31:28 +0000
Message-ID: <418962.rc2160366834@nixpkgs.nixlore.dev>
In-Reply-To: <418962.rc2160363428@nixpkgs.nixlore.dev>
References: <418962@nixpkgs.nixlore.dev> <418962.rc2160363428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418962#discussion_r2160366834
X-GitHub-Login: wolfgangwalther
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

Ah, the intent was to make Eval fail, but that won't work in NixOS modules. The warning *would* make eval fail if it was in `pkgs/`.

So maybe an assert is better?
