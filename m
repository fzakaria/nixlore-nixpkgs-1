From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] koboldcpp: update `cudaArches` example, remove `gitUpdater`, drop `openblas`, 1.79.1 -> 1.80.1
Date: Sat, 28 Dec 2024 11:00:21 +0000
Message-ID: <366837.rc1898890320@nixpkgs.nixlore.dev>
In-Reply-To: <366837.rc1897446732@nixpkgs.nixlore.dev>
References: <366837@nixpkgs.nixlore.dev> <366837.rc1897446732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366837#discussion_r1898890320
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/koboldcpp/package.nix b/pkgs/by-name/ko/koboldcpp/package.nix
> @@ -65,8 +62,10 @@ effectiveStdenv.mkDerivation (finalAttrs: {
>    buildInputs =
>      [ tk ]
>      ++ finalAttrs.pythonInputs
> -    ++ lib.optionals stdenv.hostPlatform.isDarwin [ apple-sdk_12 ]
> -    ++ lib.optionals openblasSupport [ openblas ]
> +    ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +      apple-sdk_12
> +      (darwinMinVersionHook "10.15")

np. tho if you are planning on back porting this into release-24.11 it is still needed there as the x64 darwin sdk is still at 10.12 and minVersion is 10.12 as well.
