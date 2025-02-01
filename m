From: "xiaoxiangmoe" <xiaoxiangmoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] affine: 0.18.1 -> 0.19.6
Date: Sat, 01 Feb 2025 10:25:45 +0000
Message-ID: <376156.rc1938246925@nixpkgs.nixlore.dev>
In-Reply-To: <376156.rc1938237242@nixpkgs.nixlore.dev>
References: <376156@nixpkgs.nixlore.dev> <376156.rc1938237242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376156#discussion_r1938246925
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

``` 
error: failed to get `chrono` as a dependency of package `affine_server_native v1.0.0 (/private/tmp/nix-build-affine-0.19.6.drv-0/source/packages/backend/native)`

Caused by:
  failed to load source for dependency `chrono`
```

So I can't change this to ~/.cargo/config.toml
