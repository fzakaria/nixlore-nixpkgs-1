From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql.pkgs.pgvecto-rs: fix cross build
Date: Sun, 09 Mar 2025 11:49:56 +0000
Message-ID: <387807.rc1986302298@nixpkgs.nixlore.dev>
In-Reply-To: <387807.patch.7d4f89aae0a8@nixpkgs.nixlore.dev>
References: <387807@nixpkgs.nixlore.dev> <387807.patch.7d4f89aae0a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387807#discussion_r1986302298
X-GitHub-Login: wolfgangwalther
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

I'm a bit confused. Further up, we explicitly override `clang` with v16 - but those references to `stdenv.cc` will not necessarily point at that, right?

Aren't we potentially mixing up different CCs here?
