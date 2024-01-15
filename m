From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresqlPackages.pgvecto-rs: init at 0.2.1
Date: Mon, 15 Jan 2024 18:03:11 +0000
Message-ID: <281192.rc1452647019@nixpkgs.nixlore.dev>
In-Reply-To: <281192.patch.6b97ba66a467@nixpkgs.nixlore.dev>
References: <281192@nixpkgs.nixlore.dev> <281192.patch.6b97ba66a467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281192#discussion_r1452647019
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pgvecto-rs/default.nix b/pkgs/servers/sql/postgresql/ext/pgvecto-rs/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +, cargo-pgrx
> +, fetchCrate
> +, openssl
> +, clang
> +}:
> +
> +let
> +  cargo-pgrx_0_11_2 = cargo-pgrx.overrideAttrs (old: rec {

I've pinned the version of `cargo-pgrx`, even though this is the one present in nixpkgs at the moment. It appears that upstream is really sensitive to this version (see [build instructions](https://docs.pgvecto.rs/developers/development.html); step 6 of environment setup). Should I remove it?
