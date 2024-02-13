From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] [release-23.11] llama-cpp: 1538 -> 2105; cuda fixes
Date: Tue, 13 Feb 2024 01:10:28 +0000
Message-ID: <288206.rc1487017049@nixpkgs.nixlore.dev>
In-Reply-To: <288206.rc1486491888@nixpkgs.nixlore.dev>
References: <288206@nixpkgs.nixlore.dev> <288206.rc1486491888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288206#discussion_r1487017049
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

Could you specify a bit which rules you are talking about, I'm not super familiar with the c ++ build system.
I've seen something that could correspond in the makefile
https://github.com/ggerganov/llama.cpp/blob/master/Makefile#L614
But I'm not sure how to make nix install this in the end.
I've tried adding "installTargets" but it didn't work.
(originally I added those since the ollama tool is going in the direction of requiring the .so files).
Happy to make a PR for a change here if you have more details.
