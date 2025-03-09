From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-pgrx: fix cross compilation
Date: Sun, 09 Mar 2025 11:53:09 +0000
Message-ID: <387806.rc1986302847@nixpkgs.nixlore.dev>
In-Reply-To: <387806.patch.d26afc7e9f4b@nixpkgs.nixlore.dev>
References: <387806@nixpkgs.nixlore.dev> <387806.patch.d26afc7e9f4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387806#discussion_r1986302847
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-pgrx/buildPgrxExtension.nix b/pkgs/development/tools/rust/cargo-pgrx/buildPgrxExtension.nix
> @@ -83,31 +83,40 @@ let
> [...]
> +      export PGRX_HOME="$(mktemp -d)"
> +
> +      export PGDATA="$PGRX_HOME/data-${pgrxPostgresMajor}/"
> +      cargo-pgrx pgrx init "--pg${pgrxPostgresMajor}" ${lib.getDev postgresql}/bin/pg_config${
> +        lib.optionalString (stdenv.hostPlatform != stdenv.buildPlatform) "_native --no-run"
> +      }
> +    ''
> +    + lib.optionalString (stdenv.hostPlatform == stdenv.buildPlatform) ''

This seems like it should be `.canExecute` based.

(other checks in here might as well)
