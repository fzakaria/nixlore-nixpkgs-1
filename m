From: "xiaoxiangmoe" <xiaoxiangmoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] affine: 0.18.1 -> 0.19.6
Date: Sat, 01 Feb 2025 09:56:25 +0000
Message-ID: <376156.rc1938242872@nixpkgs.nixlore.dev>
In-Reply-To: <376156.rc1938237242@nixpkgs.nixlore.dev>
References: <376156@nixpkgs.nixlore.dev> <376156.rc1938237242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376156#discussion_r1938242872
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/af/affine/package.nix b/pkgs/by-name/af/affine/package.nix
> @@ -35,212 +36,208 @@ let
> [...]
> +    ''
> +      runHook preConfigurePhase
> +
> +      export CI=1
> +
> +      # cargo config
> +      mkdir -p .cargo
> +      cat $cargoDeps/.cargo/config.toml >> .cargo/config.toml

I think `.cargo/config.toml` should be in `$NIX_BUILD_TOP/source` dir, which is not `$NIX_BUILD_TOP/.home` dir defined in writableTmpDirAsHomeHook.
