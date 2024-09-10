From: "grgi" <grgi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pg-semver: init at 0.40.0
Date: Tue, 10 Sep 2024 14:47:34 +0000
Message-ID: <341014.rc1752134733@nixpkgs.nixlore.dev>
In-Reply-To: <341014.rc1752015426@nixpkgs.nixlore.dev>
References: <341014@nixpkgs.nixlore.dev> <341014.rc1752015426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341014#discussion_r1752134733
X-GitHub-Login: grgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pg-semver.nix b/pkgs/servers/sql/postgresql/ext/pg-semver.nix
> @@ -0,0 +1,36 @@
> [...]
> +    owner = "theory";
> +    repo = "pg-semver";
> +    rev = "v${version}";
> +    hash = "sha256-9f+QuGupjTUK3cQk7DFDrL7MOIwDE9SAUyVZ9RfrdDM=";
> +  };
> +
> +  installPhase = ''
> +    install -D -t $out/lib src/semver${postgresql.dlSuffix}

@Bot-wxt1221 Most other PostgreSQL extensions in this directory use this `installPhase` approach for installing rather than patching because the package's `make install` (actually using `pg_config --pgxs` for the `install` functionality) does not work correctly. I'd be happy to adapt a better way.
