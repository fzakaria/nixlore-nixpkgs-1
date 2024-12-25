From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] koboldcpp: update `cudaArches` example, remove `gitUpdater`, drop `openblas`, 1.79.1 -> 1.80.1
Date: Wed, 25 Dec 2024 18:34:37 +0000
Message-ID: <366837.rc1897446732@nixpkgs.nixlore.dev>
In-Reply-To: <366837.patch.e57e423549cc@nixpkgs.nixlore.dev>
References: <366837@nixpkgs.nixlore.dev> <366837.patch.e57e423549cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366837#discussion_r1897446732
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

this isn't needed on master anymore.. both x64 and aarch64 now default to 11.
