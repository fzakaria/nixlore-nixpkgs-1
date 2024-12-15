From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libtensorflow: 2.13.0 -> 2.14.0
Date: Sun, 15 Dec 2024 20:39:13 +0000
Message-ID: <272838.rc1885851546@nixpkgs.nixlore.dev>
In-Reply-To: <272838.rc1796855475@nixpkgs.nixlore.dev>
References: <272838@nixpkgs.nixlore.dev> <272838.rc1796855475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272838#discussion_r1885851546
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

@SomeoneSerge Any news regarding this?

Frankly, I'm not fully confident about this anymore. Maybe at least parts of the packages pinned here should be considered to be part of `tensorflow`'s ABI, considering that packages that interact with it on a low level expect compatible versions. This can be seen with `keras`, which would only build when using the same `ml-dtypes` as `tensorflow` (https://github.com/NixOS/nixpkgs/pull/272838/commits/5cafb999dc930ee64ac57ca9456e8125ea5943f6 - I'm currently tackling this by exporting the compatible version through `passthru`), and I think it's also plausible (not tried yet) that `tf2onnx` might not have to be marked as broken (https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/tf2onnx/default.nix#L80) if the maintainer tried to use the same pinning an `tensorflow` itself. An alternative to hiding away such interface-relevant details might be to make it easier to pick up the pinnings for other packages.

That being said, it seems that most pinnings become unnecessary starting from `2.16`.
