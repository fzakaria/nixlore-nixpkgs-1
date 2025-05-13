From: "theverygaming" <theverygaming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] satdump: init at 1.2.2
Date: Tue, 13 May 2025 06:36:48 +0000
Message-ID: <369540.rc2086027387@nixpkgs.nixlore.dev>
In-Reply-To: <369540.rc2078756873@nixpkgs.nixlore.dev>
References: <369540@nixpkgs.nixlore.dev> <369540.rc2078756873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369540#discussion_r2086027387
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

SatDump would need a patch to link otherwise - and the maintainer suggested a shared version of nng should be used.

https://github.com/SatDump/SatDump/issues/685#issuecomment-2114706671
