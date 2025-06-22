From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/{libeufin,roundcube,immich}: fix postgresql.package regression
Date: Sun, 22 Jun 2025 12:25:36 +0000
Message-ID: <418514.rc2160323166@nixpkgs.nixlore.dev>
In-Reply-To: <418514.rc2160295566@nixpkgs.nixlore.dev>
References: <418514@nixpkgs.nixlore.dev> <418514.rc2160295566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418514#discussion_r2160323166
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/roundcube.nix b/nixos/modules/services/mail/roundcube.nix
> @@ -281,7 +281,9 @@ in
>          after = [ "network-online.target" ];
>          wantedBy = [ "multi-user.target" ];
>  
> -        path = [ config.services.postgresql.package ];
> +        path = [
> +          (if cfg.database.host == "localhost" then config.services.postgresql.package else pkgs.postgresql)
> +        ];

`localDB` is defined as... `cfg.database.host == "localhost"` at the top of the file :see_no_evil:
