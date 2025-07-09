From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mlx: add linux support, clean up
Date: Wed, 09 Jul 2025 22:07:53 +0000
Message-ID: <423575.rc2196086375@nixpkgs.nixlore.dev>
In-Reply-To: <423575.patch.a24d6f385911@nixpkgs.nixlore.dev>
References: <423575@nixpkgs.nixlore.dev> <423575.patch.a24d6f385911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423575#discussion_r2196086375
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mlx/default.nix b/pkgs/development/python-modules/mlx/default.nix
> @@ -72,49 +66,69 @@ let
> [...]
> +          (lib.cmakeOptionType "filepath" "FETCHCONTENT_SOURCE_DIR_JSON" "${nlohmann_json.src}")
> +          (lib.cmakeOptionType "filepath" "FETCHCONTENT_SOURCE_DIR_FMT" "${fmt_10.src}")
> +        ]
> +        ++ lib.optionals stdenv.hostPlatform.isLinux [
> +          # RPATH of binary contains a forbidden reference to /build/
> +          (lib.cmakeBool "CMAKE_SKIP_BUILD_RPATH" true)
> +          # the default is lib64, which is not in the RPATH of the core binary
> +          (lib.cmakeFeature "CMAKE_INSTALL_LIBDIR" "lib")

We could make this unconditional, I think, without causing issues, but I think it's better this way
