From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.plotly: cleanup, enable checks on darwin
Date: Thu, 10 Oct 2024 16:17:44 +0000
Message-ID: <347763.rc1795749578@nixpkgs.nixlore.dev>
In-Reply-To: <347763.patch.20664a4fb51c@nixpkgs.nixlore.dev>
References: <347763@nixpkgs.nixlore.dev> <347763.patch.20664a4fb51c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347763#discussion_r1795749578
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

These fail because the correct libraries aren't available at check time. Put only the `pytestCheckHook` in `nativeCheckInputs` and the rest (save for optional dependencies) into `checkInputs`. That will fix these tests.

From the `stdenv` documentation:

> Dependencies needed only to run tests are similarly classified between native (executed during build) and non-native (executed at runtime):
> `nativeCheckInputs` for test tools needed on $PATH (such as ctest) and [setup hooks](https://ryantm.github.io/nixpkgs/stdenv/stdenv/#ssec-setup-hooks) (for example [pytestCheckHook](https://ryantm.github.io/nixpkgs/languages-frameworks/python/#python))
> `checkInputs` for libraries linked into test executables (for example the qcheck OCaml package)
> These dependencies are only injected when [doCheck](https://ryantm.github.io/nixpkgs/stdenv/stdenv/#var-stdenv-doCheck) is set to true.
