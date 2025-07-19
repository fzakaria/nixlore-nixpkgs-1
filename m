From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mlx-lm: init at 0.26.0
Date: Sat, 19 Jul 2025 17:36:14 +0000
Message-ID: <424177.rc2217386441@nixpkgs.nixlore.dev>
In-Reply-To: <424177.patch.33b8a8046550@nixpkgs.nixlore.dev>
References: <424177@nixpkgs.nixlore.dev> <424177.patch.33b8a8046550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424177#discussion_r2217386441
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mlx-lm/default.nix b/pkgs/development/python-modules/mlx-lm/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +    "mlx_lm"
> +  ];
> +
> +  disabledTestPaths = [
> +    # ModuleNotFoundError: No module named 'datasets'
> +    "tests/test_datsets.py::TestDatasets::test_hf"
> +    # RuntimeError: [metal_kernel] No GPU back-end.
> +    "tests/test_models.py::TestModels::test_bitnet"

```suggestion
    # Requires network access to huggingface.co
    "tests/test_datsets.py"
    "tests/test_generate.py"
    "tests/test_server.py"
    "tests/test_tokenizers.py"
    "tests/test_utils.py::TestUtils::test_convert"
    "tests/test_utils.py::TestUtils::test_load"
    "tests/test_utils_load_model.py"
    "tests/test_prompt_cache.py::TestPromptCache::test_cache_to_quantized"
    "tests/test_prompt_cache.py::TestPromptCache::test_cache_with_generate"
    "tests/test_prompt_cache.py::TestPromptCache::test_trim_cache_with_generate"

    # RuntimeError: [metal_kernel] No GPU back-end.
    "tests/test_models.py::TestModels::test_bitnet"
```
