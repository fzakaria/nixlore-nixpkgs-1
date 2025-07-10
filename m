From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tree-sitter: add wasm feature
Date: Thu, 10 Jul 2025 13:49:44 +0000
Message-ID: <394870.rc2197790460@nixpkgs.nixlore.dev>
In-Reply-To: <394870.rc2197600677@nixpkgs.nixlore.dev>
References: <394870@nixpkgs.nixlore.dev> <394870.rc2197600677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394870#discussion_r2197790460
X-GitHub-Login: GaetanLepage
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

Ok fair enough. Maybe it's a matter of setting some sort of `cmakeDirectory` attribute, but I can't remember exactly of some actual fix.
