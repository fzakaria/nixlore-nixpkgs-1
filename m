From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.plotly: disable checks on darwin, unbreak
Date: Thu, 10 Oct 2024 05:09:00 +0000
Message-ID: <347567.rc1794661812@nixpkgs.nixlore.dev>
In-Reply-To: <347567.rc1794430682@nixpkgs.nixlore.dev>
References: <347567@nixpkgs.nixlore.dev> <347567.rc1794430682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347567#discussion_r1794661812
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/plotly/default.nix b/pkgs/development/python-modules/plotly/default.nix
> @@ -116,6 +120,9 @@ buildPythonPackage rec {
>      "test_dependencies_not_imported"
>      # FAILED test_init/test_lazy_imports.py::test_lazy_imports - AssertionError: assert 'plotly' not in {'IPython': <module 'IPython' from '...
>      "test_lazy_imports"
> +    # requires vaex and polars, vaex is not packaged
> +    "test_build_df_from_vaex_and_polars"
> +    "test_build_df_with_hover_data_from_vaex_and_polars"

How about

```suggestion
    "test_build_df_with_hover_data_from_vaex_and_polars"
] ++ lib.optionals stdenv.hostPlatform.isDarwin [
    # Cannot launch kaleido as a subprocess. This would need a passthru test.
    "test_kaleido_engine_to_image_returns_bytes"
    "test_kaleido_fulljson"
    "test_bytesio"
    "test_png_renderer_mimetype"
    "test_svg_renderer_show"
    "test_pdf_renderer_show_override"
    "test_mimetype_combination"
    # Cannot run on systes without orca
    "test_scraper"
    "test_bytesio"
];
```
