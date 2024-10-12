From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libtensorflow: 2.13.0 -> 2.14.0
Date: Sat, 12 Oct 2024 12:17:33 +0000
Message-ID: <272838.rc1797692798@nixpkgs.nixlore.dev>
In-Reply-To: <272838.rc1796855475@nixpkgs.nixlore.dev>
References: <272838@nixpkgs.nixlore.dev> <272838.rc1796855475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272838#discussion_r1797692798
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -15329,6 +15329,35 @@ self: super: with self; {
> [...]
> +          disabledTests = oldAttrs.disabledTests or []
> +          # these fail on Darwin:
> +          # https://github.com/jax-ml/ml_dtypes/issues/47#issuecomment-1483821629
> +          ++ lib.optionals stdenv.isDarwin [
> +            "testBetweenCustomTypes_bfloat16" "testPredicateUfunc_bfloat16"
> +          ];
> +        })
> +      );

Sounds reasonable. Would you have a commit available for what you have in mind?
