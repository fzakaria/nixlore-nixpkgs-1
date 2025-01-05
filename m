From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitea: don't configure the database if `createDatabase == false`
Date: Sun, 05 Jan 2025 05:11:16 +0000
Message-ID: <268849.rc1903197965@nixpkgs.nixlore.dev>
In-Reply-To: <268849.patch.181453de99b7@nixpkgs.nixlore.dev>
References: <268849@nixpkgs.nixlore.dev> <268849.patch.181453de99b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268849#discussion_r1903197965
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
> @@ -400,12 +413,31 @@ in
> [...]
> +        user = lib.mkDefault "gitea";
> +        socket = lib.mkDefault (if usePostgresql then "/run/postgresql" else if useMysql then "/run/mysqld/mysqld.sock" else null);
> +        path = lib.mkDefault "${cfg.stateDir}/data/gitea.db";
> +      })
> +      {
> +        # Create database passwordFile default when password is configured.
> +        passwordFile =
> +          mkDefault (toString (pkgs.writeTextFile {

I don't think we could use mkDefault here even if it is breaking to make people notice when they have different passwords configured
