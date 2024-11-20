From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] postgresqlPackages.timescaledb: 2.14.2 -> 2.17.2; adopt, nixfmt; postgresqlPackages.timescaledb_toolkit: 1.18.0 -> 1.19.0
Date: Wed, 20 Nov 2024 19:59:19 +0000
Message-ID: <348223.rc1850904140@nixpkgs.nixlore.dev>
In-Reply-To: <348223.rc1850893563@nixpkgs.nixlore.dev>
References: <348223@nixpkgs.nixlore.dev> <348223.rc1850893563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348223#discussion_r1850904140
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-pgrx/default.nix b/pkgs/development/tools/rust/cargo-pgrx/default.nix
> @@ -77,4 +77,11 @@ in
>      hash = "sha256-0m9oaqjU42RYyttkTihADDrRMjr2WoK/8sInZALeHws=";
>      cargoHash = "sha256-9XTIcpoCnROP63ZTDgMMMmj0kPggiTazKlKQfCgXKzk=";
>    };
> +
> +  cargo-pgrx_0_12_6 = generic {

I also wonder what the removal policy for those is. `cargo-pgrx_0_10_2` is now unused in nixpkgs, because timescaledb_toolkit was the last user. Should we remove it?

Furthermore.. `cargo-pgrx` is very specific to PostgreSQL and our package set, I wonder whether we should take responsibility for this with the @NixOS/postgres team as well? We could either just add to the OWNERS file directly - or move `cargo-pgrx` into the postgresql directory. Imho, that would be a much more specific location than `tools/rust/...`.

Certainly out of scope here, just thinking about it while I build `nixosTests.postgresql.timescaledb` ;)
