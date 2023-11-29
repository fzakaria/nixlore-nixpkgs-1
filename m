From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] readline63: fix clang build
Date: Wed, 29 Nov 2023 05:20:45 +0000
Message-ID: <270814.rc1408756201@nixpkgs.nixlore.dev>
In-Reply-To: <270814.rc1408754406@nixpkgs.nixlore.dev>
References: <270814@nixpkgs.nixlore.dev> <270814.rc1408754406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270814#discussion_r1408756201
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/readline/6.3.nix b/pkgs/development/libraries/readline/6.3.nix
> @@ -34,6 +34,8 @@ stdenv.mkDerivation {
>       in
>         import ./readline-6.3-patches.nix patch);
>  
> +  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Wno-error=implicit-function-declaration";

thanks!
