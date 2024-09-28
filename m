From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Bump elmPackages
Date: Sat, 28 Sep 2024 12:34:11 +0000
Message-ID: <344866.rc1779477588@nixpkgs.nixlore.dev>
In-Reply-To: <344866.patch.47c0dbd84e7a@nixpkgs.nixlore.dev>
References: <344866@nixpkgs.nixlore.dev> <344866.patch.47c0dbd84e7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344866#discussion_r1779477588
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/packages/node/elm-pages/default.nix b/pkgs/development/compilers/elm/packages/node/elm-pages/default.nix
> @@ -1,9 +1,29 @@
>  { nodePkgs, pkgs, lib, makeWrapper }:
>  
> -nodePkgs."elm-pages".overrideAttrs (
> +let
> +  ESBUILD_BINARY_PATH = lib.getExe (
> +      pkgs.esbuild.override {
> +        buildGoModule = args: pkgs.buildGoModule (args // rec {
> +          version = "0.21.5";

so I see we even need 2 different version of esbuild. I guess there was an issue with version of ES build when you tried to share the same one?
