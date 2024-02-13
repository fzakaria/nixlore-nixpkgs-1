From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] [release-23.11] llama-cpp: 1538 -> 2105; cuda fixes
Date: Tue, 13 Feb 2024 01:11:38 +0000
Message-ID: <288206.rc1487017922@nixpkgs.nixlore.dev>
In-Reply-To: <288206.rc1486492784@nixpkgs.nixlore.dev>
References: <288206@nixpkgs.nixlore.dev> <288206.rc1486492784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288206#discussion_r1487017922
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix
> @@ -105,18 +104,29 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      cp libllama.so $out/lib
> +    ''}
>  
>      for f in bin/*; do
>        test -x "$f" || continue
> +      ${lib.optionalString (!static) ''
> +        ${patchelf}/bin/patchelf "$f" --set-rpath "$out/lib"
> +      ''}

originally I needed this because of an error I got when running on the shared objects. Happy to test again though.
