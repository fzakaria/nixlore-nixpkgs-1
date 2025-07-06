From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql.withPackages.pg_config: fix paths
Date: Sun, 06 Jul 2025 15:58:49 +0000
Message-ID: <419486.rc2188427094@nixpkgs.nixlore.dev>
In-Reply-To: <419486.patch.9a146d12448f@nixpkgs.nixlore.dev>
References: <419486@nixpkgs.nixlore.dev> <419486.patch.9a146d12448f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419486#discussion_r2188427094
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
> @@ -610,66 +610,78 @@ let
> [...]
> +          let
> +            args = lib.concatMap (ext: ext.wrapperArgs or [ ]) installedExtensions;
> +          in
> +          ''
> +            wrapProgram "$out/bin/postgres" ${lib.concatStringsSep " " args}
> +
> +            mkdir -p "$out/nix-support"
> +            substitute "${lib.getDev postgresql}/nix-support/pg_config.env" "$out/nix-support/pg_config.env" \

It's `postgresql-and-plugins -> postgresql.dev` here.

I guess we'll need the outputs dance one more time here? :melting_face:
