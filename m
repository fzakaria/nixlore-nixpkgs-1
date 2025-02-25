From: "ofalvai" <ofalvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: enable tests
Date: Tue, 25 Feb 2025 13:27:13 +0000
Message-ID: <384838.rc1969783402@nixpkgs.nixlore.dev>
In-Reply-To: <384838.rc1968350250@nixpkgs.nixlore.dev>
References: <384838@nixpkgs.nixlore.dev> <384838.rc1968350250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384838#discussion_r1969783402
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deno/package.nix b/pkgs/by-name/de/deno/package.nix
> @@ -12,6 +12,12 @@
>    },
>    libffi,
>    sqlite,
> +
> +  # Test deps
> +  curl,
> +  nodejs,

These tests fail without Node and NPM:
```
       > failures:
       >     lsp::lsp_byonm
       >     lsp::lsp_byonm_js_import_resolves_to_dts
       >     lsp::lsp_cjs_import_dual
       >     lsp::lsp_cjs_internal_types_default_export
       >     lsp::lsp_diagnostics_none_for_resolving_types
       >     lsp::lsp_jsx_import_source_byonm_preact
       >     lsp::lsp_jupyter_byonm_diagnostics
       >     lsp::lsp_npm_auto_import_with_deno_types
       >     lsp::lsp_quick_fix_missing_import_exclude_bare_node_builtins
       >     lsp::lsp_type_commonjs
       >     npm::byonm_cjs_esm_packages
       >     npm::byonm_npm_workspaces
       >     npm::byonm_package_specifier_not_installed_and_invalid_subpath
       >     npm::cjs_export_analysis_import_cjs_directly_relative_import
       >     npm::different_nested_dep_byonm
       >     npm::different_nested_dep_byonm_future
       >     npm::future_byonm_cjs_esm_packages
       >     npm::future_byonm_npm_workspaces
       >     npm::node_modules_dir_manual_import_map
```
