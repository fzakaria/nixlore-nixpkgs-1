From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libtensorflow: 2.13.0 -> 2.14.0
Date: Fri, 11 Oct 2024 11:59:21 +0000
Message-ID: <272838.rc1796855475@nixpkgs.nixlore.dev>
In-Reply-To: <272838.patch.bcc38a45d3ea@nixpkgs.nixlore.dev>
References: <272838@nixpkgs.nixlore.dev> <272838.patch.bcc38a45d3ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272838#discussion_r1796855475
X-GitHub-Login: SomeoneSerge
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

@zeuner would it do you a terrible pain rebasing the subsequent PRs if I moved this whole let-in into formal parameters in `pkgs/development/python-modules/tensorflow/default.nix`? I'd like to just `callPackage` the modified path in an overlay for faster rebuilds, but also in general I don't think we should be offloading this kind of complexity from the package "recipe" onto caller
