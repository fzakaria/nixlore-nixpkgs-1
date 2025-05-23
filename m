From: "TeofilC" <TeofilC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-modules/generic-builder.nix: Allow running Haskell tests as passthru.tests
Date: Fri, 23 May 2025 11:35:34 +0000
Message-ID: <305958.rc2104404193@nixpkgs.nixlore.dev>
In-Reply-To: <305958.rc2020244438@nixpkgs.nixlore.dev>
References: <305958@nixpkgs.nixlore.dev> <305958.rc2020244438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305958#discussion_r2104404193
X-GitHub-Login: TeofilC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -633,6 +641,13 @@ stdenv.mkDerivation ({
>      ''}
>      ${optionalString enableSeparateDataOutput "mkdir -p $data"}
>  
> +    ${optionalString enableSeparateTestOutput ''
> +    mkdir -p $test/bin
> +    for t in ${testTarget}; do

I've updated this
