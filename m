From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresqlPackages.pgvecto-rs: init at 0.2.1
Date: Thu, 07 Mar 2024 05:46:48 +0000
Message-ID: <281192.rc1515576585@nixpkgs.nixlore.dev>
In-Reply-To: <281192.patch.6b97ba66a467@nixpkgs.nixlore.dev>
References: <281192@nixpkgs.nixlore.dev> <281192.patch.6b97ba66a467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281192#discussion_r1515576585
X-GitHub-Login: marsam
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

just curious, could something like this work?
```nix
nativeBuildInputs = [ 
  pkg-config
  (rustPlatform.bindgenHook.overrideAttrs { libclang = clang_16.cc.lib; })
];
```
