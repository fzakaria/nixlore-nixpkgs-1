From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] [release-23.11] llama-cpp: 1538 -> 2105; cuda fixes
Date: Tue, 13 Feb 2024 06:20:01 +0000
Message-ID: <288206.rc1487255715@nixpkgs.nixlore.dev>
In-Reply-To: <288206.rc1486491888@nixpkgs.nixlore.dev>
References: <288206@nixpkgs.nixlore.dev> <288206.rc1486491888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288206#discussion_r1487255715
X-GitHub-Login: SomeoneSerge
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

https://github.com/ggerganov/llama.cpp/blob/099afc6274c859ca67146e725839f2d97a5ef313/CMakeLists.txt#L1051-L1056
https://github.com/ggerganov/llama.cpp/blob/099afc6274c859ca67146e725839f2d97a5ef313/CMakeLists.txt#L1124
