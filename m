From: "uncenter" <uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter: fix build with webUISupport
Date: Fri, 14 Mar 2025 20:52:23 +0000
Message-ID: <389807.rc1996262904@nixpkgs.nixlore.dev>
In-Reply-To: <389807.rc1995711870@nixpkgs.nixlore.dev>
References: <389807@nixpkgs.nixlore.dev> <389807.rc1995711870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389807#discussion_r1996262904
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

Nono I'm glad you did!
