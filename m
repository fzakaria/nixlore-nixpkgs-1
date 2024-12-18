From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.mim_solvers: fix build
Date: Wed, 18 Dec 2024 09:41:00 +0000
Message-ID: <365910.rc1889926943@nixpkgs.nixlore.dev>
In-Reply-To: <365910.patch.f7f9295a3449@nixpkgs.nixlore.dev>
References: <365910@nixpkgs.nixlore.dev> <365910.patch.f7f9295a3449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365910#discussion_r1889926943
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mim-solvers/package.nix b/pkgs/by-name/mi/mim-solvers/package.nix
> @@ -18,16 +18,21 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    lib.optionalString (!pythonSupport) ''
> +      substituteInPlace CMakeLists.txt --replace-fail \
> +        "add_project_dependency(eigenpy 2.7.10 REQUIRED)" \
> +        ""
> +    ''
> +    + lib.optionalString (pythonSupport) ''
> +      substituteInPlace tests/python/test_clqr_osqp.py \
> +        --replace-fail "assert ddp1.qp_iters == ddp2.qp_iters" "assert (ddp1.qp_iters, ddp2.qp_iters) == i_return_tuple_of_two_floats()"

NameError: name 'i_return_tuple_of_two_floats' is not defined
