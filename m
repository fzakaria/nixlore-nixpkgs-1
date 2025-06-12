From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python313Packages.mlx: 0.21.1 -> 0.26.3
Date: Thu, 12 Jun 2025 19:25:16 +0000
Message-ID: <410209.rc2143464164@nixpkgs.nixlore.dev>
In-Reply-To: <410209.patch.cfe1e8cfb877@nixpkgs.nixlore.dev>
References: <410209@nixpkgs.nixlore.dev> <410209.patch.cfe1e8cfb877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410209#discussion_r2143464164
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mlx/default.nix b/pkgs/development/python-modules/mlx/default.nix
> @@ -1,94 +1,164 @@
> [...]
> +        # NOTE The `metal` command-line utility used to build the Metal kernels is not open-source.
> +        # To build mlx with Metal support in Nix, you'd need to use one of the sandbox escape
> +        # hatches which let you interact with a native install of Xcode, such as `composeXcodeWrapper`
> +        # or by changing the upstream (e.g., https://github.com/zed-industries/zed/discussions/7016).
> +        (lib.cmakeBool "MLX_BUILD_METAL" false)
> +        (lib.cmakeOptionType "filepath" "FETCHCONTENT_SOURCE_DIR_GGUFLIB" "${gguf-tools}")
> +        (lib.cmakeOptionType "filepath" "FETCHCONTENT_SOURCE_DIR_JSON" "${nlohmann_json}")
> +        (lib.cmakeOptionType "filepath" "FETCHCONTENT_SOURCE_DIR_FMT" "${fmt}")

```suggestion
        (lib.cmakeOptionType "filepath" "FETCHCONTENT_SOURCE_DIR_JSON" "${nlohmann_json.src}")
        (lib.cmakeOptionType "filepath" "FETCHCONTENT_SOURCE_DIR_FMT" "${fmt_10.src}")
```
