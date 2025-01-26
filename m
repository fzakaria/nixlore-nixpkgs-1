From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.jax: fix build on Darwin
Date: Sun, 26 Jan 2025 17:40:28 +0000
Message-ID: <376874.rc1929829028@nixpkgs.nixlore.dev>
In-Reply-To: <376874.patch.8114a813dc6e@nixpkgs.nixlore.dev>
References: <376874@nixpkgs.nixlore.dev> <376874.patch.8114a813dc6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376874#discussion_r1929829028
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jax/default.nix b/pkgs/development/python-modules/jax/default.nix
> @@ -95,8 +95,10 @@ buildPythonPackage rec {
>      ]
>      ++ lib.optionals stdenv.hostPlatform.isDarwin [
>        # SystemError: nanobind::detail::nb_func_error_except(): exception could not be translated!
> +      # reported at: https://github.com/jax-ml/jax/issues/26106
>        "--deselect tests/shape_poly_test.py::ShapePolyTest"
>        "--deselect tests/tree_util_test.py::TreeTest"
> +      "--deselect tests/pjit_test.py::PJitErrorTest::testAxisResourcesMismatch"

nit: let's keep these alphabetized
