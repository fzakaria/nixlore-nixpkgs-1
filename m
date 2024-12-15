From: "prinzdezibel" <prinzdezibel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] cloudinit: Enable cross compiling for cloudinit
Date: Sun, 15 Dec 2024 20:43:19 +0000
Message-ID: <364509.rc1885853148@nixpkgs.nixlore.dev>
In-Reply-To: <364509.rc1885041411@nixpkgs.nixlore.dev>
References: <364509@nixpkgs.nixlore.dev> <364509.rc1885041411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364509#discussion_r1885853148
X-GitHub-Login: prinzdezibel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/maturin/package.nix b/pkgs/by-name/ma/maturin/package.nix
> @@ -24,10 +24,12 @@ rustPlatform.buildRustPackage rec {
> [...]
>    cargoHash = "sha256-yLKt/Xml7ig6QG3T5Qn39tW7U5NIN1hSOaLiSRMiy5I=";
>  
> -  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
> -    darwin.apple_sdk.frameworks.Security
> -    libiconv
> -  ];
> +  buildInputs =
> +    [ python3 ]

Correct. This is not necessary.
