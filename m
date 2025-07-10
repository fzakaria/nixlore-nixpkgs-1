From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tree-sitter: add wasm feature
Date: Thu, 10 Jul 2025 08:08:01 +0000
Message-ID: <394870.rc2196933951@nixpkgs.nixlore.dev>
In-Reply-To: <394870.patch.118804a27109@nixpkgs.nixlore.dev>
References: <394870@nixpkgs.nixlore.dev> <394870.patch.118804a27109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394870#discussion_r2196933951
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neovim-unwrapped/package.nix b/pkgs/by-name/ne/neovim-unwrapped/package.nix
> @@ -113,6 +114,11 @@ stdenv.mkDerivation (
>        ./system_rplugin_manifest.patch
>      ];
>  
> +    patchPhase = ''
> +      # loosen the version requirement for wasmtime to use the nixpkgs version
> +      sed -i -E 's/find_package\(Wasmtime [0-9.]+ EXACT REQUIRED\)/find_package\(Wasmtime REQUIRED\)/' ./src/nvim/CMakeLists.txt

Any reason not to use `substituteInPlace ... --replace-fail ...` instead?
