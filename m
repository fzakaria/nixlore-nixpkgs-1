From: "uncenter" <uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter: fix build with webUISupport
Date: Fri, 14 Mar 2025 14:44:14 +0000
Message-ID: <389807.rc1995711870@nixpkgs.nixlore.dev>
In-Reply-To: <389807.patch.0fbd4c4b778d@nixpkgs.nixlore.dev>
References: <389807@nixpkgs.nixlore.dev> <389807.patch.0fbd4c4b778d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389807#discussion_r1995711870
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/tree-sitter/default.nix b/pkgs/development/tools/parsing/tree-sitter/default.nix
> @@ -193,7 +197,7 @@ rustPlatform.buildRustPackage {
>    preBuild = lib.optionalString webUISupport ''
>      mkdir -p .emscriptencache
>      export EM_CACHE=$(pwd)/.emscriptencache
> -    bash ./script/build-wasm --debug
> +    cargo run --package xtask -- build-wasm

I failed to mention it in the earlier issue but it looks like the new xtask script of build-wasm still supports the `--debug` flag (the comment above this `preBuild` mentions that it is useful).

https://github.com/tree-sitter/tree-sitter/blob/17471bdfcca5da6c68d519a4cc070d3db4d2c580/xtask/src/main.rs/#L74-L77

```suggestion
    cargo run --package xtask -- build-wasm --debug
```
