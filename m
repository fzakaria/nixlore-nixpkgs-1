From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tree-sitter: add wasm feature
Date: Tue, 16 Sep 2025 16:11:22 +0000
Message-ID: <394870.rc2353004445@nixpkgs.nixlore.dev>
In-Reply-To: <394870.patch.118804a27109@nixpkgs.nixlore.dev>
References: <394870@nixpkgs.nixlore.dev> <394870.patch.118804a27109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394870#discussion_r2353004445
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neovim-unwrapped/package.nix b/pkgs/by-name/ne/neovim-unwrapped/package.nix
> @@ -113,6 +114,13 @@ stdenv.mkDerivation (
> [...]
>      ];
>  
> +    # loosen the version requirement for wasmtime to use the nixpkgs version
> +    patchPhase = ''
> +      runHook prePatch
> +      sed -i -E 's/find_package\(Wasmtime [0-9.]+ EXACT REQUIRED\)/find_package\(Wasmtime REQUIRED\)/' ./src/nvim/CMakeLists.txt
> +      runHook postPatch
> +    '';

```suggestion
    postPatch = ''
      sed -i -E 's/find_package\(Wasmtime [0-9.]+ EXACT REQUIRED\)/find_package\(Wasmtime REQUIRED\)/' ./src/nvim/CMakeLists.txt
    '';
```

otherwise we would break patches
