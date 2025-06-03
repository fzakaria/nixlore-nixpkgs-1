From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] tests.cuda.db: init
Date: Tue, 03 Jun 2025 19:53:32 +0000
Message-ID: <406740.rc2124797035@nixpkgs.nixlore.dev>
In-Reply-To: <406740.patch.2a2c3d2a9752@nixpkgs.nixlore.dev>
References: <406740@nixpkgs.nixlore.dev> <406740.patch.2a2c3d2a9752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406740#discussion_r2124797035
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/_cuda/db/json.nix b/pkgs/development/cuda-modules/_cuda/db/json.nix
> @@ -0,0 +1,294 @@
> [...]
> +        ++ [ null ]
> +      )
> +    else
> +      raw.release_product;
> +  releaseLabel = maybeOr (raw.release_label or null) (
> +    builtins.head (
> +      lib.take 1 (
> +        lib.match "^.*_([0-9]{1,2}(\\.[0-9]{1,3}){1,3})\\.json$" (builtins.baseNameOf path) # Forgive me Lord

Are you sure there can't be more components?

For example, don't some of the libraries NVIDIA releases use CalVer instead of SemVer (so they'd have `YYYY-MM-DD`)?
