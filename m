From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xsimd: fix cross compilation
Date: Thu, 20 Jun 2024 14:14:32 +0000
Message-ID: <321253.rc1647659708@nixpkgs.nixlore.dev>
In-Reply-To: <321253.patch.b2092f085968@nixpkgs.nixlore.dev>
References: <321253@nixpkgs.nixlore.dev> <321253.patch.b2092f085968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321253#discussion_r1647659708
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/xsimd/default.nix b/pkgs/development/libraries/xsimd/default.nix
> @@ -32,16 +32,17 @@ stdenv.mkDerivation (finalAttrs: {
>      cmake
>    ];
>  
> +  buildInputs = [
> +    doctest

~~IF this dependency is only needed for cross building, it should be optional?~~

~~Try:~~
> ~~buildInputs = lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [ doctest ];~~
