From: "theverygaming" <theverygaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] satdump: init at 1.2.2
Date: Fri, 16 May 2025 19:24:30 +0000
Message-ID: <369540.rc2093571364@nixpkgs.nixlore.dev>
In-Reply-To: <369540.rc2092813983@nixpkgs.nixlore.dev>
References: <369540@nixpkgs.nixlore.dev> <369540.rc2092813983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369540#discussion_r2093571364
X-GitHub-Login: theverygaming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nn/nng/package.nix b/pkgs/by-name/nn/nng/package.nix
> @@ -27,7 +27,10 @@ stdenv.mkDerivation rec {
>    buildInputs = lib.optionals mbedtlsSupport [ mbedtls ];
>  
>    cmakeFlags =
> -    [ "-G Ninja" ]
> +    [
> +      "-G Ninja"
> +      "-DBUILD_SHARED_LIBS=ON"

That seems like a good change, I do not think it'll break anything
It does still need parenthesis around the negation though - like this
`(lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))`

nng builds both shared and static with the expected results

both the R packages still build on my machine (only x86_64) with this change

SatDump also still builds & runs
