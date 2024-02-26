From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresqlPackages.pgvecto-rs: init at 0.2.1
Date: Mon, 26 Feb 2024 12:36:12 +0000
Message-ID: <281192.rc1502547560@nixpkgs.nixlore.dev>
In-Reply-To: <281192.rc1502420289@nixpkgs.nixlore.dev>
References: <281192@nixpkgs.nixlore.dev> <281192.rc1502420289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281192#discussion_r1502547560
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pgvecto-rs/default.nix b/pkgs/servers/sql/postgresql/ext/pgvecto-rs/default.nix
> @@ -9,13 +9,17 @@
> [...]
>  let
>    # Upstream only works with clang 16, so we're pinning it here to
>    # avoid future incompatibility.
>    # See https://docs.pgvecto.rs/developers/development.html#environment, step 4
>    clang = clang_16;
> +  rustPlatform' = rustPlatform // {
> +    bindgenHook = rustPlatform.bindgenHook.override { inherit clang; };
> +  };

Ah, `makeRustPlatform` doesn't take a `clang` arg but does accept arbitrary args, so it doesn't throw an error to do this.

I don't see another option short of refactoring `makeRustPlatform` then.

I really don't know how this all works together; doesn't rust internally depend on clang aswell? Shouldnt'y you need to override that aswell?

I'd like input of the rust people on this. It appears they were pinged already.
