From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.postgresql-libpq-configure: unbreak
Date: Tue, 22 Oct 2024 12:23:08 +0000
Message-ID: <350404.rc1810624372@nixpkgs.nixlore.dev>
In-Reply-To: <350404.patch.bad5f8db7121@nixpkgs.nixlore.dev>
References: <350404@nixpkgs.nixlore.dev> <350404.patch.bad5f8db7121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350404#discussion_r1810624372
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1336,6 +1336,11 @@ self: super: {
>      pkgs.postgresqlTestHook
>    ] super.postgresql-simple;
>  
> +  # Requires pg_config program from postgresql.
> +  postgresql-libpq-configure = addBuildTool pkgs.postgresql super.postgresql-libpq-configure;

Don't we also need psotgresql in library depends additionally?
