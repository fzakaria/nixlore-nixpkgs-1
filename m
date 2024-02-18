From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresqlPackages.pgvecto-rs: init at 0.2.1
Date: Sun, 18 Feb 2024 13:47:21 +0000
Message-ID: <281192.rc1493770550@nixpkgs.nixlore.dev>
In-Reply-To: <281192.patch.6b97ba66a467@nixpkgs.nixlore.dev>
References: <281192@nixpkgs.nixlore.dev> <281192.patch.6b97ba66a467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281192#discussion_r1493770550
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pgvecto-rs/default.nix b/pkgs/servers/sql/postgresql/ext/pgvecto-rs/default.nix
> @@ -0,0 +1,96 @@
> [...]
> +}:
> +
> +let
> +  # Upstream only works with clang 16, so we're pinning it here to
> +  # avoid future incompatibility.
> +  # See https://docs.pgvecto.rs/developers/development.html#environment, step 4
> +  rustPlatform' = rustPlatform // {
> +    inherit (callPackage ../../../../../build-support/rust/hooks {

Relative paths are not part of a package's interface. We'll have to find a different solution.
