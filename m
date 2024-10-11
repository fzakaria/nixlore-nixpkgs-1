From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.plotly: cleanup, enable checks on darwin
Date: Fri, 11 Oct 2024 20:52:18 +0000
Message-ID: <347763.rc1797413931@nixpkgs.nixlore.dev>
In-Reply-To: <347763.rc1795749578@nixpkgs.nixlore.dev>
References: <347763@nixpkgs.nixlore.dev> <347763.rc1795749578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347763#discussion_r1797413931
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/plotly/default.nix b/pkgs/development/python-modules/plotly/default.nix
> @@ -75,54 +74,22 @@ buildPythonPackage rec {
> [...]
> -    "test_lazy_imports"
>      # requires vaex and polars, vaex is not packaged
>      "test_build_df_from_vaex_and_polars"
>      "test_build_df_with_hover_data_from_vaex_and_polars"
> +    # lazy loading error, could it be the sandbox PYTHONPATH?
> +    # AssertionError: assert "plotly" not in sys.modules
> +    "test_dependencies_not_imported"
> +    "test_lazy_imports"

How strange. Worked for me, even on cross. But again, you have more history with this so as you will.
