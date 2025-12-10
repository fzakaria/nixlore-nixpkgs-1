From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bun: init configHook & fetchDeps
Date: Wed, 10 Dec 2025 19:04:59 +0000
Message-ID: <376299.rc2607884065@nixpkgs.nixlore.dev>
In-Reply-To: <376299.r3564078900@nixpkgs.nixlore.dev>
References: <376299@nixpkgs.nixlore.dev> <376299.r3564078900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376299#discussion_r2607884065
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cu/cup-docker/package.nix b/pkgs/by-name/cu/cup-docker/package.nix
> @@ -20,36 +20,37 @@ let
> [...]
> +    bunDeps = bun.fetchDeps {
> +      inherit (finalAttrs)
> +        pname
> +        version
> +        src
> +        sourceRoot
> +        ;
> +      hash = "sha256-CzQXdx2nLHHd9Fjiu4P5V5uFuhBkpzGyTBqhlLehtIw=";

I am very happy to finally see a bun dependency getter. Though the current implementation doesn't seem to be reproducable right now.
```
error: hash mismatch in fixed-output derivation '/nix/store/v4j1rv2bav5a3dmcznfchsk45kd9x8fs-cup-docker-web-3.4.3-bun-deps.tar.gz.drv':
         specified: sha256-CzQXdx2nLHHd9Fjiu4P5V5uFuhBkpzGyTBqhlLehtIw=
            got:    sha256-Xz6afc4qBhLJPYrL5z90E6q40orOxWUYF8F05Akngcc=
```
