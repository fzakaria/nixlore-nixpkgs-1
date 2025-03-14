From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter: fix build with webUISupport
Date: Fri, 14 Mar 2025 20:50:41 +0000
Message-ID: <389807.rc1996260488@nixpkgs.nixlore.dev>
In-Reply-To: <389807.rc1995711870@nixpkgs.nixlore.dev>
References: <389807@nixpkgs.nixlore.dev> <389807.rc1995711870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389807#discussion_r1996260488
X-GitHub-Login: dtomvan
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

Whoops, thank you. Maybe I should've let you submit the PR ...
