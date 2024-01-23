From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] cudaPackages: enable cross-compilation (take two)
Date: Tue, 23 Jan 2024 03:48:57 +0000
Message-ID: <279952.rc1462692606@nixpkgs.nixlore.dev>
In-Reply-To: <279952.patch.b43bf06bf052@nixpkgs.nixlore.dev>
References: <279952@nixpkgs.nixlore.dev> <279952.patch.b43bf06bf052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279952#discussion_r1462692606
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/cuda/overrides.nix b/pkgs/development/cuda-modules/cuda/overrides.nix
> @@ -1,279 +1,400 @@
> [...]
> +    cuda_nvcc.overrideAttrs (
> +      prevAttrs: {
> +        # Remove once cuda-find-redist-features has a special case for libcuda
> +        # TODO(@connorbaker): The order of build outputs matters as we traverse them when creating split outputs.
> +        # The `lib` output cannot come after `static` as it moves all the static libraries back to the `lib` output.
> +        outputs =
> +          prevAttrs.outputs
> +          ++ lib.lists.optionals (!(builtins.elem "lib" prevAttrs.outputs)) [ "lib" ];

TODO @ConnorBaker
