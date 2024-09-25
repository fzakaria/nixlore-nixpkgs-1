From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages: replace custom installPhase with buildPostgresqlExtension helper
Date: Wed, 25 Sep 2024 20:53:20 +0000
Message-ID: <344039.rc1775979913@nixpkgs.nixlore.dev>
In-Reply-To: <344039.r2329516790@nixpkgs.nixlore.dev>
References: <344039@nixpkgs.nixlore.dev> <344039.r2329516790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344039#discussion_r1775979913
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/buildPostgresExtension.nix b/pkgs/servers/sql/postgresql/buildPostgresExtension.nix
> @@ -0,0 +1,66 @@
> [...]
> +    "DESTDIR=${placeholder "out"}"
> +  ] ++ prevAttrs.installFlags or [ ];
> +
> +  postInstall =
> +    ''
> +      # DESTDIR + pg_config install the files into
> +      # /nix/store/<extension>/nix/store/<postgresql>/...
> +      # We'll now remove the /nix/store/<postgresql> part:

Actually (and sorry I didn't think of that earlier), do we know what causes the `nix/store/<postgresql>` parts of the paths and can we patch the thing that causes it to simply _not_ include that in those paths in the first place, so that later we don't have to do any moving around?
