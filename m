From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/postgresql: change option `enableTCPIP` to actually mean TCP/IP.
Date: Tue, 05 Nov 2024 14:08:42 +0000
Message-ID: <353707.rc1829418805@nixpkgs.nixlore.dev>
In-Reply-To: <353707.patch.2b3a2f48942f@nixpkgs.nixlore.dev>
References: <353707@nixpkgs.nixlore.dev> <353707.patch.2b3a2f48942f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353707#discussion_r1829418805
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -472,12 +485,16 @@ in
> [...]
> +
>      services.postgresql.settings =
>        {
>          hba_file = "${pkgs.writeText "pg_hba.conf" cfg.authentication}";
>          ident_file = "${pkgs.writeText "pg_ident.conf" cfg.identMap}";
>          log_destination = "stderr";
> -        listen_addresses = if cfg.enableTCPIP then "*" else "localhost";
> +        listen_addresses = if (cfg.enableTCPIP != false) then cfg.listenAddresses else "";

```suggestion
        listen_addresses = lib.optionalString (cfg.enableTCPIP != false) cfg.listenAddresses;
```
