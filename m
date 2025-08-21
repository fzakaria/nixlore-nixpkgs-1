From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tree-sitter: add wasm feature
Date: Thu, 21 Aug 2025 14:01:29 +0000
Message-ID: <394870.rc2291169446@nixpkgs.nixlore.dev>
In-Reply-To: <394870.rc2197600677@nixpkgs.nixlore.dev>
References: <394870@nixpkgs.nixlore.dev> <394870.rc2197600677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394870#discussion_r2291169446
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/tree-sitter/default.nix b/pkgs/development/tools/parsing/tree-sitter/default.nix
> @@ -205,9 +209,21 @@ rustPlatform.buildRustPackage {
> [...]
> +    (lib.cmakeBool "TREE_SITTER_FEATURE_WASM" true)
> +    # these are needed so we don't need to patch https://github.com/tree-sitter/tree-sitter/blob/v0.25.3/lib/tree-sitter.pc.in#L1-L3
> +    (lib.cmakeFeature "CMAKE_INSTALL_INCLUDEDIR" "include")
> +    (lib.cmakeFeature "CMAKE_INSTALL_LIBDIR" "lib")
> +  ];
> +  cargoBuildFeatures = lib.optionals wasmSupport [ "wasm" ];
> +  configurePhase = lib.optionalString wasmSupport "runHook cmakeConfigurePhase && cd ..";
> +  postBuild = lib.optionalString wasmSupport "cmake --build $cmakeBuildDir";

> It feels quite weird having to invoke `cmake` manually. Isn't adding it to `nativeBuildInputs` enough?

Pretty sure the `cmake` setup hook won't work in `buildRustPackage` unless we set it to `null`. And then we'd need to `cd ..` in `preBuild`... the current code might be ugly, but at least its more explicit I guess.
https://github.com/NixOS/nixpkgs/blob/cba8e49ce56a07849254ebd29ad6968af442326c/pkgs/by-name/cm/cmake/setup-hook.sh#L145-L148
https://github.com/NixOS/nixpkgs/blob/cba8e49ce56a07849254ebd29ad6968af442326c/pkgs/build-support/rust/build-rust-package/default.nix#L155-L159
