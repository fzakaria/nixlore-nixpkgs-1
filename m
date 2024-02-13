From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] [release-23.11] llama-cpp: 1538 -> 2105; cuda fixes
Date: Tue, 13 Feb 2024 10:43:49 +0000
Message-ID: <288206.rc1487601382@nixpkgs.nixlore.dev>
In-Reply-To: <288206.rc1486491888@nixpkgs.nixlore.dev>
References: <288206@nixpkgs.nixlore.dev> <288206.rc1486491888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288206#discussion_r1487601382
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix
> @@ -105,18 +104,29 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    installPhase = ''
>      runHook preInstall
>  
>      mkdir -p $out/bin
> +    ${lib.optionalString (!static) ''
> +      mkdir $out/lib
> +      cp libggml_shared.so $out/lib
> +      cp libllama.so $out/lib

then what else needs to be changed on the nix side to make those appear in the lib directory ?

just reading the cmakefile it seems it installs inside a LIBRARY directory, is there another env var that needs to be set ? or maybe TARGETS ?
I've tried by just removing the step and they don't appear.
