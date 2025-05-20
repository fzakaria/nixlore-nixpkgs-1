From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] tests.cuda.db: init
Date: Tue, 20 May 2025 22:03:31 +0000
Message-ID: <406740.rc2098946276@nixpkgs.nixlore.dev>
In-Reply-To: <406740.patch.2a2c3d2a9752@nixpkgs.nixlore.dev>
References: <406740@nixpkgs.nixlore.dev> <406740.patch.2a2c3d2a9752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406740#discussion_r2098946276
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/modules/generic/manifests/redistrib/release.nix b/pkgs/development/cuda-modules/modules/generic/manifests/redistrib/release.nix
> @@ -1,36 +1,57 @@
> [...]
>        };
> +      cuda_variant = lib.mkOption {
> +        type = types.listOf types.str;
> +        example = [
> +          "11"
> +          "12"
> +        ];
> +      };

If `cuda_variant` is not present in the manifest and we were to serialize the result of this module system evaluation to JSON, wouldn't Nix fail when serializing `cuda_variant` since there's no default?
