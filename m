From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresqlPackages.pgvecto-rs: init at 0.2.1
Date: Thu, 07 Mar 2024 21:48:47 +0000
Message-ID: <281192.rc1516877947@nixpkgs.nixlore.dev>
In-Reply-To: <281192.patch.6b97ba66a467@nixpkgs.nixlore.dev>
References: <281192@nixpkgs.nixlore.dev> <281192.patch.6b97ba66a467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281192#discussion_r1516877947
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pgvecto-rs/default.nix b/pkgs/servers/sql/postgresql/ext/pgvecto-rs/default.nix
> @@ -0,0 +1,119 @@
> [...]
> +    bindgenHook = rustPlatform.bindgenHook.override { inherit clang; };
> +  };
> +
> +  # Upstream only works with a fixed version of cargo-pgrx for each release,
> +  # so we're pinning it here to avoid future incompatibility.
> +  # See https://docs.pgvecto.rs/developers/development.html#environment, step 6
> +  cargo-pgrx_0_11_2 = cargo-pgrx.overrideAttrs (old: rec {
> +    name = "cargo-pgrx-${version}";

```suggestion
    pname = "cargo-pgrx";
```
