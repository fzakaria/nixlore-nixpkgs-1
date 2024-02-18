From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresqlPackages.pgvecto-rs: init at 0.2.1
Date: Sun, 18 Feb 2024 09:38:52 +0000
Message-ID: <281192.rc1493710933@nixpkgs.nixlore.dev>
In-Reply-To: <281192.rc1493681328@nixpkgs.nixlore.dev>
References: <281192@nixpkgs.nixlore.dev> <281192.rc1493681328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281192#discussion_r1493710933
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pgvecto-rs/default.nix b/pkgs/servers/sql/postgresql/ext/pgvecto-rs/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "tensorchord";
> +    repo = "pgvecto.rs";
> +    rev = "v${version}";
> +    hash = "sha256-30AzS9R01+Ntq/HKabn+3tRHiEe68pxoVK3sbr+wFWg=";
> +  };
> +
> +  # package has git dependencies on Cargo.lock, so cargoHash does not work

This means they have at least one dependency that is fetched from a git repo instead of from crates.io.
https://github.com/tensorchord/pgvecto.rs/blob/be5a816810f63cadada90a666cfc70db37c78a33/Cargo.toml#L35

I can try to clarify more in the comment and put there the link above as well. I took a look at the master branch now and that dependency is gone, so it seems this might stop being a problem in the future.
