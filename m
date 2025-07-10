From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tree-sitter: add wasm feature
Date: Thu, 10 Jul 2025 08:06:31 +0000
Message-ID: <394870.rc2196930606@nixpkgs.nixlore.dev>
In-Reply-To: <394870.patch.da62396d13ea@nixpkgs.nixlore.dev>
References: <394870@nixpkgs.nixlore.dev> <394870.patch.da62396d13ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394870#discussion_r2196930606
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/tree-sitter/default.nix b/pkgs/development/tools/parsing/tree-sitter/default.nix
> @@ -205,9 +209,21 @@ rustPlatform.buildRustPackage {
> [...]
>    '';
>  
> +  cmakeDir = lib.optionalString wasmSupport "../lib";
> +  cmakeFlags = lib.optionals wasmSupport [
> +    (lib.cmakeBool "TREE_SITTER_FEATURE_WASM" true)
> +    # these are needed so we don't need to patch https://github.com/tree-sitter/tree-sitter/blob/v0.25.3/lib/tree-sitter.pc.in#L1-L3
> +    "-DCMAKE_INSTALL_INCLUDEDIR=include"
> +    "-DCMAKE_INSTALL_LIBDIR=lib"

```suggestion
    (lib.cmakeFeature "CMAKE_INSTALL_INCLUDEDIR" "include")
    (lib.cmakeFeature "CMAKE_INSTALL_LIBDIR" "lib")
```
