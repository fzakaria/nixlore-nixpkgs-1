From: "grgi" <grgi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pg-semver: init at 0.40.0
Date: Tue, 10 Sep 2024 14:21:02 +0000
Message-ID: <341014.rc1752084479@nixpkgs.nixlore.dev>
In-Reply-To: <341014.rc1752015426@nixpkgs.nixlore.dev>
References: <341014@nixpkgs.nixlore.dev> <341014.rc1752015426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341014#discussion_r1752084479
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

To be honest, I just started with `pg_uuidv7` and modified it for this new package. The usual `make install` won't work here because it would try to install it into the `postgresql` build rather than `$out`.
