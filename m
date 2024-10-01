From: "zupo" <zupo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Bump elmPackages
Date: Tue, 01 Oct 2024 13:33:53 +0000
Message-ID: <344866.rc1782835588@nixpkgs.nixlore.dev>
In-Reply-To: <344866.rc1779477588@nixpkgs.nixlore.dev>
References: <344866@nixpkgs.nixlore.dev> <344866.rc1779477588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344866#discussion_r1782835588
X-GitHub-Login: zupo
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

correct
