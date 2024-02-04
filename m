From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mlx: init at 0.1.0
Date: Sun, 04 Feb 2024 12:37:15 +0000
Message-ID: <286243.rc1477305077@nixpkgs.nixlore.dev>
In-Reply-To: <286243.patch.8dde3a1788f1@nixpkgs.nixlore.dev>
References: <286243@nixpkgs.nixlore.dev> <286243.patch.8dde3a1788f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286243#discussion_r1477305077
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mlx/default.nix b/pkgs/development/python-modules/mlx/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +  '';
> +
> +  dontUseCmakeConfigure = true;
> +
> +  env = {
> +    PYPI_RELEASE = version;
> +    # we can't use Metal compilation with Darwin SDK 11
> +    CMAKE_ARGS = "-DMLX_BUILD_METAL=OFF -DFETCHCONTENT_FULLY_DISCONNECTED=TRUE -DFETCHCONTENT_SOURCE_DIR_GGUFLIB=${gguflib} -DFETCHCONTENT_SOURCE_DIR_JSON=${json}";

```suggestion
    CMAKE_ARGS = toString [ 
      (lib.cmakeBool "MLX_BUILD_METAL" false)
      (lib.cmakeBool "FETCHCONTENT_FULLY_DISCONNECTED" true)
      (lib.cmakeOptionType "filepath" "FETCHCONTENT_SOURCE_DIR_GGUFLIB" gguflib)
      (lib.cmakeOptionType "filepath" "FETCHCONTENT_SOURCE_DIR_JSON" json)
    ];
```

P.S.: should those be put on nativeBuildInputs too?
