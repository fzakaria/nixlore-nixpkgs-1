From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql.pkgs.pgvecto-rs: fix cross build
Date: Mon, 10 Mar 2025 20:19:37 +0000
Message-ID: <387807.rc1987965342@nixpkgs.nixlore.dev>
In-Reply-To: <387807.rc1986302298@nixpkgs.nixlore.dev>
References: <387807@nixpkgs.nixlore.dev> <387807.rc1986302298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387807#discussion_r1987965342
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pgvecto-rs/default.nix b/pkgs/servers/sql/postgresql/ext/pgvecto-rs/default.nix
> @@ -60,27 +61,62 @@ in
> [...]
> +        RUSTC_BOOTSTRAP = 1;
> +
> +        "CC_${stdenv.buildPlatform.config}" =
> +          "${buildPackages.stdenv.cc}/bin/${buildPackages.stdenv.cc.targetPrefix}cc";
> +      }
> +      // lib.optionalAttrs (stdenv.buildPlatform.config != stdenv.hostPlatform.config) {
> +        "CC_${stdenv.hostPlatform.config}" = "${stdenv.cc}/bin/${stdenv.cc.targetPrefix}cc";
> +      };

This is an excellent point and I'm not sure why this works then. I might open an issue upstream asking for clarification on the clang16 thing.

As an initial speculation, these flags are only consumed by the `cc` crate so far as I'm aware, so perhaps they are only used by dependencies (cee-scape and...?) and pgvecto-rs is continuing to use clang16. Regardless, I will probably try to edit this for consistency.
