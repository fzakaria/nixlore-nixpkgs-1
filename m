From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresqlPackages.pgvecto-rs: init at 0.2.1
Date: Thu, 07 Mar 2024 10:18:42 +0000
Message-ID: <281192.rc1515907571@nixpkgs.nixlore.dev>
In-Reply-To: <281192.rc1515576585@nixpkgs.nixlore.dev>
References: <281192@nixpkgs.nixlore.dev> <281192.rc1515576585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281192#discussion_r1515907571
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pgvecto-rs/default.nix b/pkgs/servers/sql/postgresql/ext/pgvecto-rs/default.nix
> @@ -0,0 +1,113 @@
> [...]
> +
> +let
> +  # Upstream only works with clang 16, so we're pinning it here to
> +  # avoid future incompatibility.
> +  # See https://docs.pgvecto.rs/developers/development.html#environment, step 4
> +  clang = clang_16;
> +  rustPlatform' = rustPlatform // {
> +    bindgenHook = rustPlatform.bindgenHook.override { inherit clang; };

Just tried this out with `clang_17` and it still built, so it means it doesn't work :(
