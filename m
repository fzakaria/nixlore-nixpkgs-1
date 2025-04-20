From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python312Packages.jax[lib]: 0.5.3 -> 0.6.0
Date: Sun, 20 Apr 2025 01:42:27 +0000
Message-ID: <399406.rc2051614037@nixpkgs.nixlore.dev>
In-Reply-To: <399406.patch.8873b3f1d711@nixpkgs.nixlore.dev>
References: <399406@nixpkgs.nixlore.dev> <399406.patch.8873b3f1d711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399406#discussion_r2051614037
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rlax/default.nix b/pkgs/development/python-modules/rlax/default.nix
> @@ -36,14 +36,35 @@ buildPythonPackage rec {
> [...]
> +      url = "https://github.com/google-deepmind/rlax/commit/461b4cf9b4239d6b1b83aad6e5946f68d8402b93.patch";
> +      hash = "sha256-uPMpm4IcoBWJwnyuIRjQEfo0F9HIW/lrwecxGW/Yw38=";
> +    })
>    ];
> +  # postPatch = ''
> +  #   substituteInPlace rlax/_src/tree_util.py \
> +  #     --replace-fail "jax.tree_flatten(" "jax.tree.flatten("
> +  # '';

looks like this can be removed?
