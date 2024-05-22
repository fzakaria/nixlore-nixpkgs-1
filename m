From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sequoia-wot: init at 0.11.0
Date: Wed, 22 May 2024 13:07:25 +0000
Message-ID: <313490.rc1609920806@nixpkgs.nixlore.dev>
In-Reply-To: <313490.rc1609851266@nixpkgs.nixlore.dev>
References: <313490@nixpkgs.nixlore.dev> <313490.rc1609851266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313490#discussion_r1609920806
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/sequoia-wot/package.nix b/pkgs/by-name/se/sequoia-wot/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +    ./02-cargo-toml.patch
> +  ];
> +
> +  cargoHash = "sha256-ZPVvRulCXG81eTuL2oettUrrFWEmZk8VzD9YB+P+wVc=";
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +    rustPlatform.bindgenHook

> The output path in sequoia-wot is `OUT_DIR` in [gitlab.com/sequoia-pgp/sequoia-wot/-/blob/v0.11.0/build.rs?ref_type=tags#L99](https://gitlab.com/sequoia-pgp/sequoia-wot/-/blob/v0.11.0/build.rs?ref_type=tags#L99) , not `ASSET_OUT_DIR`. It's a cargo defined variable.

So did you manage to use this env var to find the man pages and shell completion files?
