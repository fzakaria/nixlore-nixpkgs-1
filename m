From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] isabelle: 2023 -> 2024
Date: Sat, 06 Jul 2024 17:22:53 +0000
Message-ID: <314295.rc1667396384@nixpkgs.nixlore.dev>
In-Reply-To: <314295.patch.ed0f599b4fd0@nixpkgs.nixlore.dev>
References: <314295@nixpkgs.nixlore.dev> <314295.patch.ed0f599b4fd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314295#discussion_r1667396384
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/is/isabelle/package.nix b/pkgs/by-name/is/isabelle/package.nix
> @@ -130,31 +131,29 @@ in stdenv.mkDerivation (finalAttrs: rec {
> [...]
>      done
> -    patchelf --set-interpreter $(cat ${stdenv.cc}/nix-support/dynamic-linker) contrib/bash_process-*/platform_$arch/bash_process
> +    patchelf --set-interpreter $(cat ${stdenv.cc}/nix-support/dynamic-linker) contrib/bash_process-*/$arch/bash_process
>      for d in contrib/kodkodi-*/jni/$arch; do
>        patchelf --set-rpath "${lib.concatStringsSep ":" [ "${java}/lib/openjdk/lib/server" "${stdenv.cc.cc.lib}/lib" ]}" $d/*.so
>      done
> -    patchelf --set-rpath "${stdenv.cc.cc.lib}/lib" contrib/z3-*/$arch/z3
> +    patchelf --set-rpath "${stdenv.cc.cc.lib}/lib" contrib/z3-*/$arch/z3${lib.optionalString stdenv.isAarch64 " || true"}

Why `|| true` on aarch64-linux instead of a `lib.optionalString (!stdenv.isAarch64)` excluding this line?
