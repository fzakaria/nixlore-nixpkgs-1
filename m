From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tree-sitter: add wasm feature
Date: Thu, 10 Jul 2025 12:50:54 +0000
Message-ID: <394870.rc2197650389@nixpkgs.nixlore.dev>
In-Reply-To: <394870.rc2197600677@nixpkgs.nixlore.dev>
References: <394870@nixpkgs.nixlore.dev> <394870.rc2197600677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394870#discussion_r2197650389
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

I agree that it feels weird, but I haven't been able to simplify this any further without breaking the build.
When I remove the `&& cd ..`, it fails after the Rust build like:
```
warning: `tree-sitter-cli` (bin "tree-sitter") generated 1 warning
    Finished `release` profile [optimized] target(s) in 49.75s
Error: /build/source/build/build is not a directory
```
Without the explicit `runHook cmakeConfigurePhase`, cmake doesn't prepare a build directory, so it fails with
```
    Finished `release` profile [optimized] target(s) in 50.71s
Usage: cmake --build <dir>             [options] [-- [native-options]]
       cmake --build --preset <preset> [options] [-- [native-options]]
```
I also get the same error ^ when not explicitly specifying `postBuild`.

I wouldn't be surprised if there is a cleaner way, I just wasn't able to find it so far.
